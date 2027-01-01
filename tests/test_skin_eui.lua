-- tests/test_skin_eui.lua — EllesmereUI through LibKa0s's `eui` source (PG-06 of the skinning
-- rollout, owner ruling O4).
--
-- The addon's own bridge (core/EUIBridge.lua, modules/EUISkin.lua) is gone. What this suite pins is
-- the host half of the swap: the one-time migration carries the stored `euiSkin` choice to
-- `skin.source` on every profile (DECISIONS D3); the library is the one thing that registers the
-- folder with EllesmereUI; once EllesmereUI paints this owner the panel is handed to EllesmereUI's
-- facade, and before it does the panel wears Ka0s Default through the library's own; the collapsed
-- panel folds to EllesmereUI's 25px shell bar (D4); the diagnostics read EllesmereUI, and the key the
-- owner draws by, through the library's public API only; and no addon file reads EllesmereUIDB
-- (anti-pattern #107) or the library-internal __DrawsKey.
--
-- Every case builds its own instance.

local T = _G.PGFE_TEST
local test, assertEqual, assertTrue, assertFalse = T.test, T.assertEqual, T.assertTrue, T.assertFalse

local OWNER = "PremadeGroupsFilterExtension"
local SV = "PremadeGroupsFilterExtensionDB"

--- An instance booted over a SavedVariables file at schema 1 (before this step) holding `profiles`,
--- with EllesmereUI installed per `eui` (false: no EllesmereUI at all).
local function migrated(profiles, eui)
    local opts = {}
    if eui ~= false then opts.mock = function(mm) mm.installEUI(eui) end end
    local NS, _, m = T.newAddon(opts)
    _G[SV] = { global = { schemaVersion = 1 }, profileKeys = {}, profiles = profiles }
    NS.addon:OnInitialize()
    return NS, m, NS.addon.db.sv.profiles
end

local function source(p) return type(p.skin) == "table" and rawget(p.skin, "source") or nil end

-- ── the migration (D3) ───────────────────────────────────────────────────────────────────────────

test("eui migration: with EllesmereUI, every profile but an explicit false moves to skin.source eui", function()
    -- euiSkin defaulted to true and AceDB strips defaults, so a profile without the key chose it.
    -- red under: a step that reads only `euiSkin == true`, or one that walks the active profile only.
    local NS, _, profiles = migrated({
        Default = { panelCollapsed = true }, On = { euiSkin = true }, Off = { euiSkin = false },
    })
    assertEqual(NS.addon.db.global.schemaVersion, 3)
    assertEqual(source(profiles.Default), "eui", "no key: the old default, on")
    assertEqual(source(profiles.On), "eui")
    assertEqual(source(profiles.Off), nil, "an explicit false keeps the Ka0s source")
    for name, p in pairs(profiles) do assertEqual(p.euiSkin, nil, name .. " still carries euiSkin") end
    assertEqual(NS.SchemaRuntime.Get("skin.source"), "eui", "the active profile reads it through the schema")
end)

test("eui migration: without EllesmereUI every profile keeps the Ka0s source", function()
    local _, _, profiles = migrated({ Default = {}, On = { euiSkin = true } }, false)
    assertEqual(source(profiles.On), nil, "no EllesmereUI: nothing to select")
    assertEqual(profiles.On.euiSkin, nil, "the old key goes either way")
end)

test("eui migration: EllesmereUI without its Blizzard Skin child is not present", function()
    -- The library's `eui` condition: RegisterSkin only queues without the child (SkinEUI.lua).
    local _, _, profiles = migrated({ On = { euiSkin = true } }, { child = false })
    assertEqual(source(profiles.On), nil)
end)

test("eui migration: the store is applied as migrated, and the step runs once", function()
    local NS, m = migrated({ Default = {} })
    local Skin = m.LibStub("LibKa0s-Skin-1.0")
    assertEqual((Skin:GetChoice(OWNER)), "eui", "OnInitialize applied the migrated source")
    NS.addon.db.profile.skin.source = "ka0s"
    NS.addon:RunMigrations()
    assertEqual(NS.addon.db.profile.skin.source, "ka0s", "a later run never moves a player's pick back")
end)

-- ── the library is the bridge ────────────────────────────────────────────────────────────────────

test("eui: the folder is registered with EllesmereUI once, by the library", function()
    local _, _, m = T.enableAddon({ mock = function(mm) mm.installEUI() end })
    assertTrue(type(m.eui.registry[OWNER]) == "function", "the owner is in EllesmereUI's list")
    local n = 0
    for _, name in ipairs(m.eui.order) do if name == OWNER then n = n + 1 end end
    assertEqual(n, 1)
end)

test("eui: no addon file reads EllesmereUIDB or registers with EllesmereUI itself", function()
    -- skinning-§5, anti-pattern #107: SkinEUI.lua is the one reader. red under: a host gate copy.
    local files = { "core/SkinSetup.lua", "core/Database.lua", "core/PGFE.lua", "modules/Panel.lua",
        "modules/PanelRows.lua", "modules/PanelAccent.lua", "modules/Diagnostics.lua", "settings/Panel.lua" }
    for _, rel in ipairs(files) do
        local fh = assert(io.open(T.root .. "/" .. rel, "rb"))
        local src = fh:read("*a"); fh:close()
        assertTrue(src:find("EllesmereUIDB", 1, true) == nil, rel .. " reads EllesmereUIDB")
        assertTrue(src:find("RegisterSkin(", 1, true) == nil, rel .. " registers with EllesmereUI itself")
    end
    for _, gone in ipairs({ "core/EUIBridge.lua", "modules/EUISkin.lua" }) do
        local fh = io.open(T.root .. "/" .. gone, "rb")
        if fh then fh:close() end
        assertTrue(fh == nil, gone .. " is retired")
    end
end)

--- An enabled instance on the eui source with EllesmereUI's facade delivered, the panel shown.
local function painted(spec)
    local NS, _, m = T.enableAddon({ mock = function(mm) mm.installEUI(spec) end })
    NS.SchemaRuntime.Set("skin.source", "eui")
    m.eui.dispatch(OWNER)
    m.pgf.dialog.shown = true
    NS.Panel.UpdateVisibility()
    return NS, m
end

test("eui: once EllesmereUI paints the owner, the panel goes to its facade", function()
    local NS, m = painted()
    assertTrue(NS.SkinEUIPainted(), "EllesmereUI painted the owner")
    assertEqual(m.LibStub("LibKa0s-Skin-1.0"):DrawsKey(OWNER), "eui")
    local f = NS.Panel.frame
    assertTrue(f ~= nil and f:IsShown())
    assertEqual(#m.eui.callsFor("Shell", f), 1, "the panel's window went to EllesmereUI's Shell")
    assertEqual(#m.eui.callsFor("Checkbox", f.activeCheck), 1, "and its check buttons")
end)

local function countStatusReads(Skin)
    local reads = { n = 0 }
    local real = Skin.GetEUIStatus
    Skin.GetEUIStatus = function(...) reads.n = reads.n + 1; return real(...) end
    return reads
end

test("eui: an owner that was never on the eui source answers unpainted without building the status", function()
    -- red under: SkinEUIPainted reading GetEUIStatus unconditionally, about 1.2 KB per Panel.Refresh.
    local NS, _, m = T.enableAddon{}
    local reads = countStatusReads(m.LibStub("LibKa0s-Skin-1.0"))
    assertFalse(NS.SkinEUIPainted())
    assertEqual(reads.n, 0)
end)

test("eui: leaving the eui source after a paint still reads as painted, until the reload", function()
    -- The paint is one-way, so the panel stays on EllesmereUI's band. red under: a shortcut on the
    -- source alone, which forgets the pending reload.
    local NS, m = painted()
    local Skin = m.LibStub("LibKa0s-Skin-1.0")
    Skin:SetChoice(OWNER, "ka0s", "ember")
    assertTrue(Skin:PendingReload(OWNER))
    assertTrue(NS.SkinEUIPainted())
end)

test("eui: an owner on the eui source reads the status, so a closed gate still asks for the reload", function()
    -- GetEUIStatus is what notices the gate. red under: a shortcut that also skips an `eui` owner.
    local NS, m = painted()
    local Skin = m.LibStub("LibKa0s-Skin-1.0")
    local reads = countStatusReads(Skin)
    assertTrue(NS.SkinEUIPainted())
    assertEqual(reads.n, 1)
end)

test("eui: before EllesmereUI paints, the eui source wears Ka0s Default through the library", function()
    -- The library's live fallback while the gate is closed: the master switch off here. red under:
    -- the retired metal instance (no primitive under Ka0s Default), or a call handed to EllesmereUI.
    local NS, m = painted({ masterOff = true })
    local Skin = m.LibStub("LibKa0s-Skin-1.0")
    assertFalse(NS.SkinEUIPainted())
    assertEqual(Skin:DrawsKey(OWNER), Skin.DEFAULT)
    local f = NS.Panel.frame
    assertEqual(#m.eui.callsFor("Shell", f), 0, "nothing went to EllesmereUI")
    local rec = Skin.painted[f]
    assertTrue(rec ~= nil and rec.owner == OWNER and rec.calls.Shell ~= nil, "the panel wears the library's Shell")
end)

test("eui: no addon file reaches the library-internal __DrawsKey", function()
    -- LibKa0s v1.81.0 made it public as Skin:DrawsKey (R-9); __DrawsKey is an alias for one release.
    for _, rel in ipairs({ "core/SkinSetup.lua", "modules/Panel.lua", "modules/PanelRows.lua", "modules/Diagnostics.lua",
        "tests/test_skin_eui.lua" }) do
        local fh = assert(io.open(T.root .. "/" .. rel, "rb"))
        local src = fh:read("*a")
        fh:close()
        assertTrue(src:find(":" .. "__DrawsKey", 1, true) == nil and src:find("." .. "__DrawsKey", 1, true) == nil,
            rel .. " calls the library-internal __DrawsKey")
    end
end)

test("eui: the collapsed panel folds to EllesmereUI's 25px shell bar", function()
    -- DECISIONS D4: EllesmereUI's Shell draws a 25px top bar whatever title.height says.
    local NS = painted()
    NS.addon.db.profile.panelCollapsed = true
    NS.Panel.Refresh()
    assertEqual(NS.Panel.frame:GetHeight(), 25)
end)

-- PG-02 of the skin fonts and feedback run (image-33/34): S.PageButton is one of EllesmereUI's native
-- names, and its facade takes "<" or ">" only, drawing anything else as text, so the panel's
-- "up" / "down" showed as the words. Re-pinned at LibKa0s#86 (AD-86-PGFE): the marks are
-- W.HeaderButtons', each a bare button whose art the library paints through the owner's Mark, so
-- nothing of them reaches EllesmereUI's facade as a Button or a PageButton (EllesmereUI's Button
-- faded the button's own texture regions, which is why the chevron once sat on a child frame), on
-- EllesmereUI's 25px shell bar.
test("eui: the title-bar marks are the strip's art, never EllesmereUI's box or a worded PageButton", function()
    -- red under: S.PageButton(btn, "up") or S.Button(btn) reaching EllesmereUI's facade.
    local NS, m = painted()
    local f = NS.Panel.frame
    assertEqual(#m.eui.callsFor("PageButton"), 0, "no paging arrow went to EllesmereUI")
    for _, e in ipairs({ { f.collapseMark, "chevron-up" }, { f.settingsMark, "settings" } }) do
        local b, icon = e[1], e[2]
        assertEqual(#m.eui.callsFor("Button", b), 0, icon .. ": no EllesmereUI button box")
        assertEqual(b.icon.__texture, NS.Icon(icon), icon .. ": the shipped icon")
    end
    -- On the band frame (R5-PG1), which the library lays flush at the top and 25px high under the
    -- EllesmereUI source: settings RIGHT 6px in, the collapse toggle 30px in, at y 0, its middle.
    local band = NS.Skin.Band(f)
    local _, _, _, bx, by = band:GetPoint(1)
    assertEqual(bx, 0); assertEqual(by, 0); assertEqual(band:GetHeight(), 25)
    for _, e in ipairs({ { f.settingsMark, -6 }, { f.collapseMark, -30 } }) do
        local p, rel, rp, x, y = e[1]:GetPoint(1)
        assertEqual(p, "RIGHT"); assertTrue(rel == band, "on the band"); assertEqual(rp, "RIGHT")
        assertEqual(x, e[2]); assertEqual(y, 0)
    end
    local tp, trel, _, _, ty = f.TitleContainer.TitleText:GetPoint(1)
    assertEqual(tp, "CENTER"); assertTrue(trel == band, "the title on the band too"); assertEqual(ty, 0)
end)

-- ── PGFE-28: the accent ring and square beside PGF's EllesmereUI skin ────────────────────────────
--
-- Owner ruling (2026-12-13): while the source is eui AND PremadeGroupsFilter_EllesmereUI is loaded, the
-- panel's checkboxes also wear that addon's 1px accent ring (shown while checked) and a solid 10px
-- accent square in place of the glyph (modules/PanelAccent.lua).

--- The mock's check buttons answer a recording checked texture and a real checked state (the kit's
--- stub answers the frame itself to both).
local function recordingChecks(mm)
    local create = mm.CreateFrame
    mm.CreateFrame = function(kind, ...)
        local f = create(kind, ...)
        if kind == "CheckButton" then
            local mark = { points = {} }
            function mark.SetColorTexture(self, r, g, b, a) self.color = { r, g, b, a } end
            function mark.SetVertexColor(self, r, g, b, a) self.vertex = { r, g, b, a } end
            function mark.ClearAllPoints(self) self.points = {} end
            function mark.SetPoint(self, p) self.points[#self.points + 1] = p end
            function mark.SetSize(self, w, h) self.w, self.h = w, h end
            rawset(f, "GetCheckedTexture", function() return mark end)
            rawset(f, "SetChecked", function(self, v) self.__checked = v and true or false end)
            rawset(f, "GetChecked", function(self) return self.__checked == true end)
        end
        return f
    end
end

--- `painted` with recording check buttons; `spec` goes to installEUI.
local function accented(spec)
    local NS, _, m = T.enableAddon({ mock = function(mm) mm.installEUI(spec); recordingChecks(mm) end })
    NS.SchemaRuntime.Set("skin.source", "eui")
    m.eui.dispatch(OWNER)
    m.pgf.dialog.shown = true
    NS.Panel.UpdateVisibility()
    return NS, m
end

local function allChecks(f)
    local out = { f.activeCheck }
    for _, cb in pairs(f.checks) do out[#out + 1] = cb end
    return out
end

local function sameColor(got, want, label)
    assertTrue(type(got) == "table", label .. ": no color written")
    for i = 1, 3 do assertEqual(got[i], want[i], label) end
end

test("eui accent: beside PGF's EllesmereUI skin every box gets the ring and the accent square", function()
    -- red under: no modules/PanelAccent.lua, or a Sync that never runs from Panel.Refresh.
    local NS, m = accented()
    assertTrue(NS.PanelAccent.Active())
    local f = NS.Panel.frame
    local n = 0
    for _, cb in ipairs(allChecks(f)) do
        n = n + 1
        local mark = cb:GetCheckedTexture()
        assertTrue(cb.markRing ~= nil, "a ring on every box")
        sameColor(mark.color, m.eui.accent, "the square is the accent")
        sameColor(mark.vertex, { 1, 1, 1 }, "EllesmereUI's accent tint is taken off")
        assertEqual(mark.points[1], "CENTER")
        assertEqual(mark.w, 10); assertEqual(mark.h, 10)
        assertEqual(cb.markRing:IsShown(), cb:GetChecked(), "the ring shows only while checked")
    end
    assertTrue(n > 1, "the Enable box and the filter rows")
end)

test("eui accent: the ring follows the box's state on every refresh", function()
    local NS = accented()
    local f = NS.Panel.frame
    NS.Filters.SetActive(true)
    NS.Panel.Refresh()
    assertTrue(f.activeCheck:GetChecked() and f.activeCheck.markRing:IsShown(), "checked: ring shown")
    NS.Filters.SetActive(false)
    NS.Panel.Refresh()
    assertFalse(f.activeCheck.markRing:IsShown(), "unchecked: ring hidden")
end)

test("eui accent: a live EllesmereUI accent change recolors the square and the ring", function()
    -- red under: a color written once at build and never again (EllesmereUI's OnLooksChanged).
    local NS, m = accented()
    m.eui.accent = { 0.9, 0.2, 0.1 }
    for _, fn in ipairs(m.eui.looks) do fn() end
    sameColor(NS.Panel.frame.activeCheck:GetCheckedTexture().color, { 0.9, 0.2, 0.1 }, "the new accent")
end)

test("eui accent: without PGF's EllesmereUI skin loaded the boxes stay EllesmereUI's own", function()
    for _, state in ipairs({ false, "missing" }) do
        local NS = accented({ pgfSkin = state })
        assertTrue(NS.SkinEUIPainted(), "EllesmereUI painted the owner")
        assertFalse(NS.PanelAccent.Active())
        assertTrue(NS.Panel.frame.activeCheck.markRing == nil, tostring(state) .. ": no ring")
        assertTrue(NS.Panel.frame.activeCheck:GetCheckedTexture().color == nil, "no square")
    end
end)

test("eui accent: before EllesmereUI paints, or on another source, there is no ring", function()
    -- red under: a gate on PGF's skin alone.
    local NS = accented({ masterOff = true })
    assertFalse(NS.SkinEUIPainted())
    assertTrue(NS.Panel.frame.activeCheck.markRing == nil, "the eui source, not painted")
    local NS2, _, m2 = T.enableAddon({ mock = function(mm) mm.installEUI(); recordingChecks(mm) end })
    m2.pgf.dialog.shown = true
    NS2.Panel.UpdateVisibility()
    assertFalse(NS2.PanelAccent.Active())
    assertTrue(NS2.Panel.frame.activeCheck.markRing == nil, "the Ka0s source")
end)

test("eui accent: the square snaps to whole pixels with the box's parity", function()
    local NS = T.newAddon()
    local size = NS.PanelAccent.CenteredSize
    assertEqual(size(1, 16, 10), 10, "one pixel per unit: 10")
    assertEqual(size(0.5, 16, 10), 10, "two pixels per unit: 20 px, even like the box's 32")
    -- 0.75 units a pixel: the box is 21 px (odd), the mark 13 px (odd): kept
    assertEqual(size(0.75, 16, 10), 13 * 0.75)
    -- 0.7 units a pixel: the box is 23 px (odd), the mark 14 px (even): one pixel less
    assertEqual(size(0.7, 16, 10), 13 * 0.7)
    assertEqual(size(nil, 16, 10), 10, "no pixel size: the design size")
end)

-- TS-6 of docs/test-sim/2026-12-14/: the panel alone (`/pgfe test`, PGF's dialog closed) runs
-- Panel.Refresh too, so it wears the ring and square wherever the gate holds, and the skin picker's
-- eye previews the panel with them. Alone it takes the dialog's effective scale, a pixel size no
-- docked case uses. Additive: it pins what the live test mode already draws.
test("eui accent: on the panel alone in test mode the ring and square show on checked boxes, snapped at the alone scale, and docking again keeps them", function()
    -- red under: a Sync reached only from the docked path, or a layout cached across a scale change
    -- (cb.accentPx never refreshed).
    local NS, m = accented()
    local f = NS.Panel.frame
    -- One physical pixel in UI units, by the panel's state: alone at a scale the docked panel never
    -- has (the dialog's effective scale), docked at 1.
    local realPixel = NS.PixelSize
    NS.PixelSize = function(_, n) return n * (f.alone and 0.7 or 1) end
    local ok, err = pcall(function()
        NS.Filters.SetActive(true)
        m.pgf.dialog.shown = false
        NS.Panel.UpdateVisibility()
        NS.addon:OnSlashCommand("test")
        assertTrue(f:IsShown() and f.alone == true, "the panel shows alone")
        local want = NS.PanelAccent.CenteredSize(0.7, 16, 10)
        assertTrue(want ~= 10, "the alone size differs from the docked one, so the case can tell them apart")
        local checked = 0
        for _, cb in ipairs(allChecks(f)) do
            local mark = cb:GetCheckedTexture()
            assertTrue(cb.markRing ~= nil, "a ring on every box alone")
            sameColor(mark.color, m.eui.accent, "the square is the accent alone")
            assertEqual(mark.w, want, "snapped at the alone pixel size")
            assertEqual(cb.markRing:IsShown(), cb:GetChecked(), "the ring shows only while checked")
            if cb:GetChecked() then checked = checked + 1 end
        end
        assertTrue(checked > 0, "a checked box to read")
        -- Docked again: the ring stays and the square snaps back to the docked size.
        m.pgf.dialog.shown = true
        NS.Panel.UpdateVisibility()
        assertFalse(f.alone == true, "docked")
        assertTrue(f.activeCheck.markRing:IsShown(), "the ring kept on re-dock")
        assertEqual(f.activeCheck:GetCheckedTexture().w, 10, "re-laid at the docked pixel size")
    end)
    NS.PixelSize = realPixel
    if not ok then error(err, 0) end
end)

-- ── diagnostics ──────────────────────────────────────────────────────────────────────────────────

local function skinSection(NS)
    local lines = {}
    local out = {}
    function out.add(_, _, fmt, ...)
        local args = { ... }
        for i = 1, select("#", ...) do args[i] = tostring(args[i]) end
        lines[#lines + 1] = (fmt:gsub("%%s", function() return table.remove(args, 1) end))
    end
    function out.joined(self, tag, lead, parts)
        local strs = {}
        for i = 1, #(parts or {}) do strs[i] = tostring(parts[i]) end
        return self:add(tag, "%s %s", lead, #strs > 0 and table.concat(strs, ", ") or "-")
    end
    for _, sec in ipairs(NS.Diagnostics.Sections()) do
        if sec[1] == "skin" then sec[2](out) end
    end
    return table.concat(lines, "\n")
end

test("eui diagnostics: the skin section names the key the library draws by, in every state", function()
    -- red under: the retired drawsDefault line, or a host-built answer that drifts from the library's.
    local NS, m = painted({ masterOff = true })
    local Skin = m.LibStub("LibKa0s-Skin-1.0")
    local function says(key, label)
        assertTrue(skinSection(NS):find("skin drawsKey=" .. key .. " ", 1, true) ~= nil, label)
    end
    says("ka0s", "eui source, EllesmereUI not painted")
    Skin:SetChoice(OWNER, "ka0s", "obsidian")
    says("obsidian", "a registered skin")
    Skin:SetChoice(OWNER, "ka0s", "no-such-skin")
    says("ka0s", "a key the library does not know")
    local NS2 = painted()
    assertTrue(skinSection(NS2):find("skin drawsKey=eui ", 1, true) ~= nil, "eui source, EllesmereUI painted")
end)

test("eui diagnostics: the skin section reports the choice and the library's EllesmereUI gate", function()
    local NS = painted()
    local text = skinSection(NS)
    -- red under: no skin section, or the retired bridge's lines
    assertTrue(text:find("skin applied=eui:ka0s stored=eui:ka0s", 1, true) ~= nil, text)
    assertTrue(text:find("EllesmereUI conditions eui=true, master=true, own=true, facade=true", 1, true) ~= nil, text)
    assertTrue(text:find("EllesmereUI ok=true painted=true refused=none", 1, true) ~= nil, text)
end)

-- R3-FRIZ: LibKa0s v1.85.0 deleted Ka0s Friz Quadrata TT (R3-L7); v3 moves a stored pick of it to Ka0s
-- Ubuntu in every profile. red under: no v3 step, one that walks the active profile only, or one that
-- rewrites Blizzard's own "Friz Quadrata TT".
test("friz migration: a stored Ka0s Friz Quadrata TT moves to Ka0s Ubuntu in every profile, Blizzard's Friz kept", function()
    local NS, _, profiles = migrated({
        Default = { skin = { font = "Ka0s Friz Quadrata TT" } }, Alt = { skin = { font = "Ka0s Friz Quadrata TT" } },
        Plain = { skin = { font = "Friz Quadrata TT" } },
    }, false)
    assertEqual(NS.addon.db.global.schemaVersion, 3)
    assertEqual(profiles.Default.skin.font, "Ka0s Ubuntu", "the active profile's override")
    assertEqual(profiles.Alt.skin.font, "Ka0s Ubuntu", "another profile's override")
    assertEqual(profiles.Plain.skin.font, "Friz Quadrata TT", "Blizzard's own Friz stays")
    assertEqual(NS.RetireFonts(profiles.Alt), 0, "a second pass moves nothing")
end)
