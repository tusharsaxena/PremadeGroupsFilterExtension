-- tests/test_diagnostics.lua — the addon's `/pgfe diagnostics` sections report running state
-- (review C-10 / #7): the PGF seams Bridge.Check reads, which hooks actually went in, the filter
-- options, and whether the feature events are registered or only declared.
--
-- The `out` here captures lines the way the library's does (libs/LibKa0s/DebugLogDiagnostics.lua):
-- `add` stringifies every argument into a %s-only format, and `joined`/`list` write
-- `lead part, part`, or `lead -` for an empty list.

local T = _G.PGFE_TEST
local test, assertTrue = T.test, T.assertTrue

local function capture()
    local lines = {}
    local out = {}
    function out.add(_, _, fmt, ...)
        local args = { ... }
        for i = 1, select("#", ...) do args[i] = tostring(args[i]) end
        lines[#lines + 1] = (fmt:gsub("%%s", function() return table.remove(args, 1) end))
        return true
    end
    function out.joined(self, tag, lead, parts)
        if type(parts) ~= "table" or #parts == 0 then return self:add(tag, "%s -", lead) end
        local strs = {}
        for i = 1, #parts do strs[i] = tostring(parts[i]) end
        return self:add(tag, "%s %s", lead, table.concat(strs, ", "))
    end
    function out.list(self, tag, lead, items) return self:joined(tag, lead, items) end
    return out, lines
end

-- The text one section writes, as a single string.
local function section(NS, name)
    local out, lines = capture()
    for _, sec in ipairs(NS.Diagnostics.Sections()) do
        if sec[1] == name then sec[2](out) end
    end
    return table.concat(lines, "\n")
end

local function has(text, s) return text:find(s, 1, true) ~= nil end

-- red under: drop the Bridge.Check line from dependencies()
test("diagnostics: dependencies reports the PGF seams as present", function()
    local NS = T.enableAddon{}
    local text = section(NS, "dependencies")
    assertTrue(has(text, "PGF seams ok=true missing=none"), text)
end)

-- red under: drop the module-level store in modules/EnvInject.lua (EnvInject.hooked = NS.Bridge.InstallEnvHook(...))
test("diagnostics: dependencies reports every hook as installed", function()
    local NS = T.enableAddon{}
    local text = section(NS, "dependencies")
    assertTrue(has(text, "hooks: env=true dialog=true searchRow=true applicantRow=true"), text)
end)

-- red under: print `missing` as a constant "none" instead of Bridge.Check's second result
test("diagnostics: a missing PGF seam is named", function()
    local NS = T.enableAddon{ mock = function(m) m.pgf.PGF.PutPremadeRegionInfo = nil end }
    local text = section(NS, "dependencies")
    assertTrue(has(text, "PGF seams ok=false missing=PutPremadeRegionInfo"), text)
end)

-- red under: leave the versions out of dependencies(), or read this addon's own instead of theirs
test("diagnostics: dependencies gives the versions of PGF and PremadeRegions", function()
    local NS = T.enableAddon{ mock = function(m)
        m.PremadeRegions = {}
        local versions = { PremadeGroupsFilter = "7.6.6", PremadeRegions = "1.2.3" }
        m.C_AddOns = { GetAddOnMetadata = function(name, field)
            return field == "Version" and versions[name] or nil
        end }
    end }
    local text = section(NS, "dependencies")
    assertTrue(has(text, "PremadeGroupsFilter version=7.6.6 namespace=true"), text)
    assertTrue(has(text, "PremadeRegions loaded=true version=1.2.3"), text)
end)

-- red under: print the reader's answer as it is (`version=nil`), or call it without the pcall
test("diagnostics: a version that cannot be read is none, never an error", function()
    local NS, _, m = T.enableAddon{}
    m.PremadeRegions = nil
    local readers = {
        [1] = false,   -- no C_AddOns at all
        [2] = { GetAddOnMetadata = function() return nil end },
        [3] = { GetAddOnMetadata = function() error("no such addon") end },
    }
    for i, api in ipairs(readers) do
        m.C_AddOns = api or nil
        local text = section(NS, "dependencies")
        assertTrue(has(text, "PremadeGroupsFilter version=none namespace=true"), i .. ": " .. text)
        assertTrue(has(text, "PremadeRegions loaded=false version=none"), i .. ": " .. text)
    end
end)

-- red under: out:add the regions set as a raw value instead of its sorted keys
test("diagnostics: the filters section prints a set's keys, not a table", function()
    local NS = T.enableAddon{}
    NS.Filters.Get().regions = { oce = true }
    local text = section(NS, "filters")
    assertTrue(has(text, "oce"), text)
    assertTrue(not has(text, "table:"), text)
end)

-- red under: pass the empty set to out:joined as is (prints `regions -`)
test("diagnostics: an empty filter set reads Any", function()
    local NS = T.enableAddon{}
    NS.Filters.Get().playstyles = {}
    local text = section(NS, "filters")
    assertTrue(has(text, "playstyles Any"), text)
    assertTrue(has(text, "keyLevel=10"), text)
end)

-- red under: print `feature events registered=true` unconditionally
test("diagnostics: stood down, the feature events are declared but not registered", function()
    local NS = T.enableAddon{}
    NS.addon:OnSlashCommand("disable")
    local text = section(NS, "registration")
    assertTrue(has(text, "feature events registered=false"), text)
    assertTrue(has(text, "feature events (declared) "), text)
    NS.addon:OnSlashCommand("enable")
    assertTrue(has(section(NS, "registration"), "feature events registered=true"))
end)

-- PL-R-PremadeGroupsFilterExtension (MEASURE, 01_AUDIT.md section 5 item 2): what only the client
-- shows is read in game, from a TIMING line per timed open or transition (LibKa0s DebugLogTiming 1,
-- `/pgfe debug`) and the diagnostics' timing section.
test("timing: the panel's opens and transitions and the Blocked Leaders page are timed, and diagnostics lists them", function()
    -- red under: no OpenTimer around Panel.Create / the re-show / the fold / the test mode / the
    -- page's show and its redraw, or no { "timing", ... } diagnostics section.
    local NS, _, m = T.enableAddon{}
    local D = NS.DebugLog
    local function labels()
        local out = {}
        for _, t in ipairs(D:Timings()) do out[t.label] = t.count end
        return out
    end
    m.pgf.dialog.shown = true
    NS.Panel.UpdateVisibility()                          -- the first open: the build and the Refresh
    m.pgf.dialog.shown = false; NS.Panel.UpdateVisibility()
    m.pgf.dialog.shown = true; NS.Panel.UpdateVisibility()   -- a re-show
    NS.Panel.UpdateVisibility()                          -- already shown: no transition timed
    NS.Panel.frame.collapseMark:__fire("OnClick", "LeftButton")
    NS.Panel.frame.collapseMark:__fire("OnClick", "LeftButton")
    m.pgf.dialog.shown = false; NS.Panel.UpdateVisibility()
    NS.SchemaRuntime.Set("state.testMode", true)
    NS.SchemaRuntime.Set("state.testMode", false)
    local p = m.__subcategories["Blocked Leaders"]
    p:Show(); p:__fire("OnShow")
    NS.Blocklist.Add("Samplebob-Samplerealm")
    local got = labels()
    T.assertEqual(got["panel open"], 1, "the first open, once")
    T.assertEqual(got["panel show"], 1, "one re-show (a shown panel is not timed again)")
    T.assertEqual(got["panel fold"], 2, "each fold")
    T.assertEqual(got["panel test mode"], 1, "the test-mode start")
    T.assertEqual(got["blocklist page"], 1, "the page's show")
    T.assertEqual(got["blocklist redraw"], 1, "the redraw after an add")
    local text = section(NS, "timing")
    assertTrue(has(text, "panel open:") and has(text, "blocklist redraw:"), text)
end)

-- IR-R-PremadeGroupsFilterExtension (#154, LibKa0s DebugLogDiagnostics 19): the console opts in to
-- `stepReports`, so /pgfe diagnostics goes through the stepped fill. One run while a long
-- /pgfe blocklist report still fills queues behind it, never interleaves, and its chat line says
-- what is still to come in the addon's own words.
test("diagnostics: a run during a filling report queues behind it and says what is to come", function()
    -- red under: no DIAG_QUEUED in the console's L table, so the library's English default prints.
    local NS, _, m = T.enableAddon{}
    for i = 1, 150 do NS.Blocklist.Add(("Samplelead%03d-Samplerealm"):format(i)) end
    local D = NS.DebugLog
    D:Clear()
    NS.addon:OnSlashCommand("blocklist")
    m.prints = {}
    NS.addon:OnSlashCommand("debug diagnostics")
    local said = table.concat(m.prints, "\n")
    assertTrue(has(said, "to come"), said)
    assertTrue(has(said, "Diagnostic report:"), "the addon's own words: " .. said)
    local lastLeader = D:FindLine("Samplelead150-Samplerealm")
    assertTrue(lastLeader == nil, "the blocklist is still filling")
    for _ = 1, 40 do if m.__fireTimers() == 0 then break end end
    lastLeader = D:FindLine("Samplelead150-Samplerealm")
    assertTrue(lastLeader ~= nil, "the blocklist finished")
    assertTrue(D:FindLine("PGF seams ok=true") ~= nil, "the diagnostics report is written in the end")
end)

-- DC-10 of docs/debug-coverage/2026-12-30/ (debug-logging-§14): test mode in the identity section, and
-- the `pgf` section.
local function pgfReady()
    local NS, _, m = T.enableAddon{ specID = 253, role = "DAMAGER", classFile = "HUNTER" }
    m.mapTable = { 586, 587 }
    m.seasonBest[586] = { intime = { level = 14 } }
    for _, id in ipairs(m.mapTable) do m.mapUIInfo[id] = { name = "D" .. id, mapID = id } end
    return NS, m
end

test("diagnostics: the identity section says whether the test mode is on", function()
    -- red under: no test mode in the report, so a panel standing alone is unexplained.
    local NS, _, m = T.enableAddon{}
    NS.addon.Settings.Helpers.HideSkinPicker()
    m.pgf.dialog.shown = false
    assertTrue(has(section(NS, "identity"), "test mode=false"), section(NS, "identity"))
    NS.SchemaRuntime.Set("state.testMode", true)
    assertTrue(has(section(NS, "identity"), "test mode=true"), section(NS, "identity"))
end)

-- TS-2 of docs/test-sim/2026-12-31/.
test("diagnostics: with the test mode on, the pgf section says the panel shows and the window does not", function()
    -- red under: the panel's state worked out from Premade Groups Filter's window, not from the panel.
    local NS, _, m = T.enableAddon{}
    NS.addon.Settings.Helpers.HideSkinPicker()
    m.pgf.dialog.shown = false
    NS.SchemaRuntime.Set("state.testMode", true)
    local text = section(NS, "pgf")
    assertTrue(has(text, "window shown=false") and has(text, "panel shown=true"), text)
    NS.SchemaRuntime.Set("state.testMode", false)
    text = section(NS, "pgf")
    assertTrue(has(text, "window shown=false") and has(text, "panel shown=false"), text)
end)

test("diagnostics: the pgf section says what the window is on, whether our filter is in, and the season", function()
    -- red under: no `pgf` section, or one that reads a category or a filter that is not the current one.
    local NS, m = pgfReady()
    NS.Panel.UpdateVisibility()
    NS.Presets.Save("Keys")
    local f = NS.Filters.Get()
    f.smartKeyLevel, f.keyLevel = false, 14
    local text = section(NS, "pgf")
    assertTrue(has(text, "window shown=true category=dungeons minimized=false; panel shown=true folded=false"), text)
    assertTrue(has(text, "our filter in PGF=no, own dungeon picks kept=no, last range none"), text)
    assertTrue(has(text, "season 586=14, 587=0"), text)
    assertTrue(has(text, "portal=US spec=beastmastery_hunters classRole=dps_hunters preset=Keys"), text)
    assertTrue((NS.Apply.Run{}))
    text = section(NS, "pgf")
    assertTrue(has(text, "our filter in PGF=yes, own dungeon picks kept=yes, last range 14-14"), text)
    m.pgf.dialog.activePanel = { name = "mini" }
    NS.Panel.UpdateVisibility()
    NS.addon.db.profile.panelCollapsed = true
    text = section(NS, "pgf")
    assertTrue(has(text, "category=dungeons minimized=true; panel shown=false folded=true"), text)
    m.pgf.dialog.activeId = "c3f0"
    assertTrue(has(section(NS, "pgf"), "category=c3f0"), section(NS, "pgf"))
end)

test("diagnostics: the pgf section only reads, stood down, without PGF and without season data too", function()
    -- red under: Season.GetDungeons (it asks the server), Bridge.GetExpression (it takes the focus from
    -- the box) or Bridge.GetDungeonState (it makes a missing table) in the section.
    local NS, m = pgfReady()
    local box = m.pgf.panel.Advanced.Expression.EditBox
    box.focus = true
    m.pgf.dialog.activeState.dungeon = nil
    local asked = m.mapInfoRequests
    NS.Season.ResetRequest()
    NS.addon:OnSlashCommand("disable")
    local text = section(NS, "pgf")
    assertTrue(has(text, "season 586=14, 587=0") and has(text, "our filter in PGF=unknown"), text)
    assertTrue(has(text, "panel shown=false"), text)
    m.mapTable = nil
    assertTrue(has(section(NS, "pgf"), "season no data"), section(NS, "pgf"))
    T.assertEqual(m.mapInfoRequests, asked, "nothing is asked for")
    T.assertEqual(box.focus, true, "the box keeps its focus")
    T.assertEqual(m.pgf.dialog.activeState.dungeon, nil, "no table is made")
    m.PremadeGroupsFilterDialog, m.PremadeGroupsFilterDungeonPanel, m.PremadeGroupsFilter = nil, nil, nil
    text = section(NS, "pgf")
    assertTrue(has(text, "window shown=false category=none minimized=false"), text)
end)
