-- tests/test_presets.lua — NS.Presets (docs/superpowers/plans/2026-10-09-m-plus-v0.1.md, Task 5).

local T = _G.PGFE_TEST
local test, assertEqual, assertTrue, assertFalse = T.test, T.assertEqual, T.assertTrue, T.assertFalse

test("presets: save/load round-trip is a deep copy into the same table", function()
    local NS = T.bootAddon()
    local f = NS.Filters.Get()
    f.keyLevel = 14; f.regions.oce = true
    assertTrue(NS.Presets.Save("push 14"))
    f.keyLevel = 8; f.regions.oce = nil
    assertTrue(NS.Presets.Load("push 14"))
    assertEqual(NS.Filters.Get(), f)            -- identity preserved
    assertEqual(f.keyLevel, 14); assertTrue(f.regions.oce)
    f.regions.chi = true
    assertEqual(NS.addon.db.global.presets["push 14"].regions.chi, nil) -- not aliased
end)

test("presets: list sorted, delete, bad names, missing", function()
    local NS = T.bootAddon()
    NS.Presets.Save("b"); NS.Presets.Save("a")
    assertEqual(table.concat(NS.Presets.List(), ","), "a,b")
    NS.Presets.Delete("a")
    assertEqual(table.concat(NS.Presets.List(), ","), "b")
    local ok, err = NS.Presets.Save("   "); assertFalse(ok); assertEqual(err, "badName")
    ok, err = NS.Presets.Save(nil); assertFalse(ok); assertEqual(err, "badName")
    ok, err = NS.Presets.Load("zzz"); assertFalse(ok); assertEqual(err, "missing")
end)

test("presets: names are trimmed and saving overwrites", function()
    local NS = T.bootAddon()
    local f = NS.Filters.Get()
    f.keyLevel = 12; NS.Presets.Save("  mine  ")
    f.keyLevel = 18; NS.Presets.Save("mine")
    assertEqual(table.concat(NS.Presets.List(), ","), "mine")
    f.keyLevel = 5
    assertTrue(NS.Presets.Load(" mine "))
    assertEqual(f.keyLevel, 18)
end)

-- Review F-007: a preset saved before a filter key existed must not drop that key on Load.
test("presets: a preset missing keys loads over the current defaults", function()
    local NS = T.bootAddon()
    local f = NS.Filters.Get()
    NS.addon.db.global.presets.old = { keyLevel = 12, noSameSpec = true }
    assertTrue(NS.Presets.Load("old"))
    assertTrue(NS.Filters.Get() == f, "same live table")
    assertEqual(f.keyLevel, 12); assertTrue(f.noSameSpec)
    -- red under: wipe the live table and copy only the preset's keys in Presets.Load
    assertEqual(type(f.regions), "table"); assertEqual(next(f.regions), nil)
    assertEqual(f.maxAgeEnabled, false)
    assertTrue(NS.addon.db.global.presets.old.regions == nil, "the stored preset is not modified")
end)

test("presets: Smart travels with a preset; an older preset loads the default (on)", function()
    local NS = T.bootAddon()
    local f = NS.Filters.Get()
    f.smartKeyLevel = false
    NS.Presets.Save("manual")
    f.smartKeyLevel = true
    NS.Presets.Load("manual"); assertEqual(f.smartKeyLevel, false)
    NS.addon.db.global.presets.old = { keyLevel = 12 }
    assertEqual(NS.C.CHAR_DEFAULTS.filters.smartKeyLevel, true)
    NS.Presets.Load("old"); assertEqual(f.smartKeyLevel, true)
end)

-- ── debug lines (C-19 / review PGE-04) ──────────────────────────────────────────────────────────

-- How many console lines carry `needle` (plain find).
local function logged(NS, needle)
    local n = 0
    for _, line in ipairs(NS.DebugLog.buffer) do
        if line:find(needle, 1, true) then n = n + 1 end
    end
    return n
end

-- red under: drop the NS.Debug lines in Presets.Save / Load / Delete
test("presets: save, load, delete and refusals each write one [Preset] line", function()
    local NS = T.bootAddon()
    NS.State.debug = true
    NS.DebugLog:Clear()
    NS.Presets.Save("  push  ")
    assertEqual(logged(NS, "[Preset] saved 'push'"), 1)
    NS.Presets.Load("push")
    assertEqual(logged(NS, "[Preset] loaded 'push'"), 1)
    NS.Presets.Delete("push")
    assertEqual(logged(NS, "[Preset] deleted 'push'"), 1)
    NS.Presets.Delete("push")
    assertEqual(logged(NS, "[Preset] delete 'push': absent"), 1)
    NS.Presets.Save("   ")
    assertEqual(logged(NS, "[Preset] save refused: badName"), 1)
    NS.Presets.Load("zzz")
    assertEqual(logged(NS, "[Preset] load 'zzz' refused: missing"), 1)
end)

-- ── the selected preset persists per character ───────────────────────────────────────────────────

-- Boot a second instance over the first one's SavedVariables (the loader clears the global before
-- loading, so it is put back after the first file).
local function reboot(saved)
    return T.bootAddon({ afterFile = function()
        _G.PremadeGroupsFilterExtensionDB = saved
    end })
end

-- red under: keep the selection in a Panel/Presets local instead of char.selectedPreset
test("presets: the selected preset survives a reload", function()
    local NS = T.bootAddon()
    NS.Presets.Save("a"); NS.Presets.Save("b")
    assertTrue(NS.Presets.Load("a"))
    assertEqual(NS.Presets.GetSelected(), "a")
    local NS2 = reboot(_G.PremadeGroupsFilterExtensionDB)
    assertEqual(NS2.Presets.GetSelected(), "a")
end)

test("presets: Save and Load select; Delete of the selected one clears it", function()
    local NS = T.bootAddon()
    assertEqual(NS.Presets.GetSelected(), nil)
    NS.Presets.Save("  x  "); assertEqual(NS.Presets.GetSelected(), "x")
    NS.Presets.Save("y"); assertEqual(NS.Presets.GetSelected(), "y")
    NS.Presets.Load(" x "); assertEqual(NS.Presets.GetSelected(), "x")
    NS.Presets.Load("zzz"); assertEqual(NS.Presets.GetSelected(), "x", "a refused load keeps it")
    NS.Presets.Delete("y"); assertEqual(NS.Presets.GetSelected(), "x", "another delete keeps it")
    NS.Presets.Delete("x"); assertEqual(NS.Presets.GetSelected(), nil)
end)

-- red under: GetSelected clearing char.selectedPreset itself (a getter writing SavedVariables, PGE-49)
test("presets: a selection whose preset is gone from the shared registry reads as none, and the read writes nothing", function()
    local NS = T.bootAddon()
    NS.Presets.Save("shared")
    NS.addon.db.global.presets.shared = nil   -- deleted on another character
    assertEqual(NS.Presets.GetSelected(), nil)
    assertEqual(NS.addon.db.char.selectedPreset, "shared", "the getter leaves the stored name alone")
end)

-- red under: drop the Presets.PruneSelection call from PGFE:OnInitialize
test("presets: login drops a selection whose preset another character deleted", function()
    local NS = T.bootAddon()
    NS.Presets.Save("gone"); NS.Presets.Save("kept")
    assertTrue(NS.Presets.Load("gone"))
    NS.addon.db.global.presets.gone = nil     -- deleted on another character
    local NS2 = reboot(_G.PremadeGroupsFilterExtensionDB)
    assertEqual(NS2.addon.db.char.selectedPreset, nil)
    assertEqual(NS2.Presets.GetSelected(), nil)
    assertTrue(NS2.Presets.Load("kept"))
    local NS3 = reboot(_G.PremadeGroupsFilterExtensionDB)
    assertEqual(NS3.addon.db.char.selectedPreset, "kept", "a live selection survives the prune")
end)

-- ── Premade Groups Filter's own part (PGFE-27) ───────────────────────────────────────────────────

-- PGF's Dungeons panel state with a rating, a member range, a box, two ticks and the user's text
-- wrapped in an applied [pgfe] block.
local function setPGF(NS, m)
    local st = m.pgf.panel.state
    st.mprating = { act = true, min = "2400", max = "" }
    st.members = { act = true, min = "2", max = "4" }
    st.difficulty = { act = true, val = 4 }
    st.partyfit = true
    st.dungeon5, st.dungeon6 = true, true          -- cmIDs 588, 399 in the fake's row order
    st.expression = NS.Expression.Merge("voice", { "age <= 15" })
    return st
end

local function pgfLine(m, needle)
    local n = 0
    for _, line in ipairs(m.prints) do
        if line:find(needle, 1, true) then n = n + 1 end
    end
    return n
end

-- red under: Save storing copy(Filters.Get()) alone, or Load not writing preset.pgf back
test("presets: a preset saves and restores PGF's own Dungeons settings through the bridge", function()
    local NS, _, m = T.bootAddon()
    local st = setPGF(NS, m)
    local ok, note = NS.Presets.Save("push")
    assertTrue(ok); assertEqual(note, nil)
    local part = NS.addon.db.global.presets.push.pgf
    assertEqual(part.version, 1)
    assertEqual(part.fields.mprating.min, "2400"); assertEqual(part.fields.members.max, "4")
    assertTrue(part.fields.partyfit); assertEqual(part.fields.blfit, nil)
    assertEqual(part.fields.dungeon5, nil, "no positional keys in the fields")
    -- change everything in PGF, then load
    st.mprating = { act = false }; st.members = {}; st.difficulty = {}; st.partyfit = false
    st.needsbl = true; st.dungeon5, st.dungeon6, st.dungeon1 = false, false, true
    st.expression = "tanks >= 1"
    local init, trigger = m.pgf.calls.init, m.pgf.calls.trigger
    ok, note = NS.Presets.Load("push")
    assertTrue(ok); assertEqual(note, nil)
    assertTrue(st.mprating.act); assertEqual(st.mprating.min, "2400")
    assertEqual(st.members.min, "2"); assertEqual(st.difficulty.val, 4)
    assertTrue(st.partyfit); assertEqual(st.needsbl, false, "a box the preset did not tick is cleared")
    assertTrue(st.dungeon5 and st.dungeon6); assertFalse(st.dungeon1)
    assertEqual(st.expression, "voice")
    assertEqual(m.pgf.calls.init, init + 1, "Commit re-Inits the active panel")
    assertEqual(m.pgf.calls.trigger, trigger + 1)
    -- the stored part is not aliased by the live state
    st.mprating.min = "9999"
    assertEqual(NS.addon.db.global.presets.push.pgf.fields.mprating.min, "2400")
end)

-- red under: storing the live expression whole (the block would be saved and doubled on the next Apply)
test("presets: only the user's part of the advanced filter is stored, so a load never doubles the block", function()
    local NS, _, m = T.bootAddon()
    setPGF(NS, m)
    NS.Presets.Save("push")
    assertEqual(NS.addon.db.global.presets.push.pgf.expression, "voice")
    NS.Presets.Load("push")
    local text = m.pgf.panel.state.expression
    assertEqual(select(2, text:gsub("%[pgfe%] begin", "")), 0)
    local merged = NS.Expression.Merge(text, { "age <= 15" })
    assertEqual(select(2, merged:gsub("%[pgfe%] begin", "")), 1, "the next Apply writes one block")
end)

test("presets: a damaged [pgfe] block leaves the advanced filter out of the preset, with one note", function()
    local NS, _, m = T.bootAddon()
    local st = setPGF(NS, m)
    st.expression = NS.Expression.MARK_BEGIN .. "\nvoice"      -- a begin marker with no end
    local ok, note = NS.Presets.Save("broken")
    assertTrue(ok); assertEqual(note, "MSG_PRESET_PGF_DAMAGED")
    local part = NS.addon.db.global.presets.broken.pgf
    assertEqual(part.expression, nil); assertEqual(part.fields.mprating.min, "2400")
    st.expression = "mine"
    NS.Presets.Load("broken")
    assertEqual(st.expression, "mine", "a part with no expression leaves PGF's text alone")
end)

-- red under: storing the rows by position (dungeonN) instead of challenge-mode id
test("presets: dungeon ticks are stored by challenge-mode id and follow a row move; a stale id ticks nothing", function()
    local NS, _, m = T.bootAddon()
    local st = setPGF(NS, m)
    NS.Presets.Save("push")
    local d = NS.addon.db.global.presets.push.pgf.dungeons
    assertTrue(d[588] and d[399]); assertEqual(d[586], nil)
    -- a new season reorders the rows: 588 now on row 2, 399 gone
    local rows = m.pgf.panel.Dungeons
    rows.Dungeon2.cmId, rows.Dungeon5.cmId, rows.Dungeon6.cmId = 588, 587, 700
    NS.Presets.Load("push")
    assertTrue(st.dungeon2); assertFalse(st.dungeon5); assertFalse(st.dungeon6)
end)

-- red under: capturePGF reading Bridge.GetDungeons while an Apply holds the player's own picks
test("presets: while an Apply holds the player's picks those are saved, and a load drops the snapshot", function()
    local NS, _, m = T.bootAddon()
    setPGF(NS, m)
    NS.addon.db.char.dungeonSnapshot = { [586] = true }        -- the picks Apply replaced
    NS.Presets.Save("push")
    local d = NS.addon.db.global.presets.push.pgf.dungeons
    assertTrue(d[586]); assertEqual(d[588], nil)
    NS.Presets.Load("push")
    assertTrue(m.pgf.panel.state.dungeon1)
    assertEqual(NS.addon.db.char.dungeonSnapshot, nil)
end)

test("presets: an older preset with no PGF part leaves PGF untouched and says so once", function()
    local NS, _, m = T.enableAddon{}
    local st = setPGF(NS, m)
    local before = st.expression
    NS.addon.db.global.presets.old = { keyLevel = 12 }
    local ok, note, arg = NS.Presets.Load("old")
    assertTrue(ok); assertEqual(note, "MSG_PRESET_PGF_NONE"); assertEqual(arg, "old")
    assertEqual(st.expression, before); assertEqual(st.mprating.min, "2400"); assertTrue(st.dungeon5)
    assertEqual(NS.Filters.Get().keyLevel, 12)
    assertEqual(NS.Filters.Get().pgf, nil)
    m.prints = {}
    NS.Panel.SelectPreset("old")
    assertEqual(pgfLine(m, "was saved without Premade Groups Filter"), 1)
    assertEqual(#m.prints, 1)
end)

-- red under: Load copying preset.pgf into char.filters
test("presets: the PGF part never lands in the extension's filter options", function()
    local NS, _, m = T.bootAddon()
    setPGF(NS, m)
    NS.Presets.Save("push")
    NS.Presets.Load("push")
    assertEqual(NS.Filters.Get().pgf, nil)
end)

-- red under: Save or Load raising, or writing PGF, when Bridge.Check() fails
test("presets: PGF missing or changed saves and loads the extension's part with one note", function()
    local NS, _, m = T.bootAddon()
    local st = setPGF(NS, m)
    NS.Presets.Save("full")
    local trigger = m.pgf.panel.TriggerFilterExpressionChange
    m.pgf.panel.TriggerFilterExpressionChange = nil
    NS.Filters.Get().keyLevel = 17
    local ok, note, arg = NS.Presets.Save("bare")
    assertTrue(ok); assertEqual(note, "MSG_PRESET_PGF_MISSING"); assertEqual(arg, "DungeonPanel.TriggerFilterExpressionChange")
    assertEqual(NS.addon.db.global.presets.bare.pgf, nil)
    assertEqual(NS.addon.db.global.presets.bare.keyLevel, 17)
    st.mprating.min = "1000"
    ok, note = NS.Presets.Load("full")
    assertTrue(ok); assertEqual(note, "MSG_PRESET_PGF_MISSING")
    assertEqual(st.mprating.min, "1000", "PGF left alone")
    m.pgf.panel.TriggerFilterExpressionChange = trigger
end)

test("presets: off the Dungeons category the PGF part is skipped with one note", function()
    local NS, _, m = T.bootAddon()
    local st = setPGF(NS, m)
    NS.Presets.Save("full")
    m.pgf.dialog.activeId = "c3f0"
    local ok, note = NS.Presets.Save("other")
    assertTrue(ok); assertEqual(note, "MSG_PRESET_PGF_NOT_DUNGEONS")
    assertEqual(NS.addon.db.global.presets.other.pgf, nil)
    st.mprating.min = "1000"
    ok, note = NS.Presets.Load("full")
    assertTrue(ok); assertEqual(note, "MSG_PRESET_PGF_NOT_DUNGEONS"); assertEqual(st.mprating.min, "1000")
end)

-- Owner ruling 2026-12-13: write while on Dungeons even when minimized.
test("presets: minimized on Dungeons, a load writes PGF's state for its next Init and does not Init now", function()
    local NS, _, m = T.bootAddon()
    local st = setPGF(NS, m)
    NS.Presets.Save("push")
    st.mprating.min = "1000"; st.expression = "x"
    m.pgf.dialog.activePanel = { name = "mini" }
    local init = m.pgf.calls.init
    local ok, note = NS.Presets.Load("push")
    assertTrue(ok); assertEqual(note, nil)
    assertEqual(st.mprating.min, "2400"); assertEqual(st.expression, "voice")
    assertEqual(m.pgf.calls.init, init, "Commit waits for SwitchToPanel")
end)

test("presets: in combat a load skips the PGF part with one note; a save still reads it", function()
    local NS, _, m = T.bootAddon()
    local st = setPGF(NS, m)
    m.inCombat = true
    local ok, note = NS.Presets.Save("push")
    assertTrue(ok); assertEqual(note, nil)
    st.mprating.min = "1000"
    ok, note = NS.Presets.Load("push")
    assertTrue(ok); assertEqual(note, "MSG_PRESET_PGF_COMBAT"); assertEqual(st.mprating.min, "1000")
    m.inCombat = false
end)

test("presets: a PGF part survives a reload", function()
    local NS, _, m = T.bootAddon()
    setPGF(NS, m)
    NS.Presets.Save("push")
    local NS2 = reboot(_G.PremadeGroupsFilterExtensionDB)
    assertEqual(NS2.addon.db.global.presets.push.pgf.fields.mprating.min, "2400")
end)

-- TS-5 of docs/test-sim/2026-12-14/: on the panel alone (`/pgfe test`, PGF's dialog closed) Save as
-- and the Presets menu run Presets.Save and Load as docked, and the PGF part follows the category
-- the CLOSED dialog was last on (Bridge.IsDungeonCategory reads activeId, not IsShown). Additive: it
-- pins what the live test mode already draws.
test("presets: on the panel alone in test mode, a preset saves and loads PGF's Dungeons part when the closed dialog was last on Dungeons, and says so once when it never was", function()
    -- red under: IsDungeonCategory reading IsShown (the part skipped whenever the dialog is closed),
    -- or a load that errors on the hidden panel.
    local NS, _, m = T.enableAddon()
    NS.addon.Settings.Helpers.HideSkinPicker()
    local d, presets = m.pgf.dialog, NS.addon.db.global.presets
    local onId, onPanel = d.activeId, d.activePanel
    local function saveAs(name)
        m.StaticPopupDialogs.PGFE_PRESET_SAVE_AS.OnAccept({ EditBox = { GetText = function() return name end } })
    end
    local function alone()
        local f = NS.Panel.frame
        return f ~= nil and f:IsShown() and f.alone == true
    end
    local NOT_DUNGEONS = NS.L.MSG_PRESET_PGF_NOT_DUNGEONS
    -- Never opened this session: the dialog has no category yet.
    d.shown, d.activeId, d.activePanel = false, nil, nil
    NS.Panel.UpdateVisibility()
    NS.addon:OnSlashCommand("test")
    assertTrue(alone(), "the panel shows alone")
    NS.Filters.Set("smartKeyLevel", false)
    NS.Filters.Set("keyLevel", 17)
    m.prints = {}
    saveAs("alone")
    assertEqual(pgfLine(m, NOT_DUNGEONS), 1, "one note")
    assertEqual(presets.alone.pgf, nil, "no PGF part")
    assertEqual(presets.alone.keyLevel, 17, "the extension's options are stored")
    -- Opened on Dungeons, a row set, then closed: the panel is alone again.
    d.activeId, d.activePanel = onId, onPanel
    local st = setPGF(NS, m)
    NS.Panel.UpdateVisibility()
    assertTrue(alone(), "still alone with the dialog closed")
    m.prints = {}
    saveAs("alone b")
    assertEqual(pgfLine(m, NOT_DUNGEONS), 0, "no note: the closed dialog is on Dungeons")
    assertEqual(presets["alone b"].pgf.fields.mprating.min, "2400", "the PGF part is stored")
    st.mprating.min = "1000"
    local init = m.pgf.calls.init
    m.prints = {}
    local ok, err = pcall(NS.Panel.SelectPreset, "alone b")
    assertTrue(ok, tostring(err))
    assertEqual(pgfLine(m, NOT_DUNGEONS), 0, "no note on the load")
    assertEqual(st.mprating.min, "2400", "the rating is back in PGF's dungeon state")
    assertEqual(m.pgf.calls.init, init + 1, "Commit Inits the hidden dialog's active panel")
    assertTrue(alone() and NS.Panel.IsTestMode(), "and the panel stays alone in test mode")
end)

-- DC-8 of docs/debug-coverage/2026-12-30/ (debug-logging-§1): both lines are written while the addon
-- loads, when logging is always off, so they wait for it.
test("debug: a preset choice dropped at login, and a missing env hook, appear once logging is turned on", function()
    -- red under: the plain sink for either line, which drops it at login.
    local NS = T.newAddon{ mock = function(m) m.pgf.PGF.PutPremadeRegionInfo = nil end }
    local real = NS.addon.RunMigrations
    NS.addon.RunMigrations = function(self, ...)
        self.db.char.selectedPreset = "Keys"     -- another character deleted it
        return real(self, ...)
    end
    NS.addon:OnInitialize()
    NS.addon:OnEnable()
    assertEqual(NS.addon.db.char.selectedPreset, nil, "the choice is dropped")
    assertEqual(#NS.DebugLog.buffer, 0, "nothing on screen while logging is off")
    NS.DebugLog:SetEnabled(true)
    assertEqual(logged(NS, "[Preset] selection 'Keys' pruned: gone from the registry"), 1)
    assertEqual(logged(NS, "[Env] env hook not installed: PutPremadeRegionInfo"), 1)
    NS.DebugLog:SetEnabled(false)
    NS.DebugLog:SetEnabled(true)
    assertEqual(logged(NS, "pruned: gone from the registry"), 1, "once, not on every turn of the switch")
end)
