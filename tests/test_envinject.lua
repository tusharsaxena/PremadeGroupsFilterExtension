-- tests/test_envinject.lua — NS.EnvInject, the post-hook body on PGF's PutPremadeRegionInfo
-- (docs/superpowers/plans/2026-10-09-m-plus-v0.1.md, Task 6). The hook is reached only through
-- PGF's own function, which tests/wow_mock.lua's hooksecurefunc genuinely wraps.

local T = _G.PGFE_TEST
local test, assertEqual, assertTrue, assertFalse, assertNil =
    T.test, T.assertEqual, T.assertTrue, T.assertFalse, T.assertNil

local function runHook(m, env, leader) m.pgf.PGF.PutPremadeRegionInfo(env, leader); return env end

test("envinject: the module publishes its namespace table", function()
    local NS = T.newAddon()
    assertEqual(type(NS.EnvInject), "table")
end)

test("envinject: keywords follow PGF's formula", function()
    local NS, _, m = T.bootAddon()
    local s, cr = NS.EnvInject.PlayerKeywords(253, "DAMAGER", "HUNTER", m.pgf.PGF.C.SPECIALIZATIONS)
    assertEqual(s, "beastmastery_hunters"); assertEqual(cr, "dps_hunters")
    s, cr = NS.EnvInject.PlayerKeywords(262, "HEALER", "SHAMAN", m.pgf.PGF.C.SPECIALIZATIONS)
    assertEqual(s, "elemental_shamans"); assertEqual(cr, "heal_shamans")
end)

test("envinject: unknown spec / role / missing table → nil keywords, no error", function()
    local NS = T.bootAddon()
    local s, cr = NS.EnvInject.PlayerKeywords(nil, nil, nil, nil)
    assertNil(s); assertNil(cr)
    s, cr = NS.EnvInject.PlayerKeywords(999, "DAMAGER", "HUNTER", {})
    assertNil(s); assertEqual(cr, "dps_hunters")
end)

test("envinject: samespec / sameclassrole from env counts", function()
    local _, _, m = T.enableAddon{ specID = 253, role = "DAMAGER", classFile = "HUNTER" }
    local env = runHook(m, { beastmastery_hunters = 1, dps_hunters = 2 }, "Bob-Frostmourne")
    assertEqual(env.pgfe_samespec, 1); assertEqual(env.pgfe_sameclassrole, 2)
    assertTrue(env.pgfe_on)
    env = runHook(m, {}, "Bob-Frostmourne")
    assertEqual(env.pgfe_samespec, 0); assertEqual(env.pgfe_sameclassrole, 0)
end)

-- Review F-002 / audit PGE-01: the spec read goes through NS.Compat, so a client without the
-- deprecated globals still answers through C_SpecializationInfo.
test("envinject: the spec is read through Compat when the deprecated globals are gone", function()
    local _, _, m = T.enableAddon{ specID = 253, role = "DAMAGER", classFile = "HUNTER" }
    m.GetSpecialization = nil; m.GetSpecializationInfo = nil
    m.fireEvent("ACTIVE_PLAYER_SPECIALIZATION_CHANGED")
    -- red under: read GetSpecialization/GetSpecializationInfo directly in EnvInject.RefreshPlayer
    local env = runHook(m, { beastmastery_hunters = 1, dps_hunters = 2 }, "Bob")
    assertEqual(env.pgfe_samespec, 1); assertEqual(env.pgfe_sameclassrole, 2)
end)

test("envinject: spec change is picked up without re-apply", function()
    local _, _, m = T.enableAddon{ specID = 253, role = "DAMAGER", classFile = "HUNTER" }
    m.specID = 262; m.role = "DAMAGER"; m.classFile = "SHAMAN"
    m.fireEvent("ACTIVE_PLAYER_SPECIALIZATION_CHANGED")
    local env = runHook(m, { elemental_shamans = 1, dps_shamans = 1 }, "Bob")
    assertEqual(env.pgfe_samespec, 1)
end)

test("envinject: PLAYER_SPECIALIZATION_CHANGED refreshes for the player only", function()
    local _, _, m = T.enableAddon{ specID = 253, role = "DAMAGER", classFile = "HUNTER" }
    m.specID = 262; m.classFile = "SHAMAN"
    m.fireEvent("PLAYER_SPECIALIZATION_CHANGED", "party1")
    local env = runHook(m, { beastmastery_hunters = 1, elemental_shamans = 1 }, "Bob")
    assertEqual(env.pgfe_samespec, 1, "still the cached hunter keyword")
    m.fireEvent("PLAYER_SPECIALIZATION_CHANGED", "player")
    env = runHook(m, { beastmastery_hunters = 0, elemental_shamans = 2 }, "Bob")
    assertEqual(env.pgfe_samespec, 2)
end)

-- PGF's own PutPremadeRegionInfo (Plugins/PremadeRegions.lua:25-46) resets every region key to
-- false and fills them from PremadeRegions when it is loaded; this addon fills them itself only
-- when it is not. Frostmourne is an OCE realm in this addon's map, so `oce` staying false below
-- proves the addon's own lookup did not run over PremadeRegions' answer.
test("envinject: regions injected only without PremadeRegions", function()
    local _, _, m = T.enableAddon{}
    m.currentRegion = 1
    local env = runHook(m, {}, "Bob-Frostmourne")
    assertEqual(env.region, "oce"); assertTrue(env.oce); assertFalse(env.chi); assertFalse(env.eng)
    m.PremadeRegions = { GetRegion = function() return "la" end }
    env = runHook(m, {}, "Bob-Frostmourne")
    assertEqual(env.region, "la"); assertTrue(env.la); assertFalse(env.oce)
end)

test("envinject: stood down → hook is a no-op", function()
    local NS, _, m = T.enableAddon{}
    NS.addon:OnSlashCommand("disable")
    assertTrue(NS.IsStoodDown())
    local env = runHook(m, { beastmastery_hunters = 1 }, "Bob-Frostmourne")
    -- red under: drop the IsStoodDown return in EnvInject.Apply
    assertNil(env.pgfe_on)
    assertNil(env.pgfe_samespec); assertNil(env.pgfe_sameclassrole)
    assertNil(env.region); assertFalse(env.oce)
end)

test("envinject: the block's guard is off while Enable the extension's filters is off", function()
    local NS, _, m = T.enableAddon{}
    local env = runHook(m, {}, "Leader-Barthilas")
    assertTrue(env.pgfe_on)
    NS.Filters.SetActive(false)
    env = runHook(m, {}, "Leader-Barthilas")
    -- red under: env.pgfe_on = true unconditionally in EnvInject.Apply
    assertFalse(env.pgfe_on)
end)

-- Review C-10 / #7: the install result is stored so Diagnostics can report it.
test("envinject: the env hook's install result is stored", function()
    local NS = T.newAddon()
    -- red under: drop the store at the InstallEnvHook call in modules/EnvInject.lua
    assertTrue(NS.EnvInject.hooked == true)
end)

-- A truthy, non-function PutPremadeRegionInfo passes Check() but InstallEnvHook refuses it; the
-- not-installed debug line must degrade, not raise at file load.
test("envinject: a non-function PutPremadeRegionInfo leaves the hook off without raising", function()
    -- red under: tostring(select(2, NS.Bridge.Check())) at the not-installed debug line
    local NS = T.newAddon{ mock = function(mock) mock.pgf.PGF.PutPremadeRegionInfo = true end }
    assertFalse(NS.EnvInject.hooked)
end)

-- Review C-32: without PremadeRegions, a protected leader name leaves every region key false.
test("envinject: a protected leader name injects no region", function()
    local NS, _, m = T.enableAddon{}
    m.currentRegion = 1; m.PremadeRegions = nil
    NS.IsConcatSafe = function() return false end
    local env = runHook(m, {}, "Bob-Frostmourne")
    -- red under: drop the IsConcatSafe clause in Regions.GetRegion
    assertNil(env.region)
    for _, k in ipairs(NS.Regions.ALL_KEYS) do assertFalse(env[k], k) end
end)

-- TS-1 of docs/test-sim/2026-12-30/: the same through the kit's secret and the library's own probe.
test("envinject: a secret leader name injects no region and is never blocked, and nothing raises", function()
    -- red under: drop the IsConcatSafe clause in Regions.GetRegion (:match raises on the secret).
    local NS, _, m = T.enableAddon{}
    m.currentRegion = 1; m.PremadeRegions = nil
    assertTrue(NS.Blocklist.Add("Bob-Frostmourne"), "the same name is on the list")
    local restore = T.installSecretType(m)
    local ok, err = pcall(function()
        local env = runHook(m, {}, T.secret("Bob-Frostmourne"))
        assertNil(env.region)
        for _, k in ipairs(NS.Regions.ALL_KEYS) do assertFalse(env[k], k) end
        assertEqual(env.pgfe_blocked, false)
        assertTrue(env.pgfe_on, "the rest of the env is still written")
    end)
    restore()
    if not ok then error(err, 0) end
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

test("envinject: a spec refresh logs the keywords once, and again only when they change", function()
    local NS, _, m = T.enableAddon{ specID = 253, role = "DAMAGER", classFile = "HUNTER" }
    NS.State.debug = true
    NS.DebugLog:Clear()
    NS.EnvInject.RefreshPlayer(); NS.EnvInject.RefreshPlayer()
    -- red under: drop the DebugChanged line in EnvInject.RefreshPlayer
    assertEqual(logged(NS, "[Env] spec=beastmastery_hunters classRole=dps_hunters"), 1)
    m.specID = 262; m.classFile = "SHAMAN"
    NS.EnvInject.RefreshPlayer()
    assertEqual(logged(NS, "[Env] spec=elemental_shamans classRole=dps_shamans"), 1)
    assertEqual(logged(NS, "[Env] spec="), 2)
end)

-- DC-1 of docs/debug-coverage/2026-12-30/ (debug-logging-§4). `tostring` is counted where an addon file
-- calls it, through the environment its chunks read.
test("debug: with logging off the spec, Apply, blocklist and profile lines build and count nothing", function()
    -- red under: tostring() in the arguments of any of the five calls, or Blocklist.Count() ahead of the
    -- debug check.
    local NS, _, m = T.enableAddon{ specID = 253, role = "DAMAGER", classFile = "HUNTER" }
    m.mapTable = { 586 }
    m.mapUIInfo[586] = { name = "D586", mapID = 586 }
    NS.Filters.Get().smartKeyLevel = false
    local FILES = { ["modules/EnvInject.lua"] = true, ["modules/Apply.lua"] = true,
        ["modules/Blocklist.lua"] = true, ["core/PGFE.lua"] = true }
    local built, counted = {}, 0
    local realCount = NS.Blocklist.Count
    NS.Blocklist.Count = function(...) counted = counted + 1; return realCount(...) end
    rawset(m, "tostring", function(v)
        local at = debug.getinfo(2, "Sl")
        local file = at.source:gsub("^@", ""):gsub("^%./", "")
        if FILES[file] then built[#built + 1] = file .. ":" .. at.currentline end
        return tostring(v)
    end)
    local function play()
        for _ = 1, 100 do NS.EnvInject.RefreshPlayer() end
        assertTrue((NS.Apply.Run{}), "an Apply that writes")
        m.inCombat = true; NS.Apply.Run{}; m.inCombat = false
        local refresh = m.pgf.dialog.RefreshButton
        m.pgf.dialog.RefreshButton = nil; NS.Apply.Run{}; m.pgf.dialog.RefreshButton = refresh
        NS.Blocklist.Add("Samplebob-Samplerealm"); NS.Blocklist.Remove("Samplebob-Samplerealm")
        NS.addon.db:SetProfile("Alt"); NS.addon.db:SetProfile("Default")
    end
    NS.State.debug = false
    play()
    assertEqual(table.concat(built, " "), "", "no text is built while logging is off")
    assertEqual(counted, 0, "the blocklist is not counted while logging is off")
    assertEqual(#NS.DebugLog.buffer, 0, "no line is written while logging is off")
    NS.State.debug = true
    play()
    -- The lines read as before.
    assertEqual(logged(NS, "[Env] spec=beastmastery_hunters classRole=dps_hunters"), 1)
    assertEqual(logged(NS, "[Apply] refused: MSG_NO_PGF (missing Dialog.RefreshButton)"), 1)
    assertEqual(logged(NS, "[Blocklist] blocked Samplebob-Samplerealm (1 listed)"), 1)
    assertEqual(logged(NS, "[Blocklist] unblocked Samplebob-Samplerealm (0 listed)"), 1)
    assertEqual(logged(NS, "[Profile] switched to 'Alt'"), 1)
end)

-- DC-7 of docs/debug-coverage/2026-12-30/ (debug-logging-§9, events-frames-taint-§8).
test("debug: a leader name the client protects writes one line however many results carry it", function()
    -- red under: no line, a line per result, or a probe of the name while logging is off.
    local NS, _, m = T.enableAddon{}
    local LINE = "[Env] a leader's name could not be read: no region, never blocked"
    local restore = T.installSecretType(m)
    local ok, err = pcall(function()
        local probes, real = 0, NS.IsConcatSafe
        NS.IsConcatSafe = function(v) probes = probes + 1; return real(v) end
        NS.State.debug = false
        runHook(m, {}, T.secret("Samplebob-Samplerealm"))
        assertEqual(#NS.DebugLog.buffer, 0, "nothing with logging off")
        local off = probes
        NS.State.debug = true
        NS.DebugLog:Clear()
        probes = 0
        runHook(m, {}, T.secret("Samplebob-Samplerealm"))
        assertEqual(probes, off + 1, "the line's own probe runs only while logging is on")
        for _ = 1, 100 do runHook(m, {}, T.secret("Samplebob-Samplerealm")) end
        for _ = 1, 100 do runHook(m, {}, "Mockamy-Samplerealm") end
        runHook(m, {}, nil)
        assertEqual(logged(NS, LINE), 1)
        assertEqual(#NS.DebugLog.buffer, 1, "a readable name writes nothing")
    end)
    restore()
    if not ok then error(err, 0) end
end)
