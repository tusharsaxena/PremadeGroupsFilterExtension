#!/usr/bin/env lua
-- tests/perf.lua — the offline performance scenarios (performance-§9's rules).
--
--   lua tests/perf.lua [--out <path>] [--label <text>]
--
-- OUTSIDE THE GREEN GATE: `lua tests/run.lua` never runs it, and no commit depends on it. It asserts
-- only deterministic quantities, API calls and bytes allocated per iteration, each measured loop
-- isolated by a full collect on either side with the collector stopped inside it. Timings are
-- printed for orientation only: compare scenarios within a run, never across runs or machines. The
-- one exception is the frame-budget section (performance-§13): its checks judge the largest
-- iteration's wall clock against the owner's budgets times the kit's machine factor, beside their
-- deterministic ceilings.
--
-- WHY THIS FILE EXISTS UNDER THE performance-§12 EXEMPTION. The addon holds the no-combat-path
-- exemption (`docs/ARCHITECTURE.md` -> `## Documented deviations`; the sweep is in
-- `docs/performance.md`): no `core/PerfSetup.lua`, no PerfDB, no `perf` verb, no suspend. That
-- exemption suspends §9 as a MUST, so shipping this file is a choice (the WhatGroup precedent).
-- Offline scenarios suspend nothing, ship nothing to the client and add no SavedVariable. They
-- measure exactly what the exemption rests on: the per-result env hook and the two row painters
-- are cheap, the stood-down hook is free, and an in-combat event costs a fixed, small number of
-- calls (`combatEvents`, the measured backing of criterion (a)). §9's zero-overhead scenario has no
-- subject here, because nothing is bracketed; `envStoodDown` takes its place on the hottest path.
--
-- WHAT "api" COUNTS: calls into the client's global functions and C_ namespaces listed in
-- API_GLOBALS / API_NAMESPACES below, plus GetText / SetText on the row font strings this file
-- builds. Widget calls on the addon's own panel frames are not counted; their cost shows in the
-- bytes. PGF's own work inside PutPremadeRegionInfo (including its PremadeRegions lookup) is PGF's,
-- not counted. Region lookups (`NS.Regions.GetRegion`) are counted separately as `lookups`.
--
-- CEILINGS (measured 2026-10-31, Lua 5.1.5; the row painters and envNoPR's calls re-measured
-- 2026-12-08 for PGE-51). A byte ceiling is the measured figure rounded up plus
-- 24 bytes, smaller than one extra table per iteration (64 bytes here), so the smallest added
-- allocation trips it. `envStoodDown` is pinned hard at 0 bytes and 0 calls: the early return must
-- cost nothing. Call counts are pinned exactly. Raise one only by re-measuring and saying why; a
-- rise is the finding.
--
--   scenario           bytes/iter  ceiling  api/iter (pinned)
--   envNoPR                 80.1       105  1.001  (1 GetCurrentRegion; the session's one GetRealmName
--                                                 lands here, the first scenario, so 1001 calls)
--   envWithPR                0.0        24  0
--   envStoodDown             0.0         0  0
--   searchRowPaint          81.3       106  4.0  (1 GetCurrentRegion, 1 GetSearchResultInfo,
--                                                 1 GetText, 1 SetText)
--   applicantRowPaint       81.1       106  4.0  (the same, GetApplicantMemberInfo for the read)
--   combatEvents         18097.1     18122   92  (one firing of each event; EVENT_API has the split)
--
-- envNoPR's 80 bytes and the row painters' 81 are the C-32 concat probe and nothing else:
-- LibKa0s's IsConcatSafe (`libs/LibKa0s/Core.lua`) builds a one-element table per call, once per
-- result in Regions.GetRegion and once per paint in RegionTags.Tag, which then calls
-- Regions.GetRegionUnchecked. Before PGE-51 a paint probed twice and read the portal twice (160
-- bytes, 5.2 calls), and a suffix-less name read GetRealmName each time (envNoPR 1.2). combatEvents is dominated by
-- PLAYER_ENTERING_WORLD's full Panel.Refresh (about 7.6 KB) and the three season-data events, each
-- reading the season once for Smart's level and the readout together (about 3.5 KB each; two reads,
-- about 7 KB each, until PGE-47 took combatEvents from 28113.1 bytes and 143 calls).
--
-- searchRowPaint's .3 over applicantRowPaint's .1 is a one-off of about 200 bytes across the loop,
-- not a per-paint cost: at 10000 iterations it reads about 80 (160.1 before PGE-51). combatEvents
-- read 30641.4 at the 2026-10-31 run; the cause was the chevron and skin work on the Refresh path (a closure in
-- SkinEscape, GetEUIStatus's tables, a throwaway list per tint, a re-anchor per layout) and all of
-- it was removed, which took the figure below the 2026-10-10 one.

local BYTE_CEILING = {
    envNoPR = 105, envWithPR = 24, envStoodDown = 0,
    searchRowPaint = 106, applicantRowPaint = 106, combatEvents = 18122,
}
local API_PER_ITER = {
    envNoPR = 1.001, envWithPR = 0, envStoodDown = 0,
    searchRowPaint = 4.0, applicantRowPaint = 4.0, combatEvents = 92,
}
-- combatEvents: the calls ONE firing of each event makes, with InCombatLockdown answering true.
-- The sweep in docs/performance.md names the work behind each figure.
local EVENT_API = {
    ACTIVE_PLAYER_SPECIALIZATION_CHANGED = 3,    -- RefreshPlayer: spec index, spec info, UnitClass
    PLAYER_SPECIALIZATION_CHANGED        = 3,    -- the same, for unit "player"
    CHALLENGE_MODE_MAPS_UPDATE           = 17,   -- one season read (map table + 8 x 2) for Smart + readout, PGE-47
    CHALLENGE_MODE_COMPLETED             = 17,   -- the same handler
    MYTHIC_PLUS_CURRENT_AFFIX_UPDATE     = 17,   -- the same handler
    PLAYER_ENTERING_WORLD                = 35,   -- re-arm the request, visibility, refresh
    PLAYER_REGEN_DISABLED                = 0,    -- not registered: no handler, no call
}

local N = 1000
local USAGE = "usage: lua tests/perf.lua [--out <path>] [--label <text>]\n"

local opts = { out = nil, label = "offline" }
do
    local i = 1
    while arg and arg[i] do
        local a = arg[i]
        if a == "--out" and arg[i + 1] then opts.out = arg[i + 1]; i = i + 2
        elseif a == "--label" and arg[i + 1] then opts.label = arg[i + 1]; i = i + 2
        else
            io.stderr:write("unknown argument: " .. tostring(a) .. "\n")
            io.stderr:write(USAGE)
            os.exit(2)
        end
    end
end

-- ── environment ─────────────────────────────────────────────────────────────────────────────

local mockf = dofile("tests/wow_mock.lua")
local loadAddon = dofile("tests/loader.lua")(".", mockf)
local PanelHelpers = dofile("tests/panel_helpers.lua")

-- The mock's hooksecurefunc packs every call's returns into a table, which would charge the mock's
-- allocation to the addon. This one is the same real post-hook at fixed arity (every hooked
-- function here takes at most four arguments), so the harness allocates nothing per call.
local function installHook(m, target, name, fn)
    local orig = target[name]
    assert(type(orig) == "function", "hooksecurefunc: " .. tostring(name) .. " is not a function")
    target[name] = function(a1, a2, a3, a4)
        orig(a1, a2, a3, a4)
        fn(a1, a2, a3, a4)
    end
    m.hooks[#m.hooks + 1] = { target = target, name = name, fn = fn }
end

-- Blizzard's painters set the row's text before the post-hook runs; these do the same, so each
-- iteration tags the row's base text rather than a text that grows by one tag per call.
local function paintSearchEntry(entry) entry.ActivityName.text = entry.ActivityName.base end
local function paintApplicant(member) member.Name.text = member.Name.base end

local SEASON = { 586, 587, 250, 585, 588, 399, 584, 249 }

local function seedMock(m)
    m.hooksecurefunc = function(a, b, c)
        if type(a) == "string" then return installHook(m, m, a, b) end
        return installHook(m, a, b, c)
    end
    m.LFGListSearchEntry_Update = paintSearchEntry
    m.LFGListApplicationViewer_UpdateApplicantMember = paintApplicant
    m.mapTable = SEASON
    for i, id in ipairs(SEASON) do
        m.mapUIInfo[id] = { name = "Dungeon " .. i, mapID = 2000 + i }
        m.seasonBest[id] = { intime = { level = 10 + i } }
    end
end

local NS, _, mock = loadAddon{ mock = seedMock }
-- The base mock's UIParent defines no GetEffectiveScale, so its metatable answers every read of the
-- name with a fresh closure that returns the frame. Panel.UpdateVisibility's pixel re-lay check
-- (the Core.PixelStop adoption, 2df7315) reads it twice per visible pass, so each
-- PLAYER_ENTERING_WORLD was charged 96 bytes of the mock's closures, not the addon's. The client
-- answers a number and allocates nothing; so does this, at UIParent's default scale of 1, the
-- figure the mock's own frames answer, so the docked scale still reads 1.
rawset(mock.UIParent, "GetEffectiveScale", function() return 1 end)
NS.addon:OnInitialize()
NS.addon:OnEnable()

-- ── the counting layer ──────────────────────────────────────────────────────────────────────
--
-- Fixed-arity wrappers (a vararg wrapper allocates under Lua 5.1, and its bytes would be the
-- shim's). Every label is pre-seeded at 0, so a counted call never grows a table.

local API_GLOBALS = { "GetCurrentRegion", "GetRealmName", "InCombatLockdown", "UnitClass", "UnitName",
    "GetSpecialization", "GetSpecializationInfo" }
local API_NAMESPACES = { "C_LFGList", "C_ChallengeMode", "C_MythicPlus", "C_SpecializationInfo" }

local counts = { api = 0, lookups = 0, by = {} }

local function counted(label, orig)
    counts.by[label] = 0
    return function(a1, a2, a3, a4)
        counts.api = counts.api + 1
        counts.by[label] = counts.by[label] + 1
        return orig(a1, a2, a3, a4)
    end
end

local function countNamespace(nsName)
    local t = mock[nsName]
    if type(t) ~= "table" then return end
    local names = {}
    for k, v in pairs(t) do if type(v) == "function" then names[#names + 1] = k end end
    for _, k in ipairs(names) do t[k] = counted(nsName .. "." .. k, t[k]) end
end

for _, name in ipairs(API_GLOBALS) do
    if type(mock[name]) == "function" then mock[name] = counted(name, mock[name]) end
end
for _, nsName in ipairs(API_NAMESPACES) do countNamespace(nsName) end

local realGetRegion = NS.Regions.GetRegion
NS.Regions.GetRegion = function(leaderName)
    counts.lookups = counts.lookups + 1
    return realGetRegion(leaderName)
end

counts.by.GetText, counts.by.SetText = 0, 0
local function fsGetText(self)
    counts.api = counts.api + 1
    counts.by.GetText = counts.by.GetText + 1
    return self.text
end
local function fsSetText(self, t)
    counts.api = counts.api + 1
    counts.by.SetText = counts.by.SetText + 1
    self.text = t
end
local function fontString(base)
    return { base = base, text = base, GetText = fsGetText, SetText = fsSetText }
end

local function resetCounts()
    counts.api, counts.lookups = 0, 0
    for k in pairs(counts.by) do counts.by[k] = 0 end
end

-- ── payloads (built once, outside every measured loop: the client's data, not the addon's) ──

-- Five leaders: four realms of the US map (one with no suffix, the player's own realm) and one the
-- map does not know.
local LEADERS = { "Bob-Barthilas", "Ann-Area52", "Cid", "Dee-Nowhere", "Eve-Frostmourne" }
local ENV = {}
local PGF_NS = mock.PremadeGroupsFilter.Debug

local ENTRIES, MEMBERS = {}, {}
for i, leader in ipairs(LEADERS) do
    mock.searchResults[i] = { leaderName = leader }
    ENTRIES[i] = { resultID = i, ActivityName = fontString("Activity " .. i) }
    mock.applicants[i] = { [1] = leader }
    MEMBERS[i] = { Name = fontString("Applicant" .. i) }
end

-- ── measurement ─────────────────────────────────────────────────────────────────────────────

local results, failures = {}, {}

local function check(cond, msg)
    if not cond then failures[#failures + 1] = msg end
    return cond
end

-- One warm-up call first (first-touch table growth is a one-off, not per-iteration cost), then
-- the measured loop with the collector stopped, between two full collects.
local function measure(name, iterations, fn)
    fn(1)
    resetCounts()
    collectgarbage("collect"); collectgarbage("collect")
    collectgarbage("stop")
    local kbBefore = collectgarbage("count")
    local t0 = os.clock()
    for i = 1, iterations do fn(i) end
    local elapsed = os.clock() - t0
    local kbAfter = collectgarbage("count")
    collectgarbage("restart")
    collectgarbage("collect")
    local r = {
        name = name, iterations = iterations,
        totalMs = elapsed * 1000, msPerIter = (elapsed * 1000) / iterations,
        apiCalls = counts.api, apiPerIter = counts.api / iterations,
        lookupsPerIter = counts.lookups / iterations,
        bytesPerIter = ((kbAfter - kbBefore) * 1024) / iterations,
    }
    for k, v in pairs(counts.by) do r[k] = v / iterations end
    results[#results + 1] = r
    return r
end

local function envCall(i) PGF_NS.PutPremadeRegionInfo(ENV, LEADERS[(i % #LEADERS) + 1]) end
local function searchPaint(i) mock.LFGListSearchEntry_Update(ENTRIES[(i % #ENTRIES) + 1]) end
local function applicantPaint(i)
    local k = (i % #MEMBERS) + 1
    mock.LFGListApplicationViewer_UpdateApplicantMember(MEMBERS[k], k, 1)
end

-- (a) The per-result env hook without PremadeRegions: injectRegions, Regions.GetRegion and the
--     C-32 concat probe, once per search result PGF filters.
mock.PremadeRegions = nil
local envNoPR = measure("envNoPR", N, envCall)
check(envNoPR.lookupsPerIter == 1,
    ("envNoPR made %.2f region lookups/iter, expected 1"):format(envNoPR.lookupsPerIter))

-- (b) The same with PremadeRegions loaded: PGF fills the region keys, the addon makes no lookup.
local PR_FAKE = { GetRegion = function() return "oce" end }
mock.PremadeRegions = PR_FAKE
local envWithPR = measure("envWithPR", N, envCall)
check(envWithPR.lookupsPerIter == 0,
    ("envWithPR made %.2f region lookups/iter, expected 0"):format(envWithPR.lookupsPerIter))
mock.PremadeRegions = nil

-- (c) Stood down: the hook cannot be removed (hooksecurefunc has no un-hook), so it returns at once.
NS.addon:OnSlashCommand("disable")
local envStoodDown = measure("envStoodDown", N, envCall)
check(envStoodDown.lookupsPerIter == 0, "envStoodDown made a region lookup")
NS.addon:OnSlashCommand("enable")

-- (d) / (e) Blizzard's row painters, post-hooked by modules/RegionTags.lua.
local searchRow = measure("searchRowPaint", N, searchPaint)
check(searchRow["C_LFGList.GetSearchResultInfo"] == 1,
    ("searchRowPaint: %.2f GetSearchResultInfo/iter, expected 1"):format(
        searchRow["C_LFGList.GetSearchResultInfo"]))
check(searchRow.SetText == 1, ("searchRowPaint: %.2f SetText/iter, expected 1"):format(searchRow.SetText))
local applicantRow = measure("applicantRowPaint", N, applicantPaint)
check(applicantRow["C_LFGList.GetApplicantMemberInfo"] == 1,
    ("applicantRowPaint: %.2f GetApplicantMemberInfo/iter, expected 1"):format(
        applicantRow["C_LFGList.GetApplicantMemberInfo"]))
check(applicantRow.SetText == 1,
    ("applicantRowPaint: %.2f SetText/iter, expected 1"):format(applicantRow.SetText))

-- (f) In combat: every FEATURE_EVENTS event and PLAYER_REGEN_DISABLED, which nothing registers.
local COMBAT_EVENTS, seen = {}, {}
for _, row in ipairs(NS.FEATURE_EVENTS) do
    if not seen[row[1]] then seen[row[1]] = true; COMBAT_EVENTS[#COMBAT_EVENTS + 1] = row[1] end
end
COMBAT_EVENTS[#COMBAT_EVENTS + 1] = "PLAYER_REGEN_DISABLED"
mock.inCombat = true

local function fireAll()
    for _, event in ipairs(COMBAT_EVENTS) do mock.fireEvent(event) end
end

local perEvent = {}
local function measureEvent(event)
    mock.fireEvent(event)                -- warm-up: a first PLAYER_ENTERING_WORLD builds the panel
    resetCounts()
    local handlers = mock.fireEvent(event)
    perEvent[event] = { api = counts.api, handlers = handlers }
end
for _, event in ipairs(COMBAT_EVENTS) do measureEvent(event) end
-- The panel the warm-up built goes through the library's fader on every show and hide (FF-2,
-- 2889f4c), and the fader's secure check reads the frame's IsProtected twice. The base mock frame
-- defines no IsProtected, so its metatable answered each read with a fresh closure: 96 bytes per
-- PLAYER_ENTERING_WORLD that were the mock's, not the addon's (18097.1 -> 18193.1). The client's
-- IsProtected answers false for this plain frame and allocates nothing; so does this.
assert(NS.Panel and NS.Panel.frame, "the warm-up built no panel")
rawset(NS.Panel.frame, "IsProtected", function() return false end)
for _, event in ipairs(COMBAT_EVENTS) do
    local want = EVENT_API[event]
    check(want ~= nil, event .. " has no pinned call count in EVENT_API")
    check(want == nil or perEvent[event].api == want,
        ("%s made %d API calls in combat, pinned at %s"):format(event, perEvent[event].api, tostring(want)))
end
check(perEvent.PLAYER_REGEN_DISABLED.handlers == 0, "PLAYER_REGEN_DISABLED reached a handler")
local combat = measure("combatEvents", N, fireAll)
mock.inCombat = false

-- ── ceilings ────────────────────────────────────────────────────────────────────────────────

for _, r in ipairs(results) do
    local ceiling = BYTE_CEILING[r.name]
    check(ceiling ~= nil and r.bytesPerIter <= ceiling,
        ("%s allocated %.1f bytes/iter, over its %s-byte ceiling"):format(r.name, r.bytesPerIter, tostring(ceiling)))
    local api = API_PER_ITER[r.name]
    check(api == nil or math.abs(r.apiPerIter - api) < 1e-9,
        ("%s made %.2f API calls/iter, pinned at %s"):format(r.name, r.apiPerIter, tostring(api)))
end
local _ = combat

-- ── frame budgets (performance-§13, LibKa0s#149) ────────────────────────────────────────────
--
-- The scenarios above pin bytes and API calls on the hot paths that repeat. These hold the owner's
-- frame budgets (2026-12-19) through the kit's tests/_kit/perf_budget.lua: a window's first open
-- 50 ms, a transition or repaint 16 ms, any other frame 16 ms, wall clock times the kit's machine
-- factor. Each check also holds deterministic figures strictly to its CEIL row: bytes (gross, the
-- collector stopped), client API calls (`PB.countCalls`: every global function and C_ member of the
-- mock, CreateFrame included; frame methods are not counted), frames created (CreateFrame calls),
-- AceGUI widgets acquired, and for the reports the lines written.
--
-- ON A FRESH INSTANCE, not the one above: that one built the panel in its PLAYER_ENTERING_WORLD
-- warm-up, so the panel's one-off build was never measured (the audit's coverage gap,
-- PL-AUD-PremadeGroupsFilterExtension). The ms is the mock's: real frame cost is in the frame and
-- widget counts, which is why they are ceilinged and a count that grows is the finding.
--
-- WHAT IS COVERED. The filter panel, the addon's one window: its first open (the docked build and
-- the first Refresh), a full repaint (Refresh), a re-show from the dialog, the collapse fold, the
-- test-mode start (performance-§13: a test start is a transition; the addon has no sim mode), the
-- filter edits (a check, the max-age box commit, a region pick; the level box is locked under
-- Smart, the default), a preset select and a season-data
-- frame while shown. The cold region index (`Regions.Lookup`, once a session, the first result or
-- row painted). Two settings pages carry controls of this addon's building: General (the Region
-- tags tab's host render, the Skin tab's PGF skin advice and link box) and Blocked Leaders (both
-- tabs are host renders), so each first draw and every tab switch is measured. Then the report
-- verbs that walk SavedVariables: `/pgfe list`, `/pgfe diagnostics` and `/pgfe blocklist` at 200
-- invented leaders, past REPORT_SYNC_LINES. Nothing is stepped.
--
-- The Blocked Leaders list tab at size (50 and 200 leaders) and its per-edit redraw, the one row
-- the 2026-12-19 audit marked over budget, landed with its fix (PL-R-PremadeGroupsFilterExtension,
-- VIRT): the entries draw through the library's VirtualList, so `widgets` and `binds` are held to
-- one window (ten lines) whatever the length.
--
-- THE CEILINGS: measured 2026-12-20 (default kit profile; the addon is Retail only), the largest of
-- eight runs plus about 2%, rounded up. A byte figure under 2 KB takes the file's 24 bytes instead
-- (less than one extra table), and a count measured at 0 is pinned at 0: a frame, widget or call
-- where there was none is the finding. One-off frames (the test strip on the first start, the debug
-- console on the first diagnostics) land in the first iteration only; `frames` is the largest single
-- iteration, never a per-start leak. Raise a ceiling only by re-measuring and saying why in the
-- commit.
local PB = dofile("tests/_kit/perf_budget.lua")

local CEIL = {
    -- MEASURE (2026-12-20) re-measured the checks the open timer reaches: each timed open or
    -- transition reads the clock (debugprofilestop, counted as api) and keeps its counts (bytes);
    -- diagnostics gains the timing section (lines) and, with logging on, the long-frame watch's frame.
    regionsLookupCold   = { bytes = 13100, api = 2, frames = 0, widgets = 0 },
    panelFirstOpen      = { bytes = 3470000, api = 280, frames = 49, widgets = 0 },
    panelRepaint        = { bytes = 8710, api = 45, frames = 0, widgets = 0 },
    panelReshow         = { bytes = 10550, api = 48, frames = 0, widgets = 0 },
    panelCollapse       = { bytes = 2110, api = 4, frames = 0, widgets = 0 },
    filterCheckEdit     = { bytes = 8760, api = 45, frames = 0, widgets = 0 },
    ageBoxCommit        = { bytes = 99, api = 0, frames = 0, widgets = 0 },
    regionPick          = { bytes = 688, api = 0, frames = 0, widgets = 0 },
    presetSelect        = { bytes = 13100, api = 46, frames = 0, widgets = 0 },
    seasonDataFrame     = { bytes = 3970, api = 22, frames = 0, widgets = 0 },
    testModeStart       = { bytes = 52200, api = 58, frames = 2, widgets = 0 },
    generalFirstOpen    = { bytes = 238000, api = 11, frames = 8, widgets = 16 },
    -- LibKa0s v1.138.0 (OptionsTabbed 5, Options 43: kept-body keys and probes, the first visit
    -- drawn above the fold) re-measured 2026-12-22 over eight runs: tabFilters 90131, tabWindow 99018,
    -- blocklistFirstOpen 146146 bytes, no widget, call or frame more; plus 2%, rounded up.
    tabFilters          = { bytes = 92000, api = 3, frames = 0, widgets = 7 },
    tabRegionTags       = { bytes = 337000, api = 7, frames = 0, widgets = 30 },
    -- RV-PG (LibKa0s v1.148.0, 2026-12-28): the Window tab draws its fourth row, Tool window scale
    -- (99018 -> 109722 bytes, 7 -> 8 widgets); the Master controls rows carry the default sentence's
    -- stamp (149090 -> 155170); `/pgfe list` prints one row more (26252 -> 27327, 33 -> 34 lines).
    tabWindow           = { bytes = 112000, api = 3, frames = 0, widgets = 9 },
    tabSkin             = { bytes = 554000, api = 3, frames = 0, widgets = 49 },
    tabMasterControls   = { bytes = 158300, api = 3, frames = 0, widgets = 14 },
    blocklistFirstOpen  = { bytes = 149100, api = 13, frames = 4, widgets = 11 },
    tabBlockedLeaders   = { bytes = 104000, api = 3, frames = 0, widgets = 11 },
    -- 86615 -> 90999 bytes with the 2026-12-20 VIRT change to this file alone (the old
    -- settings/Blocklist.lua measures the same under it): no widget, call or frame more, so a
    -- layout artifact of the interpreter's heap, re-measured over eight runs.
    tabBlocklistGeneral = { bytes = 92900, api = 5, frames = 0, widgets = 9 },
    -- The list at size (VIRT): the page's own widgets and one window of binds, whatever the length.
    -- Before the virtual list: 209 widgets at 50 leaders, 805-809 at 200, 2.1 MB and 7.3 MB a draw.
    -- SB-PGFE-02 (LibKa0s v1.151.0, 2026-12-31): each bind hands its note box to O.SaveBox under the
    -- leader's draft key, about 0.3 KB a line, ten lines a draw (a draw is 108698 bytes, a remove 158667, an
    -- add 159532, the same over eight runs); no widget, call or frame more. Plus 2%, rounded up.
    blocklistList50     = { bytes = 110900, api = 33, frames = 0, widgets = 10, binds = 10 },
    blocklistList200    = { bytes = 110900, api = 33, frames = 0, widgets = 10, binds = 10 },
    blocklistRemove200  = { bytes = 161900, api = 36, frames = 0, widgets = 10, binds = 10 },
    blocklistAdd200     = { bytes = 162800, api = 37, frames = 0, widgets = 10, binds = 10 },
    reportList          = { bytes = 27900, api = 35, frames = 0, lines = 35, widgets = 0 },
    -- Re-measured 2026-12-31 for the report's test mode line and pgf section (DC-10): 272336 bytes,
    -- 129 api, 53 lines (263787, 114 and 48 before), so 265000, 117 and 49 move to these.
    reportDiagnostics   = { bytes = 277800, api = 132, frames = 19, lines = 54, widgets = 0 },
    -- STEP (stepReports): the verb's frame writes the header (before: all 202 lines, 170 KB, 403
    -- api); the fill writes the rest in 5 steps of at most 50 lines (the 6th finds nothing left).
    reportBlocklistFill = { bytes = 88200, api = 439, steps = 6, written = 201 },
    reportBlocklist     = { bytes = 102200, api = 208, frames = 0, lines = 207, widgets = 0, written = 1 },
}

local bNS, _, bMock = loadAddon{ mock = seedMock }
rawset(bMock.UIParent, "GetEffectiveScale", function() return 1 end)
bNS.addon:OnInitialize()
bNS.addon:OnEnable()
check(bNS.Panel.frame == nil, "budget: the fresh instance built the panel before its first open")

local framesMade = 0
do
    local createFrame = bMock.CreateFrame
    bMock.CreateFrame = function(...)
        framesMade = framesMade + 1
        return createFrame(...)
    end
end
local aceCreated = bMock.LibStub("AceGUI-3.0").__created
local bApi = PB.countCalls(bMock)
local B = PB.new{ counters = {
    api     = bApi.count,
    frames  = function() return framesMade end,
    widgets = function() return #aceCreated end,
} }
local bDialog = bMock.pgf.dialog

-- The cold region index: the first lookup on the session's portal indexes defaults/Realms.lua
-- (the first PGF filter pass or row paint); cached in the module afterwards.
B:frame("regionsLookupCold", function() bNS.Regions.Lookup(bNS.Regions.GetPortal()) end,
    { ceilings = CEIL.regionsLookupCold })

-- The panel's first open: the dialog shows on Dungeons, its hook runs UpdateVisibility, which builds
-- the panel (frame, rows, dropdowns, buttons, marks, skin paint) and runs the first Refresh.
bDialog.shown = true
B:open("panelFirstOpen", function() bNS.Panel.UpdateVisibility() end, { ceilings = CEIL.panelFirstOpen })
check(bNS.Panel.frame ~= nil and bNS.Panel.frame:IsShown(), "budget: panelFirstOpen showed no panel")
rawset(bNS.Panel.frame, "IsProtected", function() return false end)   -- as combatEvents above
local bf = bNS.Panel.frame

-- A full repaint: every check, box, dropdown summary, the readout, the range and the layout.
B:repaint("panelRepaint", function() bNS.Panel.Refresh() end, { iters = 50, ceilings = CEIL.panelRepaint })

-- A re-show: the dialog hidden untimed, then shown (the fader, the scale compare, Refresh).
B:transition("panelReshow", function()
    bDialog.shown = true
    bNS.Panel.UpdateVisibility()
end, {
    iters = 50,
    setup = function() bDialog.shown = false; bNS.Panel.UpdateVisibility() end,
    ceilings = CEIL.panelReshow,
})
bDialog.shown = true
bNS.Panel.UpdateVisibility()

-- The fold: the title-bar chevron, each click a real collapse or expand.
B:transition("panelCollapse", function() bf.collapseMark:__fire("OnClick", "LeftButton") end,
    { iters = 50, ceilings = CEIL.panelCollapse })
if bNS.Filters.Get().collapsed then bf.collapseMark:__fire("OnClick", "LeftButton") end

-- The filter edits: a check box click (a write and a full Refresh), a max-age commit (Enter; a write
-- only) and a region pick (a write and the summary). The level box is locked under Smart, the
-- default, so its commit only re-syncs.
do
    local key, cb = next(bf.checks)
    check(cb ~= nil, "budget: the panel has no filter check box")
    B:repaint("filterCheckEdit", function()
        cb:SetChecked(not cb:GetChecked())
        cb:__fire("OnClick", "LeftButton")
    end, { iters = 50, ceilings = CEIL.filterCheckEdit })
    local _ = key
    local box, i = bf.ageBox, 0
    B:repaint("ageBoxCommit", function()
        i = i + 1
        box.__text = tostring(30 + (i % 5))
        box:__fire("OnEnterPressed")
    end, { iters = 50, ceilings = CEIL.ageBoxCommit })
    check(bNS.Filters.Get().maxAge == 30 + (i % 5), "budget: ageBoxCommit wrote no max age")
    local first = PanelHelpers.menuEntries(bf.regionSelect)[1]
    check(first ~= nil, "budget: the region dropdown lists no entry")
    B:repaint("regionPick", function() first.set() end, { iters = 50, ceilings = CEIL.regionPick })
end

-- A preset select: Load into the filter options, the note, Refresh.
do
    bNS.Presets.Save("Budget A")
    bNS.Presets.Save("Budget B")
    local names, i = { "Budget A", "Budget B" }, 0
    B:transition("presetSelect", function()
        i = i + 1
        bNS.Panel.SelectPreset(names[(i % 2) + 1])
    end, { iters = 50, ceilings = CEIL.presetSelect })
end

-- A season-data event while the panel shows: one season read, Smart's level, the readout.
B:frame("seasonDataFrame", function() bNS.addon.OnPanelSeasonData() end,
    { iters = 50, ceilings = CEIL.seasonDataFrame })

-- The test-mode start with the dialog hidden: the panel stands alone (re-parent, scale, the test
-- strip on the first start only), fades in and refreshes. Ended untimed before each start.
bDialog.shown = false
bNS.Panel.UpdateVisibility()
B:transition("testModeStart", function() bNS.SchemaRuntime.Set("state.testMode", true) end, {
    iters = 20,
    setup = function() bNS.SchemaRuntime.Set("state.testMode", false) end,
    ceilings = CEIL.testModeStart,
})
check(bNS.Panel.IsTestMode(), "budget: testModeStart left the test mode off")
bNS.SchemaRuntime.Set("state.testMode", false)

-- The settings pages: each first draw (the client's Show, then OnShow), then each tab from the one
-- before it, through the helpers' SelectTab (the tab button's own click).
local SH = bNS.addon.Settings.Helpers
local function pageChecks(page, pageKey, firstName, tabs)
    local p = bMock.__subcategories[page]
    check(p ~= nil, "budget: no settings page " .. page)
    if not p then return end
    B:open(firstName, function()
        p:Show()
        p:__fire("OnShow")
    end, { ceilings = CEIL[firstName] })
    for _, t in ipairs(tabs) do
        B:transition(t[1], function() SH.SelectTab(pageKey, t[2]) end,
            { iters = 10, setup = function() SH.SelectTab(pageKey, t[3]) end, ceilings = CEIL[t[1]] })
    end
    p:Hide()
end
pageChecks("General", "general", "generalFirstOpen", {
    { "tabFilters", "Filters", SH.MASTER_GROUP },
    { "tabRegionTags", "Region tags", "Filters" },
    { "tabWindow", "Window", "Region tags" },
    { "tabSkin", "Appearance", "Window" },
    { "tabMasterControls", SH.MASTER_GROUP, "Appearance" },
})
pageChecks("Blocked Leaders", "blocklist", "blocklistFirstOpen", {
    { "tabBlockedLeaders", "list", "General" },
    { "tabBlocklistGeneral", "General", "list" },
})

-- The Blocked leaders list at size: the tab drawn from General at 50 and at 200 invented leaders,
-- then, at 200 with the tab on screen, one Remove click and one Block (each redraws the page). The
-- edits are undone untimed in `setup`. `binds` is the virtual list's binds that iteration.
do
    local p = bMock.__subcategories["Blocked Leaders"]
    local BL, Set = bNS.Blocklist, bNS.addon.Settings
    local function addLeaders(from, to)
        for i = from, to do BL.Add(("Listlead%03d-Realm%d"):format(i, i % 7), i % 3 == 0 and ("note " .. i) or nil) end
    end
    local function binds()
        local vl = Set.BlocklistList and Set.BlocklistList()
        return vl and vl:Stats().binds or 0
    end
    p:Show(); p:__fire("OnShow")
    addLeaders(1, 50)
    -- The list is made on the first draw with an entry. The mock answers no geometry unarmed, so its
    -- frame is armed (untimed) with the ten-line window the page gives it, as the client lays it out.
    SH.SelectTab("blocklist", "list")
    local vl = Set.BlocklistList and Set.BlocklistList()
    if vl then vl.frame:__setGeom(600, 10 * 32 + 9 * 4); vl:Resize() end
    B:transition("blocklistList50", function() SH.SelectTab("blocklist", "list") end, {
        iters = 10, setup = function() SH.SelectTab("blocklist", "General") end,
        counters = { binds = binds }, ceilings = CEIL.blocklistList50,
    })
    addLeaders(51, 200)
    B:transition("blocklistList200", function() SH.SelectTab("blocklist", "list") end, {
        iters = 10, setup = function() SH.SelectTab("blocklist", "General") end,
        counters = { binds = binds }, ceilings = CEIL.blocklistList200,
    })
    SH.SelectTab("blocklist", "list")
    local victim = "Listlead100-Realm2"
    local vkey = BL.Key(victim)
    B:transition("blocklistRemove200", function() BL.RemoveKey(vkey) end, {
        iters = 10, setup = function() if not BL.IsBlocked(victim) then BL.Add(victim) end end,
        counters = { binds = binds }, ceilings = CEIL.blocklistRemove200,
    })
    local extra = "Listextra-Realm1"
    B:transition("blocklistAdd200", function() BL.Add(extra) end, {
        iters = 10, setup = function() BL.Remove(extra) end,
        counters = { binds = binds }, ceilings = CEIL.blocklistAdd200,
    })
    BL.Remove(extra)
    p:Hide()
    bNS.addon.db.global.blocklist = {}
end

-- The report verbs that walk SavedVariables. `/pgfe list` prints every schema row's value to chat
-- (`lines` = prints added); `/pgfe diagnostics` and `/pgfe blocklist` write into an emptied debug
-- console (`lines` = the count each report answers). The blocklist holds 200 invented leaders, so
-- its report passes REPORT_SYNC_LINES.
B:frame("reportList", function() bNS.addon:OnSlashCommand("list") end, {
    iters = 10,
    counters = { lines = function() return #bMock.prints end },
    ceilings = CEIL.reportList,
})
do
    local D, reported = bNS.DebugLog, 0
    B:frame("reportDiagnostics", function() reported = reported + (D:RunDiagnostics() or 0) end, {
        iters = 10, setup = function() D:Clear() end,
        counters = { lines = function() return reported end },
        ceilings = CEIL.reportDiagnostics,
    })
    for i = 1, 200 do
        bNS.Blocklist.Add(("Leader%03d-Realm%d"):format(i, i % 7), i % 3 == 0 and ("note " .. i) or nil)
    end
    local report = D.Report
    D.Report = function(self, tag, title, fn)
        local n = report(self, tag, title, fn) or 0
        reported = reported + n
        return n
    end
    B:frame("reportBlocklist", function() bNS.addon:OnSlashCommand("blocklist") end, {
        iters = 10,
        setup = function()
            if D.__flushReport then D.__flushReport() end
            D:Clear()
        end,
        -- `written` is the console lines the verb's own frame wrote: the header and the pointer since
        -- the console fills a long report in steps (stepReports, STEP of PL-R-...); 202 before.
        counters = { lines = function() return reported end, written = function() return D:BufferSize() end },
        ceilings = CEIL.reportBlocklist,
    })
    D.Report = report
    -- The fill itself: each queued step (a timer the mock runs one pass at a time) writes at most
    -- REPORT_STEP_LINES (50) lines within the 5 ms step budget; `written` the lines over the run.
    B:stepped("reportBlocklistFill", function() return bMock.__fireTimers() == 0 end, {
        start = function()
            if D.__flushReport then D.__flushReport() end
            D:Clear()
            bNS.addon:OnSlashCommand("blocklist")
        end,
        counters = { written = function() return D:BufferSize() end },
        ceilings = CEIL.reportBlocklistFill,
    })
end

bApi.restore()
local budgetOver = B:finish(true)
check(budgetOver == 0, ("%d frame-budget check%s over (the budget: lines above)"):format(
    budgetOver, budgetOver == 1 and "" or "s"))

-- ── report ──────────────────────────────────────────────────────────────────────────────────

print(("Ka0s Premade Groups Filter Extension \226\128\148 offline perf  (v%s, label '%s')"):format(
    tostring(NS.version or "?"), opts.label))
print()
-- Five columns, exactly: tests/_kit/run-automated-tests.sh counts scenarios structurally as the
-- five-field rows under this header, so a sixth column makes every row invisible to it.
print(("%-20s %8s %11s %9s %11s"):format("scenario", "iters", "ms/iter", "api/iter", "bytes/iter"))
for _, r in ipairs(results) do
    print(("%-20s %8d %11.5f %9.2f %11.1f"):format(
        r.name, r.iterations, r.msPerIter, r.apiPerIter, r.bytesPerIter))
end
print()
print("combatEvents, per event (InCombatLockdown true):")
for _, event in ipairs(COMBAT_EVENTS) do
    print(("  %-40s handlers %d  api %d"):format(event, perEvent[event].handlers or 0, perEvent[event].api))
end
print()
print("timings are for orientation only \226\128\148 compare scenarios within a run, never across machines")
if #failures > 0 then
    print()
    print(("%d assertion%s FAILED:"):format(#failures, #failures == 1 and "" or "s"))
    for _, f in ipairs(failures) do print("  - " .. f) end
end

-- ── the record ──────────────────────────────────────────────────────────────────────────────
--
-- Written by hand: there is no NS.Perf (performance-§12), so the library instance's encoder is
-- not wired. The shape is the collection's shared offline record schema.

local ESCAPES = { ['"'] = '\\"', ["\\"] = "\\\\", ["\n"] = "\\n" }
local function escapeChar(c) return ESCAPES[c] or string.format("\\u%04x", c:byte()) end

local encode

local function encodeScalar(v)
    local t = type(v)
    if t == "number" then
        if v ~= v or v == math.huge or v == -math.huge then return "0" end
        if v == math.floor(v) then return string.format("%d", v) end
        return string.format("%.4f", v)
    elseif t == "boolean" then
        return tostring(v)
    elseif t == "string" then
        return '"' .. v:gsub('[%c"\\]', escapeChar) .. '"'
    end
    return "null"
end

local function encodeArray(v, indent)
    local pad, inner = string.rep("  ", indent), string.rep("  ", indent + 1)
    local out = {}
    for _, item in ipairs(v) do out[#out + 1] = inner .. encode(item, indent + 1) end
    if #out == 0 then return "[]" end
    return "[\n" .. table.concat(out, ",\n") .. "\n" .. pad .. "]"
end

local function encodeObject(v, indent)
    local pad, inner = string.rep("  ", indent), string.rep("  ", indent + 1)
    local keys = {}
    for k in pairs(v) do keys[#keys + 1] = k end
    table.sort(keys)   -- sorted, so two runs of the same code diff clean
    local out = {}
    for _, k in ipairs(keys) do
        out[#out + 1] = inner .. encodeScalar(tostring(k)) .. ": " .. encode(v[k], indent + 1)
    end
    return "{\n" .. table.concat(out, ",\n") .. "\n" .. pad .. "}"
end

function encode(v, indent)
    if type(v) ~= "table" then return encodeScalar(v) end
    if v[1] ~= nil or next(v) == nil then return encodeArray(v, indent) end
    return encodeObject(v, indent)
end

local function writeRecord(path)
    local buckets = {}
    for _, r in ipairs(results) do
        buckets[r.name] = { calls = r.iterations, totalMs = r.totalMs, maxMs = r.msPerIter,
                            apiPerIter = r.apiPerIter, bytesPerIter = r.bytesPerIter }
    end
    local fh, err = io.open(path, "w")
    if not fh then
        io.stderr:write("cannot write " .. path .. ": " .. tostring(err) .. "\n")
        os.exit(2)
    end
    fh:write(encode({
        schema = 1, addon = "PremadeGroupsFilterExtension", source = "offline",
        version = tostring(NS.version or "?"), interface = 0, timestamp = os.time(),
        label = opts.label, buckets = buckets, failures = failures,
    }, 0), "\n")
    fh:close()
    print("wrote " .. path)
end

if opts.out then writeRecord(opts.out) end

os.exit(#failures == 0 and 0 or 1)
