-- tests/test_filters.lua — NS.Filters (docs/superpowers/plans/2026-10-09-m-plus-v0.1.md, Task 5).

local T = _G.PGFE_TEST
local test, assertEqual, assertNil, assertTrue, assertFalse =
    T.test, T.assertEqual, T.assertNil, T.assertTrue, T.assertFalse

-- Boot an instance. Filters consumes NS.Regions.KEYS (Task 2) and NS.Targeting.IsValidLevel
-- (Task 3); while those modules are still stubs, publish the plan's exact contract for them so this
-- suite exercises Filters alone. Once the real modules land, their values are used untouched.
local function boot()
    local NS, _, m = T.bootAddon()
    NS.Regions.KEYS = NS.Regions.KEYS or {
        US = { "oce", "la", "chi", "mex", "bzl" },
        EU = { "eng", "ger", "fra", "ita", "spa", "por", "rus" },
    }
    NS.Targeting.IsValidLevel = NS.Targeting.IsValidLevel or function(n)
        return type(n) == "number" and n == math.floor(n) and n >= 2 and n <= 40
    end
    return NS, m
end

test("filters: clause opts honor enable flags and portal order", function()
    local NS = boot()
    local f = NS.Filters.Get()
    f.regionsEnabled = true; f.regions = { chi = true, oce = true, eng = true }
    f.maxAgeEnabled = false; f.maxAge = 30; f.keyLevel = 12
    local o = NS.Filters.ToClauseOpts("US")
    assertEqual(table.concat(o.regions, ","), "oce,chi")
    assertNil(o.maxAge); assertEqual(o.keyLevel, 12)
    assertNil(NS.Filters.ToClauseOpts(nil).regions)
    f.maxAgeEnabled = true
    assertEqual(NS.Filters.ToClauseOpts("US").maxAge, 30)
    f.regionsEnabled = false
    assertNil(NS.Filters.ToClauseOpts("US").regions)
    -- The min leader score filter was removed (PGF's own M+ Rating row covers it): a stale stored
    -- value from an older version or preset is ignored.
    f.minScoreEnabled = true; f.minScore = 2400
    assertNil(NS.Filters.ToClauseOpts("US").minScore)
end)

-- Owner requirement: regions on with none selected behaves as all selected, not as a refusal.
test("filters: regions on with none selected for this portal filters on no region", function()
    local NS = boot()
    local f = NS.Filters.Get()
    f.regionsEnabled = true; f.regions = { eng = true }
    -- red under: return the selection list even when it is empty
    assertNil(NS.Filters.ToClauseOpts("US").regions)
    assertTrue((NS.Filters.Validate()))
    f.regions = {}
    assertNil(NS.Filters.ToClauseOpts("US").regions)
end)

-- Issue #8 (C-38): Any is none selected OR every one of the portal's regions selected; both add no
-- clause. Driven from the live key lists, so a region added to a portal stays covered.
-- red under: drop the IsAny full-selection branch in regionClause
test("filters: every region of the portal ticked adds no region clause", function()
    local NS = boot()
    local f = NS.Filters.Get()
    f.regionsEnabled = true
    for _, portal in ipairs({ "US", "EU" }) do
        f.regions = {}
        for _, k in ipairs(NS.Regions.KEYS[portal]) do f.regions[k] = true end
        assertEqual(#NS.Filters.SelectedRegions(portal), #NS.Regions.KEYS[portal])
        assertNil(NS.Filters.ToClauseOpts(portal).regions, portal .. ": a full selection is Any")
    end
end)

test("filters: playstyles on with some ticked filter on those, in the game's order", function()
    local NS = boot()
    local f = NS.Filters.Get()
    NS.Filters.TogglePlaystyle("carry"); NS.Filters.TogglePlaystyle("learning")
    f.playstyleEnabled = false
    assertNil(NS.Filters.ToClauseOpts("US").playstyles, "off")
    f.playstyleEnabled = true
    assertEqual(table.concat(NS.Filters.ToClauseOpts("US").playstyles, ","), "learning,carry")
    NS.Filters.TogglePlaystyle("carry"); NS.Filters.TogglePlaystyle("learning")
    -- red under: return the selection list even when it is empty
    assertNil(NS.Filters.ToClauseOpts("US").playstyles, "none ticked behaves as all")
end)

test("filters: validation", function()
    local NS = boot()
    local f = NS.Filters.Get()
    f.keyLevel = 1; local ok, e = NS.Filters.Validate(); assertFalse(ok); assertEqual(e, "badLevel")
    f.keyLevel = 10; f.maxAgeEnabled = true; f.maxAge = 0
    ok, e = NS.Filters.Validate(); assertFalse(ok); assertEqual(e, "badAge")
    f.maxAge = 2.5; ok, e = NS.Filters.Validate(); assertFalse(ok); assertEqual(e, "badAge")
    f.maxAge = 241; ok, e = NS.Filters.Validate(); assertFalse(ok); assertEqual(e, "badAge")
    f.maxAge = 15; assertTrue((NS.Filters.Validate()))
    f.minScoreEnabled = true; f.minScore = 0; assertTrue((NS.Filters.Validate()), "a stale score never refuses")
end)

test("filters: set and region toggle write the live table", function()
    local NS = boot()
    local f = NS.Filters.Get()
    NS.Filters.Set("keyLevel", 16); assertEqual(f.keyLevel, 16)
    NS.Filters.ToggleRegion("oce"); assertTrue(f.regions.oce)
    NS.Filters.ToggleRegion("oce"); assertNil(f.regions.oce)
    assertEqual(#NS.Filters.SelectedRegions(nil), 0)
end)

test("filters: per-character defaults", function()
    local NS = boot()
    local f = NS.Filters.Get()
    assertEqual(f, NS.addon.db.char.filters)
    assertTrue(f.keyTargeting); assertEqual(f.keyLevel, 10); assertTrue(f.regionsEnabled)
end)

-- Owner request: every option ticked means Any, the same as none.
test("filters: ticking the last unticked option clears the set to Any", function()
    local NS = boot()
    local f = NS.Filters.Get()
    for _, k in ipairs(NS.Filters.PLAYSTYLES) do NS.Filters.TogglePlaystyle(k) end
    -- red under: drop the isFull clear after the toggle in Filters' toggleIn
    assertNil(next(f.playstyles))
    for _, k in ipairs(NS.Regions.KEYS.US) do NS.Filters.ToggleRegion(k, "US") end
    assertNil(next(f.regions))
    -- Without a portal there is no option list: a plain toggle.
    NS.Filters.ToggleRegion("oce"); assertTrue(f.regions.oce)
end)

test("filters: a stored all-ticked set is Any: no clause, and a tick selects that option alone", function()
    local NS = boot()
    local f = NS.Filters.Get()
    f.playstyleEnabled = true; f.regionsEnabled = true
    f.playstyles = { learning = true, relaxed = true, competitive = true, carry = true }
    f.regions = { oce = true, la = true, chi = true, mex = true, bzl = true, eng = true }
    assertTrue(NS.Filters.IsAny(NS.Filters.SelectedPlaystyles(), #NS.Filters.PLAYSTYLES))
    -- red under: build the clause whenever something is selected
    assertNil(NS.Filters.ToClauseOpts("US").playstyles)
    assertNil(NS.Filters.ToClauseOpts("US").regions)
    NS.Filters.TogglePlaystyle("carry")
    assertEqual(table.concat(NS.Filters.SelectedPlaystyles(), ","), "carry")
    NS.Filters.ToggleRegion("chi", "US")
    assertEqual(table.concat(NS.Filters.SelectedRegions("US"), ","), "chi")
    assertTrue(f.regions.eng, "another portal's region is left as stored")
end)

test("filters: clearing empties this portal's regions and the playstyles", function()
    local NS = boot()
    local f = NS.Filters.Get()
    f.regions = { oce = true, chi = true, eng = true }; f.playstyles = { relaxed = true }
    NS.Filters.ClearRegions("US")
    assertNil(f.regions.oce); assertNil(f.regions.chi); assertTrue(f.regions.eng)
    NS.Filters.ClearRegions(nil); assertTrue(f.regions.eng)
    NS.Filters.ClearPlaystyles(); assertNil(next(f.playstyles))
end)

test("filters: ApplySmartLevel sets the level from the season only when Smart is on", function()
    local NS, m = boot()
    local f = NS.Filters.Get()
    m.mapTable = { 1, 2 }
    m.mapUIInfo[1] = { name = "One", mapID = 1 }; m.mapUIInfo[2] = { name = "Two", mapID = 2 }
    m.seasonBest[1] = { intime = { level = 12 } }; m.seasonBest[2] = { intime = { level = 15 } }
    assertTrue(f.smartKeyLevel, "on by default (owner requirement)")
    f.smartKeyLevel = false
    assertEqual(NS.Filters.ApplySmartLevel(), 10); assertEqual(f.keyLevel, 10)
    f.smartKeyLevel = true
    assertEqual(NS.Filters.ApplySmartLevel(), 13); assertEqual(f.keyLevel, 13)
    m.mapTable = nil
    f.keyLevel = 9
    assertEqual(NS.Filters.ApplySmartLevel(), 9, "no season data: the stored level stands")
end)

test("filters: composition applies only while its box is on", function()
    local NS = T.enableAddon{}
    local filt = NS.Filters.Get()
    filt.compositionEnabled = false; filt.noSameSpec = true
    assertEqual(NS.Filters.ToClauseOpts("US").noSameSpec, nil)
    filt.compositionEnabled = true
    -- red under: pass f.noSameSpec through regardless of compositionEnabled
    assertTrue(NS.Filters.ToClauseOpts("US").noSameSpec)
end)

-- ── debug lines (PGE-57) ────────────────────────────────────────────────────────────────────────

-- What `act` wrote to the console, each line cut to its text from the tag on.
local function written(NS, act)
    NS.DebugLog:Clear()
    act()
    local out = {}
    for _, line in ipairs(NS.DebugLog.buffer) do out[#out + 1] = line:match("%[%a+%] .*$") or line end
    return out
end

local function assertOne(NS, want, act)
    local lines = written(NS, act)
    assertEqual(#lines, 1, "one line: " .. want .. " (got " .. table.concat(lines, " / ") .. ")")
    assertEqual(lines[1], want)
end

test("filters: every option change writes one [Set] line, and a write that changes nothing writes none", function()
    -- red under: a writer with no line, or one that logs a repeat (the number boxes commit twice,
    -- on Enter and on the focus they then lose).
    local NS = T.enableAddon{}
    local F = NS.Filters
    local f = F.Get()
    f.keyLevel, f.noSameSpec, f.noSameClassRole = 10, false, false
    f.regions, f.playstyles = {}, {}
    NS.State.debug = true
    assertOne(NS, "[Set] filters.keyLevel = 16", function() F.Set("keyLevel", 16); F.Set("keyLevel", 16) end)
    assertOne(NS, "[Set] filters.noSameSpec = true", function() F.ToggleComposition("noSameSpec") end)
    assertOne(NS, "[Set] filters.composition = Any", function() F.ClearComposition(); F.ClearComposition() end)
    assertOne(NS, "[Set] filters.regions = oce", function() F.ToggleRegion("oce", "US") end)
    assertOne(NS, "[Set] filters.regions = chi,oce", function() F.ToggleRegion("chi", "US") end)
    assertOne(NS, "[Set] filters.regions = Any", function() F.ClearRegions("US"); F.ClearRegions("US") end)
    assertOne(NS, "[Set] filters.playstyles = carry", function() F.TogglePlaystyle("carry") end)
    assertOne(NS, "[Set] filters.playstyles = Any", function() F.ClearPlaystyles(); F.ClearPlaystyles() end)
end)

test("filters: Smart writes a line only when it moves the key level", function()
    -- red under: a line on every season event, or none when the addon rewrote the player's level.
    local NS = T.enableAddon{}
    local F = NS.Filters
    local f = F.Get()
    f.smartKeyLevel, f.keyLevel = true, 10
    NS.Targeting.SmartLevel = function() return 14 end
    NS.State.debug = true
    assertOne(NS, "[Set] filters.keyLevel = 14", function() F.ApplySmartLevel({}); F.ApplySmartLevel({}) end)
end)

test("filters: with logging off a change writes no line and builds no text", function()
    -- red under: the ticked regions joined before the gate is asked.
    local NS = T.enableAddon{}
    local F = NS.Filters
    F.Get().regions = {}
    NS.State.debug = false
    assertEqual(#written(NS, function() F.ToggleRegion("oce", "US"); F.Set("keyLevel", 17) end), 0)
    local real, calls = NS.Debug, 0
    NS.Debug = function() calls = calls + 1 end
    F.ToggleRegion("chi", "US")
    NS.Debug = real
    assertEqual(calls, 0, "the ticked keys are never joined while logging is off")
end)
