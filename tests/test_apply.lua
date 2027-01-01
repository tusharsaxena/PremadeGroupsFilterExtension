-- tests/test_apply.lua — NS.Apply (docs/superpowers/plans/2026-10-09-m-plus-v0.1.md, Task 7).

local T = _G.PGFE_TEST
local test, assertEqual, assertTrue, assertFalse = T.test, T.assertEqual, T.assertTrue, T.assertFalse

local function seasonFromScreenshot(m)
    m.mapTable = { 586, 587, 250, 585, 588, 399, 584, 249 }
    local best = { [586]=14, [587]=14, [250]=14, [585]=14, [588]=13, [399]=13, [584]=13, [249]=13 }
    for id, lvl in pairs(best) do
        m.mapUIInfo[id] = { name = "D" .. id, mapID = id }
        m.seasonBest[id] = { intime = { level = lvl } }
    end
end

local function printed(m, needle)
    for _, line in ipairs(m.prints) do
        if line:find(needle, 1, true) then return true end
    end
    return false
end

test("apply: the module publishes its namespace table", function()
    local NS = T.newAddon()
    assertEqual(type(NS.Apply), "table")
end)

test("apply: N=14 ticks AOF/RLP/BV/KR, writes block, triggers, searches", function()
    local NS, _, m = T.enableAddon{}
    seasonFromScreenshot(m)
    local f = NS.Filters.Get(); f.keyLevel = 14; f.maxAgeEnabled = true; f.maxAge = 15
    local ok = NS.Apply.Run{ search = true }
    assertTrue(ok)
    local s = m.pgf.panel.state
    assertTrue(s.dungeon5 and s.dungeon6 and s.dungeon7 and s.dungeon8)
    assertFalse(s.dungeon1 or s.dungeon2 or s.dungeon3 or s.dungeon4)
    assertEqual(NS.Expression.Normalize(s.expression), "( not pgfe_on or ( age <= 15 and not pgfe_blocked ) )")
    assertEqual(m.pgf.calls.trigger, 1); assertEqual(m.pgf.calls.refresh, 1)
    assertEqual(NS.Apply.LastRange, "14-14")
end)

test("apply: everything timed → refuses, nothing written", function()
    local NS, _, m = T.enableAddon{}
    seasonFromScreenshot(m)
    NS.Filters.Get().smartKeyLevel = false -- a manually set level
    NS.Filters.Get().keyLevel = 2
    local ok, key = NS.Apply.Run{ search = true }
    assertFalse(ok); assertEqual(key, "MSG_ALL_TIMED"); assertEqual(m.pgf.calls.trigger, 0)
end)

test("apply: combat, wrong category, missing PGF seam, loading", function()
    local NS, _, m = T.enableAddon{}
    seasonFromScreenshot(m)
    m.inCombat = true
    assertEqual(select(2, NS.Apply.Run{}), "MSG_COMBAT"); m.inCombat = false
    m.pgf.dialog.activeId = "c3f0"
    assertEqual(select(2, NS.Apply.Run{}), "MSG_NOT_DUNGEONS"); m.pgf.dialog.activeId = "c2f4"
    local refresh = m.pgf.dialog.RefreshButton
    m.pgf.dialog.RefreshButton = nil
    local _, key, missing = NS.Apply.Run{}
    assertEqual(key, "MSG_NO_PGF"); assertEqual(missing, "Dialog.RefreshButton")
    m.pgf.dialog.RefreshButton = refresh
    m.mapTable = nil
    assertEqual(select(2, NS.Apply.Run{}), "MSG_LOADING")
    assertEqual(m.pgf.calls.trigger, 0)
end)

test("apply: invalid options refuse before anything is written", function()
    local NS, _, m = T.enableAddon{}
    seasonFromScreenshot(m)
    local f = NS.Filters.Get()
    f.smartKeyLevel = false -- a manually set level
    f.keyLevel = 99
    assertEqual(select(2, NS.Apply.Run{}), "MSG_BAD_LEVEL"); f.keyLevel = 14
    f.maxAgeEnabled = true; f.maxAge = 0
    assertEqual(select(2, NS.Apply.Run{}), "MSG_BAD_AGE")
    assertEqual(m.pgf.calls.trigger, 0)
end)

test("apply: key targeting off leaves checkboxes alone; no search when not requested", function()
    local NS, _, m = T.enableAddon{}
    seasonFromScreenshot(m)
    m.pgf.panel.state.dungeon1 = true
    local f = NS.Filters.Get(); f.keyTargeting = false; f.noSameSpec = true
    assertTrue((NS.Apply.Run{ search = false }))
    assertTrue(m.pgf.panel.state.dungeon1); assertEqual(m.pgf.calls.refresh, 0)
end)

test("apply: keeps user text; clear restores it", function()
    local NS, _, m = T.enableAddon{}
    seasonFromScreenshot(m)
    m.pgf.panel.state.expression = "voice or myrealm"
    -- keyLevel 14: at the default 10 every screenshot dungeon is timed and Run refuses.
    local f = NS.Filters.Get(); f.keyLevel = 14; f.compositionEnabled = true; f.noSameSpec = true
    NS.Apply.Run{}
    assertEqual(NS.Expression.Normalize(m.pgf.panel.state.expression),
        "( not pgfe_on or ( pgfe_samespec == 0 and not pgfe_blocked ) ) and ( voice or myrealm )")
    NS.Apply.Clear()
    assertEqual(m.pgf.panel.state.expression, "voice or myrealm")
end)

test("apply: a damaged managed block refuses Apply and Clear", function()
    local NS, _, m = T.enableAddon{}
    seasonFromScreenshot(m)
    m.pgf.panel.state.expression = NS.Expression.MARK_BEGIN .. "\n( age <= 5 )"
    local f = NS.Filters.Get(); f.keyLevel = 14; f.noSameSpec = true
    assertEqual(select(2, NS.Apply.Run{}), "MSG_DAMAGED")
    assertEqual(select(2, NS.Apply.Clear()), "MSG_DAMAGED")
end)

test("apply: user text ending in an inline -- comment refuses, writes nothing, prints why", function()
    local NS, _, m = T.enableAddon{}
    seasonFromScreenshot(m)
    local user = "mprating >= 2500 -- my rating"
    m.pgf.panel.state.expression = user
    local f = NS.Filters.Get(); f.keyLevel = 14; f.compositionEnabled = true; f.noSameSpec = true
    m.prints = {}
    -- red under: drop the inline-comment check in Expression.Merge
    NS.addon:OnSlashCommand("apply")
    assertEqual(m.pgf.panel.state.expression, user, "the player's text is not rewritten")
    assertEqual(m.pgf.calls.trigger, 0)
    assertTrue(printed(m, NS.L.MSG_INLINE_COMMENT))
    assertFalse(printed(m, NS.L.MSG_APPLIED:format(4, "14-14")))
end)

test("apply: /pgfe apply searches and prints; /pgfe clear prints", function()
    local NS, _, m = T.enableAddon{}
    seasonFromScreenshot(m)
    NS.Filters.Get().keyLevel = 14
    m.prints = {}
    NS.addon:OnSlashCommand("apply")
    assertEqual(m.pgf.calls.refresh, 1)
    assertTrue(printed(m, NS.L.MSG_APPLIED:format(4, "14-14")))
    m.prints = {}
    NS.addon:OnSlashCommand("clear")
    assertTrue(printed(m, NS.L.MSG_CLEARED))
end)

test("apply: /pgfe apply prints the refusal with its argument", function()
    local NS, _, m = T.enableAddon{}
    seasonFromScreenshot(m)
    NS.Filters.Get().smartKeyLevel = false -- a manually set level
    NS.Filters.Get().keyLevel = 2
    m.prints = {}
    NS.addon:OnSlashCommand("apply")
    assertTrue(printed(m, NS.L.MSG_ALL_TIMED:format(2)))
end)

-- Review F-001: after an Apply, a stand-down must not leave PGF hiding every listing.
test("apply: after Apply then /pgfe disable, PGF's evaluation passes groups again", function()
    local NS, _, m = T.enableAddon{}
    seasonFromScreenshot(m)
    local f = NS.Filters.Get(); f.keyLevel = 14; f.compositionEnabled = true
    f.noSameSpec = true; f.noSameClassRole = true
    assertTrue((NS.Apply.Run{}))
    local function pgfAccepts()
        local env = {}
        m.pgf.PGF.PutPremadeRegionInfo(env, "Bob-Frostmourne")
        local fn = assert(loadstring("return " .. NS.Expression.Normalize(m.pgf.panel.state.expression)))
        setfenv(fn, env)
        return fn() and true or false
    end
    assertTrue(pgfAccepts())
    NS.addon:OnSlashCommand("disable")
    -- red under: drop the `not pgfe_on or` guard in Expression.Merge
    assertTrue(pgfAccepts())
end)

-- Review F-004 / Review Focus 3 / spec-adversary #1: minimized, PGF filters with its mini panel
-- (UI/Dialog.lua:244-247), so writing the dungeon state and searching would apply nothing.
test("apply: PGF minimized → refuses Apply and Clear, nothing written or searched", function()
    local NS, _, m = T.enableAddon{}
    seasonFromScreenshot(m)
    local f = NS.Filters.Get(); f.keyLevel = 14; f.noSameSpec = true
    m.pgf.dialog.activePanel = { name = "mini" }
    -- red under: drop the IsDungeonPanelActive check in Apply's precheck
    assertEqual(select(2, NS.Apply.Run{ search = true }), "MSG_MINIMIZED")
    assertEqual(select(2, NS.Apply.Clear()), "MSG_MINIMIZED")
    assertEqual(m.pgf.calls.refresh, 0); assertEqual(m.pgf.calls.trigger, 0)
    assertEqual(m.pgf.panel.state.dungeon5, nil); assertEqual(m.pgf.panel.state.expression, nil)
    m.prints = {}
    NS.addon:OnSlashCommand("apply")
    assertTrue(printed(m, NS.L.MSG_MINIMIZED)); assertEqual(m.pgf.calls.refresh, 0)
end)

-- Review F-009 / spec-adversary #6: the message reports the PGF rows actually ticked.
test("apply: the message counts the rows ticked, and says so when targeting is off", function()
    local NS, _, m = T.enableAddon{}
    seasonFromScreenshot(m)
    NS.Filters.Get().keyLevel = 14
    m.pgf.panel.Dungeons.Dungeon5.cmId = nil -- a target PGF has no row for
    local ok, key, n = NS.Apply.Run{}
    assertTrue(ok); assertEqual(key, "MSG_APPLIED")
    -- red under: report #targets instead of SetDungeons' return
    assertEqual(n, 3)
    assertEqual(NS.Apply.LastRange, "14-14")
    NS.Filters.Get().keyTargeting = false
    local ok2, key2, extra = NS.Apply.Run{}
    assertTrue(ok2); assertEqual(key2, "MSG_APPLIED_NO_TARGETING"); assertEqual(extra, nil)
    -- red under: skip the LastRange write instead of resetting it
    assertEqual(NS.Apply.LastRange, nil)
end)

-- Review F-009 (C-28): with targeting off no range was targeted, so the message names none.
test("apply: the targeting-off message prints no key range", function()
    local NS, _, m = T.enableAddon{}
    seasonFromScreenshot(m)
    local f = NS.Filters.Get(); f.keyLevel = 14; f.keyTargeting = false
    m.prints = {}
    NS.Apply.Report(NS.Apply.Run{})
    -- red under: keep %s in the locale string
    assertTrue(printed(m, NS.L.MSG_APPLIED_NO_TARGETING))
    assertFalse(printed(m, "14-14"))
end)

-- Owner request: with Smart on, `/pgfe apply` uses the computed level too.
test("apply: with Smart on, Run sets the key level from the season bests first", function()
    local NS, _, m = T.enableAddon{}
    seasonFromScreenshot(m)
    local f = NS.Filters.Get(); f.keyLevel = 5; f.smartKeyLevel = true
    local ok, key, ticked, range = NS.Apply.Run{}
    -- red under: drop ApplySmartLevel from Apply.Run
    assertTrue(ok); assertEqual(key, "MSG_APPLIED"); assertEqual(ticked, 4); assertEqual(range, "14-14")
    assertEqual(f.keyLevel, 14)
end)

test("apply: refuses while Enable the extension's filters is off, writing nothing", function()
    local NS, _, m = T.enableAddon{}
    seasonFromScreenshot(m)
    NS.Filters.SetActive(false) -- its own Clear commits once
    local trigger = m.pgf.calls.trigger
    local ok, key = NS.Apply.Run{ search = true }
    -- red under: drop the IsActive check in Apply.Run
    assertFalse(ok); assertEqual(key, "MSG_INACTIVE")
    assertEqual(m.pgf.calls.trigger, trigger); assertEqual(m.pgf.calls.refresh, 0)
end)

-- Owner request: the toggle is a setting too, on the settings page, separate from Enable.
test("apply: the filtersActive setting is a schema row, and its writes remove / rewrite the block", function()
    local NS, _, m = T.enableAddon{}
    seasonFromScreenshot(m)
    local H = NS.addon.Settings.Helpers
    local row = H.FindSchema("filtersActive")
    -- red under: drop the filtersActive row from settings/Panel.lua's FILTER_ROWS
    assertTrue(row ~= nil); assertEqual(row.default, true); assertEqual(row.label, NS.L.FILTERS_ACTIVE)
    assertTrue(H.FindSchema("enabled") ~= row, "separate from the master Enable")
    local f = NS.Filters.Get(); f.smartKeyLevel = false; f.keyLevel = 14
    f.maxAgeEnabled = true; f.maxAge = 20
    m.pgf.panel.state.expression = "voice"
    assertTrue((NS.Apply.Run{}))
    H.Set("filtersActive", false)
    assertEqual(m.pgf.panel.state.expression, "voice")
    assertTrue(NS.addon.db.profile.filtersActive == false)
    H.Set("filtersActive", true)
    assertTrue(m.pgf.panel.state.expression:find("age <= 20", 1, true) ~= nil)
    assertEqual(m.pgf.calls.refresh, 0, "no search")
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

-- An enabled instance at a level some dungeons are untimed at, with the console on and empty.
local function debugReady()
    local NS, _, m = T.enableAddon{}
    seasonFromScreenshot(m)
    local f = NS.Filters.Get(); f.smartKeyLevel = false; f.keyLevel = 14
    NS.State.debug = true
    NS.DebugLog:Clear()
    return NS, m, f
end

-- Each refusal, set up from the precheck mocks the cases above use.
local REFUSALS = {
    { "MSG_COMBAT",       function(_, m) m.inCombat = true end },
    { "MSG_NO_PGF",       function(_, m) m.pgf.dialog.RefreshButton = nil end, "Dialog.RefreshButton" },
    { "MSG_NOT_DUNGEONS", function(_, m) m.pgf.dialog.activeId = "c3f0" end },
    { "MSG_MINIMIZED",    function(_, m) m.pgf.dialog.activePanel = { name = "mini" } end },
    { "MSG_INACTIVE",     function(NS) NS.Filters.SetActive(false) end },
    { "MSG_BAD_LEVEL",    function(_, _, f) f.keyLevel = 99 end, "(level 99)" },
    { "MSG_BAD_AGE",      function(_, _, f) f.maxAgeEnabled = true; f.maxAge = 0 end, "(age 0)" },
    { "MSG_LOADING",      function(_, m) m.mapTable = nil end },
    { "MSG_ALL_TIMED",    function(_, _, f) f.keyLevel = 2 end, "(level 2)" },
    { "MSG_DAMAGED",      function(NS, m)
        m.pgf.panel.state.expression = NS.Expression.MARK_BEGIN .. "\n( age <= 5 )" end },
    { "MSG_INLINE_COMMENT", function(_, m, f)
        f.noSameSpec = true; m.pgf.panel.state.expression = "voice -- note" end },
    -- Past Expression.MAX_LENGTH (2000) once the managed block is merged in front.
    { "MSG_TOOLONG",      function(_, m, f)
        f.noSameSpec = true; m.pgf.panel.state.expression = ("voice or "):rep(250) .. "voice" end },
}

for _, row in ipairs(REFUSALS) do
    local key, arrange, extra = row[1], row[2], row[3]
    test("apply: a " .. key .. " refusal writes an [Apply] refused line", function()
        local NS, m, f = debugReady()
        arrange(NS, m, f)
        NS.DebugLog:Clear()
        local ok, got = NS.Apply.Run{}
        assertFalse(ok); assertEqual(got, key)
        -- red under: drop the done() logging
        assertEqual(logged(NS, "[Apply] refused: " .. key), 1)
        -- red under: a refusal that names no missing seam, no key level or no age (DC-4)
        if extra then assertEqual(logged(NS, extra), 1, extra) end
    end)
end

-- DC-4 of docs/debug-coverage/2026-12-30/: one line per press that names the addon's own conditions.
test("apply: a success writes one line with its rows, range, filters, length and search", function()
    -- red under: three lines for one press, no filters in the line, or the player's own text in it.
    local NS, m, f = debugReady()
    f.playstyleEnabled, f.playstyles = true, { learning = true }
    m.pgf.panel.state.expression = "voice or mysecretword"
    assertTrue((NS.Apply.Run{}))
    local n = #m.pgf.panel.state.expression
    local WANT = "[Apply] ok: 4 dungeon rows, range 14-14, filters: ( learning ) and not pgfe_blocked, " .. n
        .. " expr chars"
    assertEqual(logged(NS, "[Apply] "), 1, "one press, one line")
    local lines = NS.DebugLog.buffer
    assertTrue(lines[#lines]:sub(-#WANT) == WANT, lines[#lines])
    assertEqual(logged(NS, "mysecretword"), 0, "the player's own filter text stays out of the log")
    NS.DebugLog:Clear()
    assertTrue((NS.Apply.Run{ search = true }))
    assertEqual(logged(NS, "[Apply] "), 1)
    assertEqual(logged(NS, WANT .. ", searched"), 1)
end)

test("apply: a targeting-off success says the dungeon rows were untouched", function()
    local NS, _, f = debugReady()
    f.keyTargeting = false
    assertTrue((NS.Apply.Run{}))
    -- red under: drop the line of Apply.Run, or a range of an Apply that targeted none
    assertEqual(logged(NS, "[Apply] ok: dungeon rows untouched, filters: not pgfe_blocked, "), 1)
    assertEqual(logged(NS, "range"), 0)
end)

test("apply: with logging off neither Apply nor Clear joins or formats a line", function()
    -- red under: the conditions joined ahead of the debug check.
    local NS = debugReady()
    NS.State.debug = false
    local real, calls = NS.Debug, 0
    NS.Debug = function(...) calls = calls + 1; return real(...) end
    assertTrue((NS.Apply.Run{ search = true }))
    NS.Debug = real
    assertTrue((NS.Apply.Clear()))
    assertEqual(calls, 0, "the line of a success is never built")
    assertEqual(#NS.DebugLog.buffer, 0)
end)

-- C-03 end to end: a wrapped block whose close marker was deleted is refused by Clear, through
-- Apply.lua unchanged (Task 2 case (b)'s input). The bridge reads the edit box's committed text
-- from the dungeon state (core/PGFBridge.lua GetExpression), so the text is written there.
test("apply: Clear refuses a wrapped block with its close marker deleted, and logs it", function()
    local NS, m = debugReady()
    local d = NS.Expression.Merge("voice or myrealm", { "age <= 15" }):gsub("%-%- %[pgfe%] close\n", "")
    m.pgf.panel.state.expression = d
    m.pgf.panel.Advanced.Expression.EditBox.focus = true
    local ok, key = NS.Apply.Clear()
    -- red under: drop the wrapped-and-not-closed check in Expression.Strip
    assertFalse(ok); assertEqual(key, "MSG_DAMAGED")
    -- red under: drop the done() logging
    assertEqual(logged(NS, "[Clear] refused: MSG_DAMAGED"), 1)
    assertEqual(m.pgf.panel.state.expression, d, "nothing written")
end)

test("apply: a Clear refused in combat says it cannot clear, not apply (PGE-44)", function()
    local NS, _, m = T.enableAddon{}
    m.inCombat = true
    m.prints = {}
    local ok, key = NS.Apply.Clear()
    assertFalse(ok)
    -- red under: precheck answering MSG_COMBAT for Clear as for Run
    assertEqual(key, "MSG_COMBAT_CLEAR")
    NS.addon:OnSlashCommand("clear")
    assertTrue(printed(m, "Cannot clear in combat."))
    assertFalse(printed(m, NS.L.MSG_COMBAT))
    m.prints = {}
    NS.addon:OnSlashCommand("apply")
    assertTrue(printed(m, NS.L.MSG_COMBAT), "Apply keeps its own line")
    m.inCombat = false
end)

test("apply: a Clear refusal and a Clear success each write one [Clear] line", function()
    local NS, m = debugReady()
    m.inCombat = true
    assertEqual(select(2, NS.Apply.Clear()), "MSG_COMBAT_CLEAR")
    -- red under: drop the done() logging
    assertEqual(logged(NS, "[Clear] refused: MSG_COMBAT_CLEAR"), 1)
    m.inCombat = false
    NS.DebugLog:Clear()
    assertTrue((NS.Apply.Clear()))
    -- red under: two lines for one press (DC-4)
    assertEqual(#NS.DebugLog.buffer, 1, "one press, one line")
    assertEqual(logged(NS, "[Clear] ok: 0 expr chars, dungeon rows untouched"), 1)
    assertTrue((NS.Apply.Run{}))
    NS.DebugLog:Clear()
    assertTrue((NS.Apply.Clear()))
    assertEqual(logged(NS, "[Clear] ok: 0 expr chars, dungeon rows restored"), 1)
end)

-- DC-5 of docs/debug-coverage/2026-12-30/ (debug-logging-§10): the [Set] line already says the switch moved.
test("apply: the filters switch is said once, and says when nothing was written", function()
    -- red under: a line that repeats the [Set] line, or a closed dialog that leaves no reason.
    local NS, m = debugReady()
    local SKIPPED = "[Apply] filters switch: nothing written, the Dungeons panel is not open"
    NS.Filters.SetActive(false)
    assertEqual(logged(NS, "[Set] filtersActive = false"), 1)
    assertEqual(logged(NS, "toggled"), 0, "the [Set] line is not said again")
    assertEqual(logged(NS, SKIPPED), 0, "the block was removed")
    assertEqual(logged(NS, "[Clear] ok:"), 1)
    m.pgf.dialog.activePanel = nil
    NS.Filters.SetActive(true)
    assertEqual(logged(NS, SKIPPED), 1)
    assertEqual(logged(NS, "[Apply] "), 1, "that reason is the only [Apply] line")
end)

-- PGE-50 (owner ruling: option (a)): Apply snapshots the dungeon ticks it replaces; Clear puts them
-- back, so "Clear takes the extension's part back out" holds for the checkboxes as for the text.
local function ticks(s)
    local out = {}
    for i = 1, 8 do out[#out + 1] = s["dungeon" .. i] and "1" or "0" end
    return table.concat(out)
end

-- red under: drop the snapshot restore from Apply.Clear
test("apply: Clear restores the dungeon ticks Apply replaced", function()
    local NS, _, m = T.enableAddon{}
    seasonFromScreenshot(m)
    local s = m.pgf.panel.state
    s.dungeon1, s.dungeon3 = true, true      -- the player's own picks
    NS.Filters.Get().keyLevel = 14
    assertTrue(NS.Apply.Run{})
    assertEqual(ticks(s), "00001111")
    assertTrue(NS.Apply.Clear())
    assertEqual(ticks(s), "10100000")
    assertEqual(NS.addon.db.char.dungeonSnapshot, nil, "the snapshot is spent")
end)

-- red under: the old L.CLEAR_TOOLTIP, which said the dungeon checkboxes "stay as they are"
-- (LibKa0s#135, PGFE-RM-1)
test("apply: the Clear tooltip says the checkboxes go back to how they were before Apply", function()
    local NS = T.newAddon()
    local tip = NS.L.CLEAR_TOOLTIP
    assertFalse(tip:find("stay as they are", 1, true) ~= nil, "no claim that the checkboxes stay")
    assertTrue(tip:find("before you pressed Apply", 1, true) ~= nil, "it says Clear restores them")
    assertTrue(tip:find("your own text", 1, true) ~= nil, "and that your own text is kept")
end)

-- red under: snapshot on every Apply instead of only when none is held
test("apply: a second Apply keeps the first snapshot, so Clear still restores the player's picks", function()
    local NS, _, m = T.enableAddon{}
    seasonFromScreenshot(m)
    local s = m.pgf.panel.state
    s.dungeon2 = true
    NS.Filters.Get().keyLevel = 14
    assertTrue(NS.Apply.Run{})
    NS.Filters.Get().keyLevel = 15
    assertTrue(NS.Apply.Run{})
    assertTrue(NS.Apply.Clear())
    assertEqual(ticks(s), "01000000")
end)

test("apply: a refused Apply takes no snapshot, and a Clear with none leaves the ticks alone", function()
    local NS, _, m = T.enableAddon{}
    seasonFromScreenshot(m)
    local s = m.pgf.panel.state
    s.dungeon4 = true
    NS.Filters.Get().smartKeyLevel = false
    NS.Filters.Get().keyLevel = 2            -- everything timed: refused
    assertFalse(NS.Apply.Run{})
    assertEqual(NS.addon.db.char.dungeonSnapshot, nil)
    NS.Filters.Get().keyTargeting = false     -- an Apply that leaves the checkboxes alone
    NS.Filters.Get().keyLevel = 14
    assertTrue(NS.Apply.Run{})
    assertEqual(NS.addon.db.char.dungeonSnapshot, nil)
    s.dungeon6 = true
    assertTrue(NS.Apply.Clear())
    assertEqual(ticks(s), "00010100")
end)
