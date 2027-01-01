-- tests/test_season.lua — NS.Season (docs/superpowers/plans/2026-10-09-m-plus-v0.1.md, Task 3).

local T = _G.PGFE_TEST
local test, assertEqual, assertNil, assertTrue = T.test, T.assertEqual, T.assertNil, T.assertTrue

test("season: the module publishes its namespace table", function()
    local NS = T.newAddon()
    assertEqual(type(NS.Season), "table")
end)
test("season: nil map table → nil (loading)", function()
    local NS, _, m = T.newAddon(); m.mapTable = nil
    assertNil(NS.Season.GetDungeons())
end)
test("season: empty map table → nil (loading)", function()
    local NS, _, m = T.newAddon(); m.mapTable = {}
    assertNil(NS.Season.GetDungeons())
end)
test("season: best timed from intimeInfo, untimed → 0, short from PGF keyword", function()
    local NS, _, m = T.newAddon()
    m.mapTable = { 588, 586 }
    m.mapUIInfo[588] = { name = "Altar of Fangs", mapID = 2993 }
    m.mapUIInfo[586] = { name = "Den of Nalorakk", mapID = 2825 }
    m.seasonBest[588] = { intime = { level = 13 }, overtime = { level = 15 } }
    m.seasonBest[586] = { intime = nil, overtime = { level = 12 } }
    local d = NS.Season.GetDungeons()
    assertEqual(d[1].cmID, 588); assertEqual(d[1].bestTimed, 13); assertEqual(d[1].short, "AOF")
    assertEqual(d[2].bestTimed, 0); assertEqual(d[2].short, "DON")
end)
test("season: dungeon never run (GetSeasonBestForMap → nil) → best timed 0", function()
    local NS, _, m = T.newAddon()
    m.mapTable = { 588 }; m.mapUIInfo[588] = { name = "Altar of Fangs", mapID = 2993 }
    assertEqual(NS.Season.GetDungeons()[1].bestTimed, 0)
end)
test("season: unknown mapID falls back to initials", function()
    local NS, _, m = T.newAddon()
    m.mapTable = { 9999 }; m.mapUIInfo[9999] = { name = "New Shiny Place", mapID = 1 }
    assertEqual(NS.Season.GetDungeons()[1].short, "NSP")
end)

-- C-06: the request lives in Season.GetDungeons, so a caller with no panel still asks the server.
test("season: Apply with no panel still requests season data", function()
    local NS, _, m = T.enableAddon{}
    NS.Apply.Run{}
    assertNil(NS.Panel.frame)
    -- red under: move the RequestOnce from GetDungeons back to the panel's readout
    assertEqual(m.mapInfoRequests, 1)
end)

-- C-04 (Season half): the keyword table is read through NS.Bridge.MapKeywords. A pinning case: the
-- nil guard predates the accessor, so this passes before and after the switch.
test("season: short names fall back to initials without PGF's keyword table", function()
    local NS, _, m = T.newAddon()
    m.pgf.PGF.C.MAP_ID_TO_KEYWORDS = nil
    m.mapTable = { 588 }; m.mapUIInfo[588] = { name = "Altar of Fangs", mapID = 2993 }
    -- red under: drop the nil guard in Bridge.MapKeywords
    assertEqual(NS.Season.GetDungeons()[1].short, "AF")
end)

-- DC-3 of docs/debug-coverage/2026-12-30/ (debug-logging-§8, §9).
test("debug: the season data's request, its wait and its arrival each write one line, on change only", function()
    -- red under: no line at all, a line per read, or the best levels worked out while logging is off.
    local NS, _, m = T.newAddon()
    local buffer = NS.DebugLog.buffer
    local function last(n, want)
        assertEqual(#buffer, n, want)
        if n > 0 then assertTrue(buffer[n]:find("[Season] " .. want, 1, true) ~= nil, buffer[n]) end
    end
    local function read100() for _ = 1, 100 do NS.Season.GetDungeons() end end
    m.mapTable = {}
    NS.State.debug = false
    read100()
    last(0, "nothing with logging off")
    NS.State.debug = true
    NS.Season.ResetRequest()
    read100()
    assertTrue(buffer[1]:find("[Season] data requested", 1, true) ~= nil, buffer[1])
    last(2, "waiting for data")
    NS.Season.ResetRequest()                     -- a loading screen, still with no data
    read100()
    last(3, "data requested")
    m.mapTable = { 586, 587 }
    m.mapUIInfo[586] = { name = "Den of Nalorakk", mapID = 2825 }
    m.mapUIInfo[587] = { name = "New Shiny Place", mapID = 1 }
    m.seasonBest[586], m.seasonBest[587] = { intime = { level = 14 } }, { intime = { level = 13 } }
    read100()
    last(4, "2 dungeons, best timed 13 to 14")
    NS.Season.ResetRequest()                     -- a loading screen with the data there: nothing to say
    read100()
    last(4, "2 dungeons, best timed 13 to 14")
    m.seasonBest[587] = { intime = { level = 15 } }
    read100()
    last(5, "2 dungeons, best timed 14 to 15")
    m.mapTable = {}                              -- the season rolls over
    read100()
    assertTrue(buffer[6]:find("[Season] data requested", 1, true) ~= nil, buffer[6])
    last(7, "waiting for data")
end)
