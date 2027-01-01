local _, NS = ...
-- modules/PanelRows.lua — the filter panel's rows: their widgets, tooltips, dropdowns, the presets
-- row, the action row and the copy box. modules/Panel.lua builds the frame, its header, the paint,
-- the test mode and the events, and calls the row builders in order (NS.PanelRows.BUILDERS). Split
-- out of Panel.lua under layout-§1's on-notice band (PGE-43); it publishes NS.PanelRows, which
-- Panel.lua takes as file-scope upvalues at load, so it loads first.
--
-- Rows are stacked top-down by the builders below; each input sits a fixed gap to the right of its
-- own label, so a longer (or translated) label pushes its input along instead of under it, and the
-- expanded height is measured from the stack. The dropdowns share one right-aligned column.
--
-- Every option has a hover tooltip, and so does every multi-select menu entry, through the library
-- menu's `tooltip` row option. A checkbox's hit rect is stretched over its label, so hovering or clicking the
-- label acts on the box.
--
-- No code here calls SetText on a Blizzard frame: every SetText below lands on a frame or font
-- string this file created. Searching goes through Apply.Run{ search = true }, called only from the
-- Apply button's OnClick (a hardware event).

NS.Panel = NS.Panel or {}
local Panel = NS.Panel
local Rows = {}
NS.PanelRows = Rows

local L = NS.L

-- One pitch for every row, checkbox, dropdown and button rows alike (owner requirement); only the
-- gap under the Toggle row, the gaps around the Presets row and the gap above Apply are wider
-- (ACTION_GAP).
local ROW_H         = 26
local SELECT_ROW_H  = ROW_H       -- a row holding a dropdown
local BUTTON_ROW_H  = ROW_H
local LABEL_X       = 35
-- The check button: the skin's Checkbox draws its box `CHECK_INSET` (modules/Panel.lua) inside the
-- frame, so 24 gives a 16px box (PGF's EllesmereUI skin's). It sits centered where UICheckButtonTemplate's 32px button sat
-- (4 above the row top, TEMPLATE_CHECK_SIZE), so rows keep their centers and labels; the hit rect
-- still reaches the label.
local CHECK_SIZE    = 24
local TEMPLATE_CHECK_SIZE = 32
local INPUT_GAP     = 10
-- The level box to the Smart box's frame. Both skins draw the box ~4px inside its frame (EllesmereUI's
-- borderInset; Blizzard's art margin) and keep its left edge, so the visible gap is SMART_GAP + 4:
-- 60 at the owner's request (20, doubled to 40, then 50% more).
local SMART_GAP     = 56
local BUTTON_GAP    = 4
local BUTTON_PAD    = 20          -- a button's width past its text
local READOUT_PULL  = 6           -- the dungeon readout sits this much closer under the key-level row
local ACTION_GAP    = 8           -- the extra space under the Toggle row, around the Presets row and above Apply
local DROPDOWN_H    = 26          -- every dropdown's height, WowStyle1DropdownTemplate's when the client does not say
local ACTION_W      = 88          -- Apply and Clear, at least
local SELECT_W      = 225         -- the regions, playstyle and composition dropdowns
local PRESET_BUTTON_MIN_W = 64     -- Save / Save as / Delete never narrower than this
-- A dropdown's arrow is the library's Ka0s `chevron-down` in the skin's color (PGE-56), in from the
-- right end. GLYPH_SIZE is the size the library draws it at; the label stops short of it.
local GLYPH_SIZE    = 12
local GLYPH_PAD     = 8
local NO_PRESET     = ""          -- the value of the Presets menu's "no presets" row: picks nothing
-- The readout's two colors: a dungeon still to time in the accent, a timed one disabled. Read from
-- the skin at write time (ffd100 and 808080 on Ka0s Default, NS.SkinEscape's byte rounding).
local TARGETED_TOKEN, NOT_TARGETED_TOKEN = "text.accent", "text.disabled"
local POPUP_SAVE_AS = "PGFE_PRESET_SAVE_AS"
local POPUP_DELETE  = "PGFE_PRESET_DELETE"


local function stoodDown() return NS.IsStoodDown() end

local function trim(s) return type(s) == "string" and s:match("^%s*(.-)%s*$") or "" end

-- The copy box's N-N, or empty while "Untimed dungeons at key level" is off: there is no key level
-- to search for then (owner request), and the box is dimmed and disabled anyway.
local function rangeText()
    local f = NS.Filters.Get()
    if not f.keyTargeting then return "" end
    return NS.Targeting.RangeText(f.keyLevel)
end

-- ── tooltips ────────────────────────────────────────────────────────────────────────────────────

-- The option's name, then what it does, wrapped: white and gold under Ka0s Default, the Blizzard
-- settings convention. The lines take the skin's tooltip roles (skinning-§7; the frame stays
-- GameTooltip's): the name is the owner token `pg.tipName`, which keeps that white and follows
-- `gtip.title` elsewhere, and the body `gtip.line`, a tooltip's body line in every skin.
local function fillTooltip(tip, title, text)
    local tr, tg, tb = NS.SkinColor("pg.tipName")
    tip:SetText(title, tr, tg, tb)
    if text then
        local r, g, b = NS.SkinColor("gtip.line")
        tip:AddLine(text, r, g, b, true)
    end
end

-- WHERE A PANEL TOOLTIP OPENS (LibKa0s#92, AD-92-PGFE; standalone-windows, *Tooltip placement*).
-- Every option on the panel is a BODY element: the panel's content is its controls, and the chrome
-- row names only the title band and its marks (W.HeaderButtons places those, above the mark). So
-- the tooltip opens beside the window group, the panel alone (PGF's dialog it docks under is PGF's,
-- not this addon's), right of it when it fits and otherwise left, its top level with the hovered
-- control, TIP_GAP out, on a tooltip owned at ANCHOR_NONE. It was owned at the right-hand corner
-- anchor, the corner offset the rule retires. LibKa0s-Tooltip-1.0 minor 2's PlaceOr runs the whole
-- body chain (PlaceBeside, else PlaceAttached, which flips below at the screen top, else attached
-- above by a relative point) and remembers it for Replace (RV124A-PGFE, tipplaceor). With the
-- library absent it attaches centered above the control by the same relative point; never the
-- cursor.
local function placeTip(tip, widget)
    local Tip = LibStub and LibStub("LibKa0s-Tooltip-1.0", true)
    if Tip and type(Tip.PlaceOr) == "function" then
        Tip.PlaceOr(tip, widget, "body", Panel.frame)
        return
    end
    tip:ClearAllPoints()
    tip:SetPoint("BOTTOM", widget, "TOP", 0, 2)
end

-- A hover tooltip on a widget this file built: owned, filled, shown (so its size is known), then
-- placed. HookScript, not SetScript: UIPanelButtonTemplate has its own OnEnter/OnLeave, which keep
-- running. `text` may be a function, read at each hover (Apply and Clear say why they are disabled
-- while the panel shows alone). Leave hides it only while this widget still owns it: Tooltip minor
-- 2's HideFor (RV124A-PGFE, tiphidefor), so a tooltip another frame took is left alone.
local function tooltip(widget, title, text)
    widget:HookScript("OnEnter", function(self)
        if stoodDown() then return end
        GameTooltip:SetOwner(self, "ANCHOR_NONE")
        fillTooltip(GameTooltip, title, type(text) == "function" and text() or text)
        GameTooltip:Show()
        placeTip(GameTooltip, self)
    end)
    widget:HookScript("OnLeave", function(self)
        if stoodDown() then return end
        local Tip = LibStub and LibStub("LibKa0s-Tooltip-1.0", true)
        if Tip and type(Tip.HideFor) == "function" then
            Tip.HideFor(GameTooltip, self)
        else
            GameTooltip:Hide()
        end
    end)
end

-- The client's dropdown, with the library absent: a button or a menu entry (Blizzard_Menu
-- SetTooltip), where the menu owns, shows and hides the tooltip and this only fills it. A
-- WowStyle1DropdownTemplate's own OnEnter/OnLeave drive its hover art, so it never gets the script
-- hooks above.
local function menuTooltip(obj, title, text)
    obj:SetTooltip(function(tip)
        if stoodDown() then return end
        fillTooltip(tip, title, text)
    end)
end

-- The library's menu row (the row options of W.ContextMenu, LibKa0s-Widgets-1.0 minor 21, which a
-- dropdown's options share): a `tooltip` renderer, so the lines take the same two roles as every
-- other tooltip here. The library takes it off with the row and with the menu, and PLACES it: a
-- renderer's tooltip shown and owned by the row opens beside the menu, the entry's window (body rule
-- 6; Widgets' __rowTip, LibKa0s#92). So it is owned at ANCHOR_NONE and anchored nowhere here; it was
-- owned at the right-hand corner anchor, the corner offset the rule retires.
local function rowTooltip(title, text)
    return function(row)
        if stoodDown() then return end
        GameTooltip:SetOwner(row, "ANCHOR_NONE")
        fillTooltip(GameTooltip, title, text)
        GameTooltip:Show()
    end
end

-- ── small builders ──────────────────────────────────────────────────────────────────────────────

local function label(parent, text, x, y, font)
    local fs = parent:CreateFontString(nil, "ARTWORK", font or "GameFontHighlight")
    fs:SetPoint("TOPLEFT", x, y)
    fs:SetHeight(ROW_H)
    fs:SetJustifyH("LEFT")
    fs:SetText(text)
    return fs
end

local function button(parent, text, tip, onClick)
    local b = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    b:SetHeight(22)
    b:SetText(text)
    b:SetScript("OnClick", function()
        if stoodDown() then return end
        onClick()
    end)
    tooltip(b, text, tip)
    return b
end

local function textWidth(b)
    local w = b:GetTextWidth()
    return type(w) == "number" and w or 0
end

-- One width for a row of buttons: the widest text plus padding, never under `minW`.
local function sameWidth(buttons, minW)
    local w = minW
    for _, b in ipairs(buttons) do w = math.max(w, textWidth(b) + BUTTON_PAD) end
    for _, b in ipairs(buttons) do b:SetWidth(w) end
    return w
end

-- Lays `buttons` out right to left from the body's right edge, BUTTON_GAP apart.
local function rightAligned(buttons, y)
    local n = #buttons
    buttons[n]:SetPoint("TOPRIGHT", 0, y)
    for i = n - 1, 1, -1 do buttons[i]:SetPoint("RIGHT", buttons[i + 1], "LEFT", -BUTTON_GAP, 0) end
end

-- A checkbox's hit rect stretched right over its label (a negative inset grows it), so hovering or
-- clicking the label acts on the box. `gap` is the space from the box's right edge to the label.
local function stretchHitRect(cb, fs, gap)
    local w = fs:GetStringWidth()
    if type(w) ~= "number" then return end
    cb:SetHitRectInsets(0, -(gap + w), 0, 0)
end

-- ── readout and range ───────────────────────────────────────────────────────────────────────────

-- `dungeons`: a list the caller already read (false for "still loading"); nil reads it here.
local function updateReadout(f, dungeons)
    if dungeons == nil then dungeons = NS.Season.GetDungeons() end
    if not dungeons then
        f.readout:SetText(L.READOUT_LOADING) -- Season.GetDungeons already asked the server
        return
    end
    local level, parts = NS.Filters.Get().keyLevel, {}
    local on, off = NS.SkinEscape(TARGETED_TOKEN) or "", NS.SkinEscape(NOT_TARGETED_TOKEN) or ""
    for i, d in ipairs(dungeons) do
        parts[i] = ("%s%s %d|r"):format((d.bestTimed < level) and on or off, d.short, d.bestTimed)
    end
    f.readout:SetText(table.concat(parts, "  "))
    -- One line, no wrap: when a season's names do not fit with two spaces, close them to one.
    local w = f.readout:GetWidth()
    if type(w) == "number" and w > 0 and f.readout:GetStringWidth() > w then
        f.readout:SetText(table.concat(parts, " "))
    end
end

local function updateRange(f) f.rangeBox:SetText(rangeText()) end

-- Smart key level: the addon sets the level itself (Filters.ApplySmartLevel). Nothing is written
-- while stood down.
local function applySmart()
    if not stoodDown() then NS.Filters.ApplySmartLevel() end
end

local function isSmart() return NS.Filters.Get().smartKeyLevel == true end

-- With Smart on the level box is locked: no focus, no typing, grayed text. The mouse stays on so
-- its tooltip still says why. Locked, the box takes `text.disabled` over S.EditBox's own text color;
-- unlocked it takes that color back, `input.text`, the same as the Age box beside it. `role` is the
-- string's own color while lit: `input.text` for a box and `text.body` for a label. A skin may
-- leave `input.text` unset. Written again on every Refresh, which a skin switch runs.
local function dimText(fs, dim, role)
    local r, g, b, a = NS.SkinColor(dim and "text.disabled" or role)
    if r == nil then r, g, b, a = NS.SkinColor("text.body") end
    fs:SetTextColor(r, g, b, a)
end

local function setLocked(box, on)
    if on then box:ClearFocus() end
    box:SetEnabled(not on)
    dimText(box, on, "input.text")
end

-- ── row builders (each returns the next row's y) ────────────────────────────────────────────────

local function checkButton(f, parent, key)
    local cb = CreateFrame("CheckButton", nil, parent, "UICheckButtonTemplate")
    cb:SetSize(CHECK_SIZE, CHECK_SIZE)
    cb:SetScript("OnClick", function(self)
        if stoodDown() then return end
        NS.Filters.Set(key, self:GetChecked() and true or false)
        Panel.Refresh()
    end)
    f.checks[key] = cb
    return cb
end

-- A row's check button: 4 above its row top at the template's 32px, moved down by half the
-- difference, so it is centered on the row.
local function checkTop(y) return y + 4 - (TEMPLATE_CHECK_SIZE - CHECK_SIZE) / 2 end

local function checkRow(f, parent, key, text, y, tip)
    local cb = checkButton(f, parent, key)
    cb:SetPoint("TOPLEFT", 0, checkTop(y))
    local fs = label(parent, text, LABEL_X, y)
    stretchHitRect(cb, fs, LABEL_X - CHECK_SIZE)
    tooltip(cb, text, tip)
    return cb, fs
end

-- What a number box's debug line calls it.
local BOX_NAME = { keyLevel = "key level", maxAge = "max age" }

-- A numeric box of `digits` digits over filter option `key`, INPUT_GAP right of `after` (its row's
-- label). A value is committed only whole: on Enter or when the box loses focus, never per
-- keystroke (typing `45` would otherwise store `4` first). `accept(n)` stores a valid number and
-- returns true; anything rejected puts the stored value back, so the box never shows a value that
-- is not stored. Escape reverts. Nothing is written while stood down, or while `locked()` answers
-- true (the level box under Smart).
local function numberBox(parent, after, digits, key, accept, tip, locked)
    local box = CreateFrame("EditBox", nil, parent, "InputBoxTemplate")
    box:SetSize(12 + 8 * digits, 20)
    box:SetPoint("LEFT", after, "RIGHT", INPUT_GAP, 0)
    box:SetAutoFocus(false)
    box:SetNumeric(true)
    box:SetMaxLetters(digits)
    local function resync(self) self:SetText(tostring(NS.Filters.Get()[key] or "")) end
    local function commit(self)
        if stoodDown() then return end
        if locked and locked() then return resync(self) end
        local n = tonumber(self:GetText())
        if n and accept(n) then return end
        NS.Debug("Panel", "%s '%s' refused: %s kept", BOX_NAME[key], self:GetText(), NS.Filters.Get()[key])
        resync(self)
    end
    box:SetScript("OnEnterPressed", function(self) commit(self); self:ClearFocus() end)
    box:SetScript("OnEditFocusLost", commit)
    box:SetScript("OnEscapePressed", function(self) resync(self); self:ClearFocus() end)
    tooltip(box, after:GetText(), tip)
    return box
end

-- The Smart checkbox, right of the level box, with its own label. The label starts the rows'
-- LABEL_X - CHECK_SIZE past the box's right edge, so the box-to-text gap matches every row's.
local function buildSmart(f, body, after)
    local cb = checkButton(f, body, "smartKeyLevel")
    cb:SetPoint("LEFT", after, "RIGHT", SMART_GAP, 0)
    local fs = body:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
    fs:SetPoint("LEFT", cb, "RIGHT", LABEL_X - CHECK_SIZE, 0)
    fs:SetText(L.SMART)
    stretchHitRect(cb, fs, LABEL_X - CHECK_SIZE)
    tooltip(cb, L.SMART, L.SMART_TOOLTIP)
    f.smartLabel = fs
end

-- The first row: "Enable the extension's filters", the panel face of the `filtersActive` setting
-- (settings/Panel.lua; the same row is on the settings page). The click writes through the schema
-- seam, whose onChange (Apply.OnFiltersToggled) removes or rewrites the managed block and refreshes
-- this panel. Separate from the addon's master Enable, which hides the panel altogether.
local function buildActiveRow(f, body, y)
    local cb = CreateFrame("CheckButton", nil, body, "UICheckButtonTemplate")
    cb:SetSize(CHECK_SIZE, CHECK_SIZE)
    cb:SetPoint("TOPLEFT", 0, checkTop(y))
    cb:SetScript("OnClick", function(self)
        if stoodDown() then return end
        NS.Filters.SetActive(self:GetChecked() and true or false)
    end)
    local fs = label(body, L.FILTERS_ACTIVE, LABEL_X, y)
    stretchHitRect(cb, fs, LABEL_X - CHECK_SIZE)
    tooltip(cb, L.FILTERS_ACTIVE, L.FILTERS_ACTIVE_TOOLTIP)
    f.activeCheck = cb
    return y - ROW_H - ACTION_GAP
end

local function buildKeyRow(f, body, y)
    local _, text = checkRow(f, body, "keyTargeting", L.KEY_TARGETING, y, L.KEY_TARGETING_TOOLTIP)
    f.levelBox = numberBox(body, text, 2, "keyLevel", function(n)
        if not NS.Targeting.IsValidLevel(n) then return false end
        NS.Filters.Set("keyLevel", n)
        updateReadout(f)
        updateRange(f)
        return true
    end, L.LEVEL_TOOLTIP, isSmart)
    buildSmart(f, body, f.levelBox)
    -- The readout is one row like the others: one line, centered on it.
    local readout = body:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    readout:SetPoint("TOPLEFT", LABEL_X, y - ROW_H + READOUT_PULL)
    readout:SetPoint("TOPRIGHT", 0, y - ROW_H + READOUT_PULL)
    readout:SetHeight(ROW_H)
    readout:SetJustifyH("LEFT")
    readout:SetJustifyV("MIDDLE")
    readout:SetWordWrap(false)
    f.readout = readout
    return y - 2 * ROW_H + READOUT_PULL
end

-- ── dropdowns ───────────────────────────────────────────────────────────────────────────────────
--
-- The library's flat dropdown, its skinned menu and its tick (core/WidgetsSetup.lua), under the
-- library's own arrow, moved in from the edge. DROPDOWN_H keeps the row pitch and the height the Presets buttons take. The
-- label stays on one line, as a client dropdown's does, and stops at the arrow: the Presets button
-- is the row's narrow slot and a preset's name may run to 32 letters. With the library absent each
-- dropdown is the client's template, its art and menu as Blizzard draws them.

local function flatDropdown(parent, width)
    local dd = NS.MakeDropdown(parent, width)
    if not dd then return nil end
    dd:SetHeight(DROPDOWN_H)
    dd.text:SetWordWrap(false)
    dd.text:SetPoint("RIGHT", -(GLYPH_PAD + GLYPH_SIZE), 0)
    dd.arrow:ClearAllPoints()
    dd.arrow:SetPoint("RIGHT", dd, "RIGHT", -GLYPH_PAD, 0)
    return dd
end

local function stockDropdown(parent)
    return CreateFrame("DropdownButton", nil, parent, "WowStyle1DropdownTemplate")
end

-- EllesmereUI draws its own arrow on the dropdowns it paints, so the library's hides then.
local function syncArrows(f)
    local shown = not NS.SkinEUIPainted()
    for _, dd in ipairs(f.dropdowns) do
        if dd.arrow then dd.arrow:SetShown(shown) end
    end
end

-- ── multi-select dropdowns (server regions, playstyle) ──────────────────────────────────────────
--
-- A multi-select in the library's menu, right-aligned on its row so every dropdown shares one column.
-- An Any entry heads the list: ticked when the selection means Any (none ticked, or every one
-- ticked, Filters.IsAny), and a click on it clears the selection. The menu stays open and re-reads
-- every entry's tick. The stored filters are the selection, so each row answers through `isActive`
-- and writes through `dd.presets`, and the library's own `_selected` stays empty. The button shows our
-- own summary, not the library's: Any, the labels when they fit, else a count, written after its
-- UpdateMultiLabel (onMultiSelect runs last). Every entry has its tooltip and the Any entry sits above
-- a divider, in the library's menu and, with the library absent, in the client's (Blizzard_Menu
-- CreateCheckbox).

local SELECT_TEXT_MAX = 30

-- A multi-select whose options narrow together (regions, playstyles: any of them passes) reads
-- all-ticked as Any; one whose options stack (composition: each excludes more) does not, so its
-- `total` is huge and only an empty set is Any.
local function anyTotal(spec)
    return spec.allIsAny == false and math.huge or #spec.keys()
end

local function selectionSummary(selected, total, labels)
    if NS.Filters.IsAny(selected, total) then return L.SELECT_ANY end
    local names = {}
    for i, key in ipairs(selected) do names[i] = labels[key] or key end
    local text = table.concat(names, ", ")
    if #text > SELECT_TEXT_MAX then return L.SELECT_COUNT:format(#selected) end
    return text
end

local function flatMulti(dd, spec, h)
    dd:SetMulti(true)
    local options = {
        { value = "all", label = L.SELECT_ANY, isActive = h.isAny,
          tooltip = rowTooltip(L.SELECT_ANY, L.SELECT_ANY_TOOLTIP) },
        { divider = true },
    }
    local writes = { all = h.setAny }
    for _, key in ipairs(spec.keys()) do
        local text = spec.labels[key] or key
        options[#options + 1] = {
            value = key, label = text,
            isActive = function() return h.isOn(key) end,
            tooltip = rowTooltip(text, spec.tips[key]),
        }
        writes[key] = function() h.setOn(key) end
    end
    dd.presets = writes
    dd.onMultiSelect = h.refreshText
    dd:SetOptions(options)
    tooltip(dd, spec.title, spec.tip)
end

local function stockMulti(dd, spec, h)
    dd:SetupMenu(function(_, root)
        menuTooltip(root:CreateCheckbox(L.SELECT_ANY, h.isAny, h.setAny), L.SELECT_ANY, L.SELECT_ANY_TOOLTIP)
        root:CreateDivider()
        for _, key in ipairs(spec.keys()) do
            local text = spec.labels[key] or key
            menuTooltip(root:CreateCheckbox(text, h.isOn, h.setOn, key), text, spec.tips[key])
        end
    end)
    menuTooltip(dd, spec.title, spec.tip)
end

-- spec = { title = text, tip = text, keys = fn() -> ordered keys, labels = { [key] = text },
--          tips = { [key] = text }, isOn = fn(key), toggle = fn(key), clear = fn(),
--          selected = fn() -> ordered selected keys }
local function multiSelect(body, y, spec)
    local flat = flatDropdown(body, SELECT_W)
    local dd = flat or stockDropdown(body)
    if not flat then dd:SetWidth(SELECT_W) end
    dd:SetPoint("TOPRIGHT", 0, y)
    local function isAny() return NS.Filters.IsAny(spec.selected(), anyTotal(spec)) end
    -- An all-ticked set reads as Any, so its entries show unticked, as an empty one's do.
    local function isOn(key) return spec.isOn(key) and not isAny() end
    local function refreshText()
        local text = selectionSummary(spec.selected(), anyTotal(spec), spec.labels)
        if flat then dd.text:SetText(text) else dd:OverrideText(text) end
    end
    local function respond(write, key)
        if not stoodDown() then
            write(key)
            refreshText()
        end
        return MenuResponse and MenuResponse.Refresh
    end
    local handlers = {
        isAny = isAny, isOn = isOn, refreshText = refreshText,
        setOn = function(key) return respond(spec.toggle, key) end,
        setAny = function() return respond(spec.clear) end,
    }
    if flat then flatMulti(dd, spec, handlers) else stockMulti(dd, spec, handlers) end
    dd.RefreshSummary = refreshText
    return dd
end

local function keyedTips(keys, prefix)
    local out = {}
    for _, key in ipairs(keys) do out[key] = L[prefix .. key:upper()] end
    return out
end

local function buildRegionRow(f, body, y)
    checkRow(f, body, "regionsEnabled", L.REGIONS, y, L.REGIONS_TOOLTIP)
    local portal = NS.Regions.GetPortal()
    local keys = (portal and NS.Regions.KEYS[portal]) or {}
    f.regionSelect = multiSelect(body, y, {
        title = L.REGIONS, tip = L.REGIONS_SELECT_TOOLTIP,
        keys = function() return keys end,
        labels = NS.Regions.LABELS,
        tips = keyedTips(keys, "REGION_TIP_"),
        isOn = function(key) return NS.Filters.Get().regions[key] == true end,
        toggle = function(key) NS.Filters.ToggleRegion(key, portal) end,
        clear = function() NS.Filters.ClearRegions(portal) end,
        selected = function() return NS.Filters.SelectedRegions(portal) end,
    })
    f.regionSelect:SetShown(portal ~= nil)
    f.regionsUnsupported = body:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
    f.regionsUnsupported:SetPoint("TOPRIGHT", 0, y - 5)
    f.regionsUnsupported:SetText(L.REGIONS_UNSUPPORTED)
    f.regionsUnsupported:SetShown(portal == nil)
    return y - SELECT_ROW_H
end

-- The game's own localized playstyle names (GROUP_FINDER_GENERAL_PLAYSTYLE1..4, Blizzard
-- LFGList.lua), read at build time; enUS fallbacks if a global is absent.
local function playstyleLabels()
    local out = {}
    for i, key in ipairs(NS.Filters.PLAYSTYLES) do
        out[key] = _G["GROUP_FINDER_GENERAL_PLAYSTYLE" .. i] or L["PLAYSTYLE_" .. key:upper()]
    end
    return out
end

local function buildPlaystyleRow(f, body, y)
    checkRow(f, body, "playstyleEnabled", L.PLAYSTYLE, y, L.PLAYSTYLE_TOOLTIP)
    f.playstyleSelect = multiSelect(body, y, {
        title = L.PLAYSTYLE, tip = L.PLAYSTYLE_SELECT_TOOLTIP,
        keys = function() return NS.Filters.PLAYSTYLES end,
        labels = playstyleLabels(),
        tips = keyedTips(NS.Filters.PLAYSTYLES, "PLAYSTYLE_TIP_"),
        isOn = function(key) return NS.Filters.Get().playstyles[key] == true end,
        toggle = NS.Filters.TogglePlaystyle,
        clear = NS.Filters.ClearPlaystyles,
        selected = NS.Filters.SelectedPlaystyles,
    })
    return y - SELECT_ROW_H
end

-- Composition: the two exclusions as one multi-select (owner request). The options stack (each hides
-- more groups), so ticking both is a filter of its own, not Any.
local function buildCompositionRow(f, body, y)
    checkRow(f, body, "compositionEnabled", L.COMPOSITION, y, L.COMPOSITION_TOOLTIP)
    local keys = NS.Filters.COMPOSITION
    f.compositionSelect = multiSelect(body, y, {
        title = L.COMPOSITION, tip = L.COMPOSITION_SELECT_TOOLTIP,
        keys = function() return keys end,
        labels = { noSameSpec = L.NO_SAME_SPEC, noSameClassRole = L.NO_SAME_CLASSROLE },
        tips = { noSameSpec = L.NO_SAME_SPEC_TOOLTIP, noSameClassRole = L.NO_SAME_CLASSROLE_TOOLTIP },
        allIsAny = false,
        isOn = function(key) return NS.Filters.Get()[key] == true end,
        toggle = NS.Filters.ToggleComposition,
        clear = NS.Filters.ClearComposition,
        selected = NS.Filters.SelectedComposition,
    })
    return y - SELECT_ROW_H
end

local function buildLeaderRow(f, body, y)
    checkRow(f, body, "experiencedLeader", L.EXPERIENCED_LEADER, y, L.LEADER_TOOLTIP)
    return y - ROW_H
end

local function buildAgeRow(f, body, y)
    local _, text = checkRow(f, body, "maxAgeEnabled", L.MAX_AGE, y, L.MAX_AGE_TOOLTIP)
    f.ageBox = numberBox(body, text, 3, "maxAge", function(n)
        if not NS.Filters.IsWholeInRange(n, NS.Filters.MAX_AGE) then return false end
        NS.Filters.Set("maxAge", n)
        return true
    end, L.AGE_BOX_TOOLTIP)
    local minutes = body:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
    minutes:SetPoint("LEFT", f.ageBox, "RIGHT", 6, 0)
    minutes:SetText(L.MINUTES)
    return y - ROW_H
end

-- ── presets ─────────────────────────────────────────────────────────────────────────────────────

local function isSelectedPreset(name) return name == NS.Presets.GetSelected() end

local presetRows = {}

-- Row `i` of the menu, refilled: Refresh runs on every season event, so it allocates no row twice.
local function presetRow(i, value, text)
    local row = presetRows[i] or {}
    presetRows[i] = row
    row.value, row.label = value, text
end

-- The library's single-select menu, its rows refilled on every Refresh: a preset saved or deleted on
-- another character shows here. An empty list reads as one row that picks nothing.
local function syncPresets(dd)
    local names = NS.Presets.List()
    for i, name in ipairs(names) do presetRow(i, name, name) end
    if #names == 0 then presetRow(1, NO_PRESET, L.PRESET_EMPTY) end
    for i = math.max(#names, 1) + 1, #presetRows do presetRows[i] = nil end
    dd:SetOptions(presetRows)
    local selected = NS.Presets.GetSelected()
    dd:SetValue(selected, selected or L.PRESET_NONE)
end

local function flatPresets(dd)
    dd.onSelect = function(name)
        if name ~= NO_PRESET then Panel.SelectPreset(name) end
        syncPresets(dd)
    end
    dd.RefreshPresets = syncPresets
    syncPresets(dd)
    tooltip(dd, L.PRESETS, L.PRESETS_TOOLTIP)
end

local function presetMenu(_, root)
    local names = NS.Presets.List()
    if #names == 0 then
        root:CreateTitle(L.PRESET_EMPTY)
        return
    end
    for _, name in ipairs(names) do
        root:CreateRadio(name, isSelectedPreset, Panel.SelectPreset, name)
    end
end

local function stockPresets(dd)
    dd:SetDefaultText(L.PRESET_NONE)
    dd:SetupMenu(presetMenu)
    dd.RefreshPresets = dd.GenerateMenu
    menuTooltip(dd, L.PRESETS, L.PRESETS_TOOLTIP)
end

local function saveAs(name)
    name = trim(name)
    local ok, note, arg = NS.Presets.Save(name)
    if not ok then
        NS.Print(L.PRESET_BAD_NAME)
        return
    end
    NS.Print(L.PRESET_SAVED:format(name))
    NS.Presets.Report(note, arg)
    Panel.Refresh()
end

local function deletePreset(name)
    NS.Presets.Delete(name)
    NS.Print(L.PRESET_DELETED:format(name))
    Panel.Refresh()
end

local function popupBox(popup) return popup and (popup.EditBox or popup.editBox) end

local function definePopups()
    StaticPopupDialogs[POPUP_SAVE_AS] = {
        text = L.PRESET_SAVE_AS_PROMPT, button1 = L.SAVE, button2 = L.CANCEL,
        hasEditBox = true, maxLetters = 32, timeout = 0, whileDead = true, hideOnEscape = true,
        preferredIndex = 3,
        OnAccept = function(popup)
            local box = popupBox(popup)
            if box and not stoodDown() then saveAs(box:GetText()) end
        end,
        EditBoxOnEnterPressed = function(box)
            if not stoodDown() then saveAs(box:GetText()) end
            StaticPopup_Hide(POPUP_SAVE_AS)
        end,
        EditBoxOnEscapePressed = function() StaticPopup_Hide(POPUP_SAVE_AS) end,
        OnHide = NS.RestorePopupStrata,   -- puts back a lift over the panel (core/Popup.lua)
    }
    StaticPopupDialogs[POPUP_DELETE] = {
        text = L.PRESET_DELETE_CONFIRM, button1 = YES, button2 = NO,
        timeout = 0, whileDead = true, hideOnEscape = true, preferredIndex = 3,
        OnAccept = function(_, name)
            if name and not stoodDown() then deletePreset(name) end
        end,
        OnHide = NS.RestorePopupStrata,
    }
end

-- One row (owner requirement): Save / Save as / Delete at one width that fits their text,
-- right-aligned; the dropdown takes the rest of the row, from the body's left edge to Save.
-- One row, set apart by ACTION_GAP above as below (owner request); the three buttons are as tall as
-- the dropdown beside them.
local function buildPresetRow(f, body, y)
    y = y - ACTION_GAP
    f.saveButton = button(body, L.SAVE, L.SAVE_TOOLTIP, function()
        local name = NS.Presets.GetSelected()
        if name then saveAs(name) end
    end)
    f.saveAsButton = button(body, L.SAVE_AS, L.SAVE_AS_TOOLTIP, function() NS.ShowPopup(POPUP_SAVE_AS) end)
    f.deleteButton = button(body, L.DELETE, L.DELETE_TOOLTIP, function()
        local name = NS.Presets.GetSelected()
        if name then NS.ShowPopup(POPUP_DELETE, name, nil, name) end
    end)
    local row = { f.saveButton, f.saveAsButton, f.deleteButton }
    sameWidth(row, PRESET_BUTTON_MIN_W)
    rightAligned(row, y)
    local flat = flatDropdown(body, SELECT_W)
    local dd = flat or stockDropdown(body)
    dd:SetPoint("TOPLEFT", 4, y)
    dd:SetPoint("RIGHT", f.saveButton, "LEFT", -BUTTON_GAP, 0)
    if flat then flatPresets(dd) else stockPresets(dd) end
    f.presetDropdown = dd
    local h = dd:GetHeight()
    h = (type(h) == "number" and h > 0) and h or DROPDOWN_H
    for _, b in ipairs(row) do b:SetHeight(h) end
    return y - BUTTON_ROW_H
end

-- ── apply / clear / copy box ────────────────────────────────────────────────────────────────────

-- Blizzard's Group Finder search box refuses SetText from addon code (securityDisableSetText), so
-- the range can never be written into it. Only keyboard focus is moved there, from the copy box's
-- Enter, so the player's own Ctrl+V and Enter fill it and search. Guarded: a client that refuses
-- the focus change leaves focus where it was.
local function focusSearchBox()
    local panel = LFGListFrame and LFGListFrame.SearchPanel
    local box = panel and panel.SearchBox
    if not (box and box.SetFocus and box:IsVisible()) then return end
    local ok, err = pcall(box.SetFocus, box)
    if not ok then NS.Debug("Panel", "search box focus refused: %s", err) end
end

local function reportResult(...)
    NS.Apply.Report(...)
    return (...)
end

-- The copy box (N-N) and its label, right-aligned at the end of the action row. A font string takes
-- no mouse, so a frame over the label carries the label's tooltip.
local function buildCopyBox(f, body, y)
    local box = CreateFrame("EditBox", nil, body, "InputBoxTemplate")
    box:SetSize(56, 20)
    box:SetJustifyH("CENTER")
    box:SetPoint("TOPRIGHT", 0, y - 1)
    box:SetAutoFocus(false)
    box:SetScript("OnEditFocusGained", function(self) self:HighlightText() end)
    box:SetScript("OnTextChanged", function(self, userInput)
        if not userInput then return end
        self:SetText(rangeText())
        self:HighlightText()
    end)
    box:SetScript("OnEnterPressed", function(self)
        self:ClearFocus()
        if not stoodDown() then focusSearchBox() end
    end)
    box:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    tooltip(box, L.COPY_SEARCH, L.COPY_SEARCH_TOOLTIP)
    f.rangeBox = box
    local fs = body:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
    fs:SetPoint("RIGHT", box, "LEFT", -INPUT_GAP, 0)
    fs:SetText(L.COPY_SEARCH)
    f.copyLabel = fs
    local hover = CreateFrame("Frame", nil, body)
    hover:SetAllPoints(fs)
    hover:EnableMouse(true)
    tooltip(hover, L.COPY_SEARCH, L.COPY_SEARCH_TOOLTIP)
    f.copyLabelHover = hover
end

-- The copy box only means something while dungeons are targeted by key level: with "Untimed
-- dungeons at key level" off, the box and its label are dimmed and the box disabled (owner request).
-- Their tooltips still show.
local function setCopyEnabled(f, on)
    setLocked(f.rangeBox, not on)
    dimText(f.copyLabel, not on, "text.body")
end

-- Apply leaves keyboard focus alone: taking it into the copy box held the keyboard (movement, chat)
-- until the player clicked away (owner request). Clicking the copy box selects its text; then
-- Ctrl+C, Enter (focus jumps to the search box), Ctrl+V, Enter. While the panel shows alone (test
-- mode) both are disabled, since both act on PGF's dialog, and their tooltips, which a disabled button
-- still draws (SetMotionScriptsWhileDisabled), say so.
local function buildActionRow(f, body, y)
    y = y - ACTION_GAP
    f.applyButton = button(body, L.APPLY, function()
        return f.alone and L.TEST_MODE_APPLY_TOOLTIP or L.APPLY_TOOLTIP
    end, function()
        reportResult(NS.Apply.Run{ search = true })
        Panel.Refresh()
    end)
    f.clearButton = button(body, L.CLEAR, function()
        return f.alone and L.TEST_MODE_CLEAR_TOOLTIP or L.CLEAR_TOOLTIP
    end, function()
        NS.Apply.Report(NS.Apply.Clear())
        Panel.Refresh()
    end)
    f.applyButton:SetMotionScriptsWhileDisabled(true)
    f.clearButton:SetMotionScriptsWhileDisabled(true)
    sameWidth({ f.applyButton, f.clearButton }, ACTION_W)
    f.applyButton:SetPoint("TOPLEFT", 4, y)
    f.clearButton:SetPoint("LEFT", f.applyButton, "RIGHT", BUTTON_GAP, 0)
    buildCopyBox(f, body, y)
    return y - BUTTON_ROW_H
end

local BUILDERS = { buildActiveRow, buildKeyRow, buildRegionRow, buildPlaystyleRow, buildCompositionRow, buildLeaderRow,
    buildAgeRow, buildPresetRow, buildActionRow }

-- ── published to modules/Panel.lua ──────────────────────────────────────────────────────────────

Rows.BUILDERS       = BUILDERS
Rows.stoodDown      = stoodDown
Rows.label          = label
Rows.syncArrows     = syncArrows
Rows.updateReadout  = updateReadout
Rows.updateRange    = updateRange
Rows.applySmart     = applySmart
Rows.isSmart        = isSmart
Rows.setLocked      = setLocked
Rows.setCopyEnabled = setCopyEnabled
Rows.definePopups   = definePopups
