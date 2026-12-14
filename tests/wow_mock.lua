-- tests/wow_mock.lua
--
-- This addon's THIN EXTENDER over the shared kit's mock_base (testing-§1). The base owns everything
-- universal: LibStub with a real NewLibrary, the Ace fakes, AceDB's merge-in-place defaults, the
-- AceGUI recorder, the Settings registrars, the timer queue and the event dispatch. This file adds
-- what Premade Groups Filter Extension reads that the base deliberately leaves out, as settable
-- fields on the mock so a suite seeds the client's answers before driving the addon.
--
-- Returns a BUILDER: each call is a fresh, isolated environment. `M._G = M`, so the table a suite
-- reads as `mock` and the table the addon's chunks read as `_G` are the same object, and a suite
-- that assigns `m.PremadeRegions = {...}` or `m.PremadeGroupsFilterDungeonPanel = nil` changes what
-- the addon sees as that global.
--
-- Mock fields (the plan's names; tests/run.lua copies the same keys from a factory's `opts`):
--   currentRegion  GetCurrentRegion()'s answer (1 = US, 3 = EU); default 1
--   realmName      GetRealmName()'s answer; default "Frostmourne"
--   mapTable       C_ChallengeMode.GetMapTable()'s answer (nil = not loaded yet)
--   mapUIInfo      [cmID] = { name = ..., mapID = ... } for C_ChallengeMode.GetMapUIInfo
--   seasonBest     [cmID] = { intime = {level=n}|nil, overtime = {level=n}|nil }
--   mapInfoRequests  how many times C_MythicPlus.RequestMapInfo() was called; the mock never fires
--                  the reply event (a suite fires CHALLENGE_MODE_MAPS_UPDATE itself)
--   specID, role   GetSpecializationInfo(index)'s specID and role token (the deprecated globals
--                  and C_SpecializationInfo answer the same; a suite nils either rung)
--   classFile      UnitClass("player")'s class token
--   inCombat       InCombatLockdown()'s answer
--   fireEvent      fireEvent(name, ...) dispatches a game event to AceEvent handlers
--   pgf            the PGF fake's handle (tests/pgf_fake.lua): calls, dialog, panel, state, PGF
--   hooks          every hooksecurefunc post-hook installed, in order: { target, name, fn }
--   installEUI     installEUI(spec) installs the EllesmereUI fake (see below); m.eui is its handle
--   GameTooltip    the kit's frame, with a recorded owner: SetOwner(owner, anchor) stores
--                  __owner / __anchor, GetOwner() returns __owner, Hide() clears it, and
--                  GetParent() answers nil (a top-level frame, so an owner walk from it ends)

local base = dofile("tests/_kit/mock_base.lua")
local pgfFake = assert(loadfile("tests/pgf_fake.lua"))()

local function build()
    local M = base()
    M._G = M

    M.currentRegion = 1
    M.realmName     = "Frostmourne"
    M.mapTable      = nil
    M.mapUIInfo     = {}
    M.seasonBest    = {}
    M.mapInfoRequests = 0
    M.specID        = 253
    M.role          = "DAMAGER"
    M.classFile     = "HUNTER"
    M.inCombat      = false
    M.prints        = {}
    M.hooks         = {}

    -- The kit's GameTooltip is a bare frame: SetOwner is a no-op and GetOwner / GetParent answer
    -- the tooltip itself, so "who owns the tooltip" could never be asked. Record the owner.
    local tip = M.GameTooltip
    local baseHide = tip.Hide
    rawset(tip, "SetOwner", function(self, owner, anchor) self.__owner = owner; self.__anchor = anchor end)
    rawset(tip, "GetOwner", function(self) return self.__owner end)
    rawset(tip, "GetParent", function() return nil end)
    rawset(tip, "Hide", function(self) self.__owner = nil; return baseHide(self) end)

    M.GetCurrentRegion = function() return M.currentRegion end
    M.GetRealmName     = function() return M.realmName end
    M.InCombatLockdown = function() return M.inCombat == true end

    M.GetSpecialization     = function() return 1 end
    M.GetSpecializationInfo = function(index)
        if index ~= 1 then return nil end
        return M.specID, "x", "", 0, M.role
    end
    M.C_SpecializationInfo = {
        GetSpecialization     = function() return 1 end,
        GetSpecializationInfo = function(index)
            if index ~= 1 then return nil end
            return M.specID, "x", "", 0, M.role
        end,
    }
    M.UnitClass = function() return "X", M.classFile end

    M.C_ChallengeMode = {
        GetMapTable  = function() return M.mapTable end,
        GetMapUIInfo = function(id)
            local info = M.mapUIInfo[id]
            if not info then return nil end
            return info.name, id, 1800, nil, nil, info.mapID
        end,
    }
    M.C_MythicPlus = {
        GetSeasonBestForMap = function(id)
            local sb = M.seasonBest[id]
            if not sb then return nil end
            return sb.intime, sb.overtime
        end,
        RequestMapInfo = function() M.mapInfoRequests = M.mapInfoRequests + 1 end,
    }

    -- A REAL post-hook, not the base's no-op: the env injection is reachable only through PGF's
    -- own PutPremadeRegionInfo, so a recorder that never calls the hook would let a hook that was
    -- never installed pass every case. Both forms: hooksecurefunc(table, name, fn) and
    -- hooksecurefunc(name, fn) on a global.
    M.hooksecurefunc = function(a, b, c)
        local target, name, fn = a, b, c
        if type(a) == "string" then target, name, fn = M, a, b end
        local orig = target[name]
        assert(type(orig) == "function", "hooksecurefunc: " .. tostring(name) .. " is not a function")
        target[name] = function(...)
            local r = { orig(...) }
            fn(...)
            return unpack(r)
        end
        M.hooks[#M.hooks + 1] = { target = target, name = name, fn = fn }
    end

    -- Blizzard's Group Finder row painters and the two C_LFGList reads modules/RegionTags.lua makes:
    -- present at load (the hooks install then), answering from searchResults / applicants.
    M.searchResults = {}   -- [resultID] = { leaderName = ... }
    M.applicants    = {}   -- [appID] = { [memberIdx] = name }
    M.LFGListSearchEntry_Update = function() end
    M.LFGListApplicationViewer_UpdateApplicantMember = function() end
    M.C_LFGList = {
        GetSearchResultInfo = function(id) return M.searchResults[id] end,
        GetApplicantMemberInfo = function(appID, idx) return (M.applicants[appID] or {})[idx] end,
    }

    -- The search entry's tooltip filler and Blizzard_Menu's ModifyMenu, which modules/Blocklist.lua
    -- hooks at load (PGFE-3). ModifyMenu keeps each tag's callbacks, so a case can open the menu with
    -- M.openMenu(tag, owner) and read the root description it filled.
    M.LFGListUtil_SetSearchEntryTooltip = function() end
    M.menuMods = {}
    M.Menu = {
        ModifyMenu = function(tag, fn)
            M.menuMods[tag] = M.menuMods[tag] or {}
            table.insert(M.menuMods[tag], fn)
        end,
    }
    --- Run every ModifyMenu callback of `tag` for `owner` against a recording root description, and
    --- answer it: `root.items` lists `{ kind = "button"|"divider", text, fn }` in order.
    M.openMenu = function(tag, owner)
        local root = { items = {} }
        function root:CreateDivider() table.insert(self.items, { kind = "divider" }) end
        function root:CreateButton(text, fn)
            local item = { kind = "button", text = text, fn = fn }
            table.insert(self.items, item)
            return item
        end
        for _, fn in ipairs(M.menuMods[tag] or {}) do fn(owner, root) end
        return root
    end

    -- The chat sink core/CoreSetup.lua hands the printer: captured, so a suite can read it back.
    M.print = function(...)
        local parts = {}
        for i = 1, select("#", ...) do parts[i] = tostring((select(i, ...))) end
        M.prints[#M.prints + 1] = table.concat(parts, " ")
    end

    M.fireEvent = function(event, ...) return M.__fireEvent(event, ...) end

    -- AceDB's `char` scope, which the kit's fake does not model: this addon keeps its filter
    -- options per character (owner requirement), so the scope is added here the way AceDB-3.0 keys
    -- it -- `sv.char["<name> - <realm>"]`, merged in place with `defaults.char`.
    local AceDB = M.__libs["AceDB-3.0"]
    local baseNew = AceDB.New
    local function copyDefaults(dest, src)
        for k, v in pairs(src or {}) do
            if type(v) == "table" then
                if type(dest[k]) ~= "table" then dest[k] = {} end
                copyDefaults(dest[k], v)
            elseif dest[k] == nil then
                dest[k] = v
            end
        end
    end
    AceDB.New = function(self, tbl, defaults, ...)
        local db = baseNew(self, tbl, defaults, ...)
        local key = M.UnitName("player") .. " - " .. M.GetRealmName()
        db.sv.char = db.sv.char or {}
        db.sv.char[key] = db.sv.char[key] or {}
        copyDefaults(db.sv.char[key], defaults and defaults.char)
        db.char = db.sv.char[key]
        db.keys = { char = key }
        return db
    end

    -- The launcher's two libraries (launcher-§1), present by default because both are vendored and
    -- TOC-listed. Their whole surface as LibKa0s-Launcher-1.0 uses it; a case that wants the
    -- degraded install clears one through the loader's `mock` option.
    M.ldbObjects = {}
    M.__libs["LibDataBroker-1.1"] = {
        NewDataObject = function(_, name, tbl)
            if M.ldbObjects[name] then return nil end
            M.ldbObjects[name] = tbl
            return tbl
        end,
        GetDataObjectByName = function(_, name) return M.ldbObjects[name] end,
    }
    M.minimapButtons = {}
    M.__libs["LibDBIcon-1.0"] = {
        Register = function(_, name, object, db)
            M.minimapButtons[name] = { object = object, db = db, shown = not (db and db.hide) }
        end,
        IsRegistered = function(_, name) return M.minimapButtons[name] ~= nil end,
        Show = function(_, name)
            local b = M.minimapButtons[name]
            if b then b.shown = true end
        end,
        Hide = function(_, name)
            local b = M.minimapButtons[name]
            if b then b.shown = false end
        end,
        GetMinimapButton = function(_, name) return M.minimapButtons[name] end,
    }

    -- Premade Groups Filter is a hard dependency (## Dependencies), so its globals exist before
    -- any of this addon's files load.
    M.pgf = pgfFake(M)

    -- PANEL FRAMES. The kit's frame answers every unmodeled getter with the frame itself, so "the
    -- panel is anchored under the dialog" and "the range field reads 14-14" could not fail. Frames
    -- built under PGF's dialog (the attached panel, modules/Panel.lua, and everything inside it)
    -- are decorated with the state the panel reads back. Scoped to that subtree so the library's
    -- own frames keep the kit's behavior every other suite was written against.
    local function decorate(f)
        f.__panelFrame, f.__points, f.__children = true, {}, {}
        f.SetPoint = function(self, point, a, b, c, d)
            local pt = (type(a) == "number" or a == nil)
                and { point, nil, point, a or 0, b or 0 } or { point, a, b or point, c or 0, d or 0 }
            self.__points[#self.__points + 1] = pt
            return self
        end
        f.ClearAllPoints = function(self) self.__points = {}; return self end
        f.GetPoint = function(self, i)
            local pt = self.__points[i or 1]
            if pt then return pt[1], pt[2], pt[3], pt[4], pt[5] end
        end
        f.SetHeight = function(self, h) self.__height = h; return self end
        f.SetTextColor = function(self, r, g, b, a) self.__textColor = { r, g, b, a }; return self end
        f.SetJustifyH = function(self, j) self.__justifyH = j; return self end
        f.SetTitle = function(self, t) self.__title = t; return self end
        f.SetWidth = function(self, w) self.__width = w; return self end
        f.SetSize = function(self, w, h) self.__width, self.__height = w, h; return self end
        -- Text measures 6px a byte, so a width built from a label or a button's text is checkable.
        f.GetStringWidth = function(self) return #(self.__text or "") * 6 end
        f.GetTextWidth = function(self) return #(self.__text or "") * 6 end
        f.SetHitRectInsets = function(self, l, r, t, b) self.__hitRect = { l, r, t, b }; return self end
        -- Blizzard_Menu's SetTooltip on a dropdown button: the fill function, kept for a case to call.
        f.SetTooltip = function(self, fn) self.__tooltip = fn; return self end
        f.SetNormalAtlas = function(self, a) self.__normalAtlas = a; return self end
        f.SetPushedAtlas = function(self, a) self.__pushedAtlas = a; return self end
        f.SetDisabledAtlas = function(self, a) self.__disabledAtlas = a; return self end
        -- An EditBox's SetText fires OnTextChanged with userInput false, as in the client.
        f.SetText = function(self, t)
            self.__text = t
            local h = self.__scripts.OnTextChanged
            if h then h(self, false) end
            return self
        end
        f.GetText = function(self) return self.__text end
        f.SetChecked = function(self, v) self.__checked = v and true or false; return self end
        f.GetChecked = function(self) return self.__checked == true end
        f.LockHighlight = function(self) self.__highlightLocked = true; return self end
        f.UnlockHighlight = function(self) self.__highlightLocked = false; return self end
        f.Click = function(self, ...) return self:__fire("OnClick", ...) end
        f.SetupMenu = function(self, gen) self.__menuGen = gen; return self end
        f.OverrideText = function(self, t) self.__text = t; return self end
        f.SetOnMaximizedCallback = function(self, fn) self.__onMaximized = fn; return self end
        f.SetOnMinimizedCallback = function(self, fn) self.__onMinimized = fn; return self end
        f.CreateFontString = function(self)
            local fs = decorate(M.__stubFrame())
            fs.__objType = "FontString"
            self.__children[#self.__children + 1] = fs
            self.__regions[#self.__regions + 1] = fs
            return fs
        end
        -- What the skin's primitives read back and write on the panel: regions, alpha, frame
        -- level, hit-rect insets, the button state textures, and a texture's color.
        f.__regions = {}
        f.CreateTexture = function(self)
            local t = decorate(M.__stubFrame())
            t.__objType = "Texture"
            self.__regions[#self.__regions + 1] = t
            return t
        end
        f.GetRegions = function(self) return unpack(self.__regions) end
        f.GetParent = function(self) return self.__parent end
        -- The test mode (R7-PG) moves the panel between PGF's dialog and UIParent.
        f.SetParent = function(self, p) self.__parent = p; return self end
        f.GetObjectType = function(self) return self.__objType or "Frame" end
        f.IsObjectType = function(self, t) return (self.__objType or "Frame") == t end
        -- A test-armed geometry (__setGeom, the kit's opt-in) wins; else what the code set.
        f.GetHeight = function(self) return (self.__geomLive and self.__geomH) or self.__height or 0 end
        f.GetWidth = function(self) return (self.__geomLive and self.__geomW) or self.__width or 0 end
        f.GetHitRectInsets = function(self)
            local r = self.__hitRect or { 0, 0, 0, 0 }
            return r[1], r[2], r[3], r[4]
        end
        f.SetAlpha = function(self, a) self.__alpha = a; return self end
        f.GetAlpha = function(self) return self.__alpha or 1 end
        f.SetFrameLevel = function(self, l) self.__level = l; return self end
        f.GetFrameLevel = function(self) return self.__level or 1 end
        f.GetEffectiveScale = function() return 1 end
        -- The panel alone takes the docked effective scale (R7-PG2).
        f.SetScale = function(self, sc) self.__scale = sc; return self end
        f.GetScale = function(self) return self.__scale or 1 end
        f.SetColorTexture = function(self, r, g, b, a) self.__color = { r, g, b, a }; return self end
        -- One table per texture, refilled: tests/perf.lua's bytes are the addon's, not this mock's.
        f.SetVertexColor = function(self, r, g, b, a)
            local c = self.__vertexColor or {}
            c[1], c[2], c[3], c[4] = r, g, b, a
            self.__vertexColor = c
            return self
        end
        -- A texture's file (the min/max button's chevron, PG-02 of the skin fonts and feedback run).
        f.SetTexture = function(self, path) self.__texture = path; return self end
        f.SetRotation = function(self, radians) self.__rotation = radians; return self end
        f.SetWordWrap = function(self, on) self.__wordWrap = on; return self end
        f.SetDesaturated = function(self, on) self.__desaturated = on; return self end
        f.IsDesaturated = function(self) return self.__desaturated == true end
        f.GetTexture = function(self) return self.__texture end
        local function stateTexture(key)
            return function(self)
                self.__tex = self.__tex or {}
                if not self.__tex[key] then
                    self.__tex[key] = decorate(M.__stubFrame())
                    self.__tex[key].__objType = "Texture"
                end
                return self.__tex[key]
            end
        end
        f.GetCheckedTexture = stateTexture("checked")
        f.GetNormalTexture = stateTexture("normal")
        f.GetPushedTexture = stateTexture("pushed")
        f.GetHighlightTexture = stateTexture("highlight")
        f.GetDisabledTexture = stateTexture("disabled")
        return f
    end
    -- Client helpers: pixel snapping at a 1:1 scale, Round, an atlas lookup that knows every atlas,
    -- and C_UI.Reload, recorded.
    M.reloads = 0
    M.C_UI = { Reload = function() M.reloads = M.reloads + 1 end }
    M.Round = function(x) return math.floor(x + 0.5) end
    M.PixelUtil = {
        GetPixelToUIUnitFactor = function() return 1 end,
        SetHeight = function(region, h) region:SetHeight(h) end,
        SetWidth = function(region, w) region:SetWidth(w) end,
    }
    M.C_Texture = { GetAtlasInfo = function(atlas) return { atlas = atlas } end }
    -- StaticPopup_Show(which, ...), recorded: { which, ... } in order.
    M.popupsShown = {}
    M.StaticPopup_Show = function(which, ...) M.popupsShown[#M.popupsShown + 1] = { which, ... } end
    -- StaticPopup_Hide(which), recorded: the preset popups close themselves through it.
    M.popupsHidden = {}
    M.StaticPopup_Hide = function(which) M.popupsHidden[#M.popupsHidden + 1] = which end

    local baseCreateFrame = M.CreateFrame
    M.CreateFrame = function(frameType, name, parent, template)
        local f = baseCreateFrame(frameType, name, parent, template)
        if parent ~= nil and (parent == M.PremadeGroupsFilterDialog or parent.__panelFrame) then
            decorate(f)
            f.__objType = frameType
            -- UICheckButtonTemplate's own size (Blizzard SharedUIPanelTemplates.xml).
            if template == "UICheckButtonTemplate" then f.__width, f.__height = 32, 32 end
            -- WowStyle1DropdownTemplate's own art and label (parentKeys in Blizzard_Menu
            -- Mainline/MenuTemplates.xml): Arrow is the whole gold button, not a glyph.
            if template == "WowStyle1DropdownTemplate" then
                f.Background, f.Arrow = f:CreateTexture(), f:CreateTexture()
                f.Text = f:CreateFontString()
            end
            parent.__children = parent.__children or {}
            parent.__children[#parent.__children + 1] = f
            -- PortraitFrameTemplate's own close button (a parentKey in the template's XML).
            if template and template:find("PortraitFrameTemplate", 1, true) then
                f.CloseButton = decorate(M.__stubFrame())
                f.NineSlice = decorate(M.__stubFrame())   -- the border art's container
                f.TitleContainer = decorate(M.__stubFrame()) -- the title text's container
                f.TitleContainer.TitleText = decorate(M.__stubFrame())
                f.TitleContainer.TitleText.__objType = "FontString"
                -- The template's own title anchors (PortraitFrameTemplate, Blizzard
                -- SharedUIPanelTemplates.xml): the container 58px in from the left (the portrait's
                -- room) and 24px from the right, 1px down and 20px high; the text TOP 5px down
                -- inside it, spanning it. Seeded so a host that never re-anchors the text keeps a TOP
                -- anchor here, as it does in the client (R5-PG1, images 42 and 43). From the
                -- template's XML as the investigation read it (no client source is in the repo);
                -- the owner's screenshots, title about 4px high, match it.
                local tc = f.TitleContainer
                tc:SetPoint("TOPLEFT", f, "TOPLEFT", 58, -1)
                tc:SetPoint("TOPRIGHT", f, "TOPRIGHT", -24, -1)
                tc:SetHeight(20)
                tc.TitleText:SetPoint("TOP", tc, "TOP", 0, -5)
                tc.TitleText:SetPoint("LEFT", tc, "LEFT")
                tc.TitleText:SetPoint("RIGHT", tc, "RIGHT")
            end
            -- MaximizeMinimizeButtonFrameTemplate's two arrow buttons (parentKeys in its XML).
            if template == "MaximizeMinimizeButtonFrameTemplate" then
                f.MinimizeButton = decorate(M.__stubFrame())
                f.MaximizeButton = decorate(M.__stubFrame())
            end
        end
        return f
    end

    -- ELLESMEREUI, OPT-IN. Absent by default, as on a client without it: a case installs it from the
    -- loader's `mock` option (before any source loads), `m.installEUI{ ... }`. Modeled on EllesmereUI
    -- v9.4: the parent's RegisterSkin stub queues (first name wins), the window-skin child's
    -- dispatcher fires each entry ONCE, and only while the master switch and that entry are on
    -- (nil = on), handing it a facade S. The facade RECORDS every primitive call rather than
    -- no-opping it, so a case can ask what was painted.
    --   spec.child = false    EllesmereUIBlizzardSkin not loaded
    --   spec.pgfSkin = false  PremadeGroupsFilter_EllesmereUI installed but not loaded (disabled);
    --                         "missing" = not installed at all (C_AddOns.DoesAddOnExist false)
    --   spec.masterOff        EllesmereUIDB.thirdPartySkinsOff = true
    --   spec.entries          EllesmereUIDB.thirdPartySkinAddons (e.g. { PremadeGroupsFilter = false })
    --   spec.omit             a list of facade members (primitives or getters) left out of S, as an
    --                         EllesmereUI whose facade changed shape (e.g. { "StateButtonLabel" })
    --   spec.raise            the name of one primitive that records its call, then error()s
    -- Installs C_AddOns too (the base deliberately leaves it out), answering from `m.loadedAddons`,
    -- with this addon's own folder loaded. Handle: m.eui = { registry, order, fired, calls, looks, accent,
    -- dispatch(name), dispatchAll(), callsFor(fn, target), count(fn) }.
    M.installEUI = function(spec)
        spec = spec or {}
        local eui = { registry = {}, order = {}, fired = {}, calls = {}, looks = {},
                      accent = { 0.05, 0.8, 0.6 } }
        M.eui = eui
        M.loadedAddons = {
            PremadeGroupsFilterExtension = true, PremadeGroupsFilter = true, EllesmereUI = true,
            EllesmereUIBlizzardSkin = spec.child ~= false,
            PremadeGroupsFilter_EllesmereUI = spec.pgfSkin ~= false and spec.pgfSkin ~= "missing",
        }
        M.C_AddOns = {
            IsAddOnLoaded = function(name)
                local on = M.loadedAddons[name] == true
                return on, on
            end,
            GetAddOnMetadata = function() return nil end,
            DoesAddOnExist = function(name)
                if name == "PremadeGroupsFilter_EllesmereUI" then return spec.pgfSkin ~= "missing" end
                return M.loadedAddons[name] ~= nil
            end,
        }
        M.EllesmereUIDB = {
            thirdPartySkinsOff = spec.masterOff and true or nil,
            thirdPartySkinAddons = spec.entries or {},
        }
        local function masterOn()
            local d = M.EllesmereUIDB
            return not (d and d.thirdPartySkinsOff)
        end
        local function addonOn(name)
            local t = M.EllesmereUIDB and M.EllesmereUIDB.thirdPartySkinAddons
            return not (t and t[name] == false)
        end
        -- EllesmereUI's whole facade as LibKa0s-Skin-1.0's provider requires it (SkinEUI.lua's
        -- NATIVE_LIST and its three getters): a facade missing one is refused on arrival.
        local PRIMITIVES = { "Shell", "Panel", "Inset", "FadeRegions", "FadeNineSlice", "Button",
            "WhiteButtonLabel", "StateButtonLabel", "EditBox", "Checkbox", "Dropdown", "ScrollBar",
            "Tab", "SetTabSelection", "CloseButton", "PageButton", "SquareIcon", "SortHeaderBar",
            "Font", "White", "ApplyBarFill" }
        local function facade(name)
            local S = { apiVersion = 3 }
            for _, fname in ipairs(PRIMITIVES) do
                S[fname] = function(target, opts)
                    eui.calls[#eui.calls + 1] = { fn = fname, target = target, opts = opts, skin = name }
                end
            end
            -- The theme's accent: tests change eui.accent to drive a live looks change.
            S.GetAccentColor = function() local a = eui.accent; return a[1], a[2], a[3] end
            S.GetFont = function() return "Fonts\\EUI.ttf", "" end
            S.GetPanelColor = function() return 0.05, 0.05, 0.06, 0.95 end
            S.GetStyle = function() return "eui" end
            S.OnLooksChanged = function(fn) eui.looks[#eui.looks + 1] = fn end
            S.IsEnabled = function() return masterOn() and addonOn(name) end
            if spec.raise then
                local record = S[spec.raise]
                S[spec.raise] = function(target, opts)
                    record(target, opts)
                    error("EllesmereUI fake: " .. spec.raise .. " raised")
                end
            end
            for _, fname in ipairs(spec.omit or {}) do S[fname] = nil end
            return S
        end
        function eui.dispatch(name)
            local fn = eui.registry[name]
            if not fn or eui.fired[name] or not (masterOn() and addonOn(name)) then return false end
            if M.loadedAddons.EllesmereUIBlizzardSkin ~= true then return false end
            eui.fired[name] = true
            fn(facade(name))
            return true
        end
        function eui.dispatchAll()
            local any = false
            for _, name in ipairs(eui.order) do any = eui.dispatch(name) or any end
            return any
        end
        function eui.callsFor(fname, target)
            local out = {}
            for _, c in ipairs(eui.calls) do
                if c.fn == fname and (target == nil or c.target == target) then out[#out + 1] = c end
            end
            return out
        end
        function eui.count(fname) return #eui.callsFor(fname) end
        M.EllesmereUI = {
            RegisterSkin = function(name, fn)
                if type(name) ~= "string" or type(fn) ~= "function" or eui.registry[name] then return end
                eui.registry[name] = fn
                eui.order[#eui.order + 1] = name
            end,
        }
        return eui
    end

    return M
end

return build
