-- tests/test_slash.lua — NS.COMMANDS and the host verbs (slash-commands).

local T = _G.PGFE_TEST
local test, assertEqual, assertTrue, assertFalse = T.test, T.assertEqual, T.assertTrue, T.assertFalse

local function verbs(NS)
    local out = {}
    for i, row in ipairs(NS.COMMANDS) do
        assertEqual(type(row[1]), "string"); assertEqual(type(row[3]), "function")
        out[i] = row[1]
    end
    return out
end

local function printed(m, needle)
    for _, line in ipairs(m.prints) do
        if line:find(needle, 1, true) then return true end
    end
    return false
end

test("slash: NS.COMMANDS is ordered positional triples with every reserved verb", function()
    local NS = T.newAddon()
    assertEqual(table.concat(verbs(NS), ","),
        "help,config,skin,test,enable,disable,version,list,get,set,reset,resetall,profile,debug,diagnostics,apply,clear,block,unblock,blocklist")
    assertTrue(NS.addon.COMMANDS == NS.COMMANDS)
end)

test("slash: /pgfe and /premadegroupsfilterextension are registered through AceConsole", function()
    local NS, _, m = T.bootAddon()
    m.prints = {}
    NS.addon:OnSlashCommand("version")
    assertTrue(printed(m, "2.3.0"))
end)

test("slash: disable and enable write the Enable row through the write seam", function()
    local NS = T.enableAddon()
    NS.addon:OnSlashCommand("disable")
    assertFalse(NS.addon.db.profile.enabled)
    assertTrue(NS.IsStoodDown())
    NS.addon:OnSlashCommand("enable")
    assertTrue(NS.addon.db.profile.enabled)
    assertFalse(NS.IsStoodDown())
end)

-- C-09: `perf` is a reserved verb (slash-commands-§2) that this addon never registers, because it
-- holds the performance-§12 exemption. LibKa0s Slash minor 14+ answers an unregistered reserved
-- verb with the unknown-command line and the index, the same enabled and disabled.
-- red under: restore the perf COMMANDS row
test("slash: perf is reserved but not registered", function()
    local NS, _, m = T.enableAddon()
    for _, row in ipairs(NS.COMMANDS) do
        assertTrue(row[1] ~= "perf", "NS.COMMANDS registers perf")
    end
    m.prints = {}
    NS.addon:OnSlashCommand("perf")
    assertTrue(#m.prints > 1, "the unknown-command line and the index")
    assertTrue(m.prints[1]:find("unknown command 'perf'", 1, true) ~= nil, m.prints[1])
    assertTrue(printed(m, "/pgfe help"), "the index follows")
    local enabled = table.concat(m.prints, "\n")
    NS.addon:OnSlashCommand("disable")
    m.prints = {}
    NS.addon:OnSlashCommand("perf")
    -- The library's index carries its own disabled-status banner while disabled; apart from that
    -- one index line the answer is the same, and it opens on the unknown-command line, not a refusal.
    local banner = NS.SlashCommands:DisabledLine()
    local disabled, banners = {}, 0
    for _, line in ipairs(m.prints) do
        if line:find(banner, 1, true) then banners = banners + 1 else disabled[#disabled + 1] = line end
    end
    assertEqual(banners, 1, "one index banner, no refusal line")
    assertTrue(m.prints[1]:find("unknown command 'perf'", 1, true) ~= nil, m.prints[1])
    assertEqual(table.concat(disabled, "\n"), enabled)
end)

test("slash: the library-absent stub pins the library's disabled line", function()
    local NS = T.newAddon{ skip = T.loadAddon.libFiles }
    local Sl = NS.SlashCommands
    T.assertLibraryConstant(Sl.__disabledLineFormat, "LibKa0s-Slash-1.0", "DISABLED_LINE_FORMAT")
    assertEqual(Sl:DisabledLine(), T.newAddon().SlashCommands:DisabledLine())
end)

-- slash-commands-§1: the stub MUST NOT copy FormatRow. A degraded help row prints `cmd  desc`
-- plainly: two spaces, no gold command and no em dash.
-- red under: helpRow joining the row with " — " (the library's separator, hand-copied)
test("slash: the library-absent stub's help rows are plain `cmd  desc`, no em dash", function()
    local NS = T.newAddon{ skip = T.loadAddon.libFiles }
    local Sl = NS.SlashCommands
    local rows, landing = Sl:HelpRows(), Sl:LandingRows()
    assertEqual(#rows, #NS.COMMANDS)
    assertEqual(#landing, #NS.COMMANDS)
    for i, entry in ipairs(NS.COMMANDS) do
        local plain = "/pgfe " .. entry[1] .. "  " .. entry[2]
        assertEqual(landing[i], plain)
        assertEqual(rows[i], "  " .. plain)
        -- The joint after the verb, not the description: a description may carry its own dash.
        assertFalse(landing[i]:sub(#("/pgfe " .. entry[1]) + 1):find("^ \226\128\148 ") ~= nil, landing[i])
        assertFalse(landing[i]:find("|c", 1, true) ~= nil, landing[i])
    end
end)

test("slash: the library-absent stub still answers version and refuses enable honestly", function()
    local NS, _, m = T.bootAddon{ skip = T.loadAddon.libFiles }
    m.prints = {}
    NS.addon:OnSlashCommand("version")
    assertTrue(printed(m, "2.3.0"))
    NS.addon:OnSlashCommand("enable")
    assertTrue(printed(m, "unavailable"))
end)

-- PGE-46: the library-absent dispatcher runs every COMMANDS entry, so a feature verb must refuse on
-- its own while the `disabled` hold is taken, with the one disabled line, as the library's would.
test("slash: the library-absent stub refuses feature verbs while disabled (PGE-46)", function()
    local NS, _, m = T.bootAddon{ skip = T.loadAddon.libFiles }
    NS.Lifecycle:Hold(NS.HOLD_DISABLED)
    assertTrue(NS.IsStoodDown())
    local runs, clears = 0, 0
    local run, clear = NS.Apply.Run, NS.Apply.Clear
    NS.Apply.Run = function(...) runs = runs + 1; return run(...) end
    NS.Apply.Clear = function(...) clears = clears + 1; return clear(...) end
    local line = NS.SlashCommands:DisabledLine()
    NS.addon:OnSlashCommand("version")   -- the first slash prints the one missing-library notice
    for _, verb in ipairs({ "apply", "clear", "test", "skin" }) do
        m.prints = {}
        NS.addon:OnSlashCommand(verb)
        -- red under: a degraded feature verb running while the disabled hold is taken
        assertEqual(#m.prints, 1, verb .. ": " .. table.concat(m.prints, " | "))
        assertTrue(m.prints[1]:find(line, 1, true) ~= nil, verb .. ": " .. tostring(m.prints[1]))
    end
    assertEqual(runs, 0, "Apply.Run not called")
    assertEqual(clears, 0, "Apply.Clear not called")
    m.prints = {}
    NS.addon:OnSlashCommand("version")
    assertTrue(printed(m, "2.3.0"), "a live verb still answers")
    NS.Apply.Run, NS.Apply.Clear = run, clear
end)

-- C-25 (localization-§2): every player-facing line goes through NS.L. A swap "before loading" is
-- not reachable (tests/loader.lua builds NS, and locales/enUS.lua builds NS.L at load), and a swap
-- after load misses the strings built at load time. So the loader's afterFile hook wipes NS.L IN
-- PLACE right after locales/enUS.lua and gives it a sentinel __index: every later `local L = NS.L`
-- capture is the same table, and every key read answers "<<key>>".
local function sentinel(opts)
    opts = opts or {}
    opts.afterFile = function(path, NS)
        if path ~= "locales/enUS.lua" then return end
        for k in pairs(NS.L) do NS.L[k] = nil end
        setmetatable(NS.L, { __index = function(_, k) return "<<" .. tostring(k) .. ">>" end })
    end
    return opts
end

-- A localized line ENDS in the sentinel's close: a literal tail glued onto an already-localized
-- part (the "<cause>, so X is unavailable." family wraps the localized cause clause) would
-- otherwise still contain "<<".
local function localized(s) return type(s) == "string" and s:find(">>%s*$") ~= nil end

-- Run `fn`, then require it printed at least one line and that every line it printed is localized.
local function allLocalized(m, what, fn)
    m.prints = {}
    fn()
    assertTrue(#m.prints > 0, what .. ": printed nothing")
    for _, line in ipairs(m.prints) do
        assertTrue(localized(line), what .. ": a literal line: " .. line)
    end
end

-- red under: revert any site to a literal
test("slash: player-facing lines go through NS.L (LibKa0s absent, the stub paths)", function()
    local NS, _, m = T.bootAddon(sentinel{ skip = T.loadAddon.libFiles })
    local addon, H = NS.addon, NS.addon.Settings.Helpers
    assertTrue(localized(NS.LIBKA0S_MISSING), NS.LIBKA0S_MISSING)
    allLocalized(m, "/pgfe bogus", function() addon:OnSlashCommand("bogus") end)
    allLocalized(m, "help header", function() addon:OnSlashCommand("help") end)
    assertTrue(localized(NS.SlashCommands:HelpHeader()), "HelpHeader")
    allLocalized(m, "bare /pgfe reset", function() addon:OnSlashCommand("reset") end)
    allLocalized(m, "settings CLI", function() addon:OnSlashCommand("list") end)
    allLocalized(m, "settings panel", function() addon:OnSlashCommand("config") end)
    allLocalized(m, "launcher", function() NS.Launcher.Register() end)
    allLocalized(m, "debug logging on", function() NS.DebugLog:SetEnabled(true) end)
    allLocalized(m, "debug logging off", function() NS.DebugLog:SetEnabled(false) end)
    local cb = NS.DebugLog:ConsoleCheckbox()
    assertTrue(localized(cb.label), cb.label)
    assertTrue(localized(cb.tooltip), cb.tooltip)
    H.OpenOptionsPanel = nil
    allLocalized(m, "OpenSettings without the helper", function() addon:OpenSettings() end)
    NS.DebugLog = nil
    allLocalized(m, "/pgfe debug, no console", function() addon:OnSlashCommand("debug") end)
end)

-- With the library loaded, `/pgfe bogus` and the help header are the library's own lines, so only
-- the sites this addon still prints on that path are asserted.
-- red under: revert any site to a literal
test("slash: player-facing lines go through NS.L (LibKa0s present)", function()
    local NS, _, m = T.enableAddon(sentinel())
    local addon, H = NS.addon, NS.addon.Settings.Helpers
    allLocalized(m, "bare /pgfe reset", function() addon:OnSlashCommand("reset") end)
    local page = m.__subcategories["<<General>>"]
    assertTrue(page ~= nil, "the General page is registered under its localized name")
    -- The header Defaults carries the library's own Reset all settings words (options-ui-§12), so
    -- the host prints none of its own there.
    assertEqual(page.defaultsTooltip, H.ResetAllTooltip())
    H.OpenOptionsPanel = nil
    allLocalized(m, "OpenSettings without the helper", function() addon:OpenSettings() end)
    NS.DebugLog = nil
    allLocalized(m, "/pgfe debug, console not ready", function() addon:OnSlashCommand("debug") end)
end)

-- DC-11 of docs/debug-coverage/2026-12-30/ (debug-logging-§8): the refusals this addon decides itself.
test("debug: a verb refused by the addon itself writes one [Cmd] line with its reason", function()
    -- red under: a refusal said in chat only.
    local NS = T.enableAddon{}
    local function said(input)
        NS.DebugLog:Clear()
        NS.addon:OnSlashCommand(input)
        local out = {}
        for _, line in ipairs(NS.DebugLog.buffer) do out[#out + 1] = line:match("%[%a+%] .*$") end
        return table.concat(out, " / ")
    end
    NS.State.debug = true
    T.assertEqual(said("test maybe"), "[Cmd] refused test: unknown word 'maybe'")
    T.assertEqual(said("block"), "[Cmd] refused block: no name")
    T.assertEqual(said("unblock"), "[Cmd] refused unblock: no name")
    T.assertEqual(said("reset"), "[Cmd] refused reset: no setting path")
    T.assertEqual(said("blocklist"), "[Cmd] refused blocklist: the list is empty")
    local H = NS.addon.Settings.Helpers
    local open = H.OpenOptionsPanel
    H.OpenOptionsPanel = nil
    T.assertEqual(said("config"), "[Cmd] refused config: the settings panel is not available")
    H.OpenOptionsPanel = open
    NS.State.debug = false
    T.assertEqual(said("test maybe") .. said("block") .. said("reset"), "", "nothing with logging off")
end)
