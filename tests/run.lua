#!/usr/bin/env lua
-- tests/run.lua
--
-- Headless test runner for Ka0s Premade Groups Filter Extension, on the shared LibKa0s test kit
-- (testing-§1). The registry, assertions, runner, `--list` renderer, sandboxed loader and TOC
-- reader come from tests/_kit/ and are never edited here. What stays is this addon's: the instance
-- factory (tests/loader.lua), the mock extender (tests/wow_mock.lua), the three lifecycle
-- factories below, the surface-parity source map and the ordered suite list.
--
-- Run from the repo root:
--   lua tests/run.lua          -- run all suites (non-zero exit on failure)
--   lua tests/run.lua --list   -- print docs/test-cases.md's body; run nothing

local Kit  = dofile("tests/_kit/framework.lua")
local mock = dofile("tests/wow_mock.lua")

local root      = "."
local loadAddon = dofile("tests/loader.lua")(root, mock)

-- THE THREE FACTORIES. Each returns (NS, env, mock) -- env and mock are the same table -- and each
-- takes the same `opts` table (tests/loader.lua: skip, mock, addonName, afterFile, and the mock
-- fields currentRegion, realmName, mapTable, specID, role, classFile, inCombat). Fresh per call.

-- Every file loaded; nothing run.
local function newAddon(opts)
    return loadAddon(opts)
end

-- ... plus OnInitialize (ADDON_LOADED): the db exists, migrations have run.
local function bootAddon(opts)
    local NS, env, m = newAddon(opts)
    NS.addon:OnInitialize()
    return NS, env, m
end

-- ... plus OnEnable (PLAYER_LOGIN): events registered, settings category and launcher registered,
-- and the latch taken from the stored `enabled` path.
--
-- AND THE SKIN LIBRARY'S LOGIN RETRY SETTLED. Since LibKa0s v1.78.0 the first RegisterOwner
-- (core/SkinSetup.lua) makes LibKa0s-Skin-1.0's EllesmereUI retry frame, registered for ADDON_LOADED
-- and PLAYER_LOGIN; the client fires PLAYER_LOGIN once, at this point, and the frame unregisters
-- both. Delivering it here puts the frame where every real session has it, so the stand-down
-- suites do not count the library's two events as this addon's (LootHistory's tests do the same).
local function settleSkinLogin(m)
    local skinLib = m.LibStub("LibKa0s-Skin-1.0", true)
    local retry = skinLib and skinLib.__euiEventFrame
    if retry and retry.__fire then retry:__fire("OnEvent", "PLAYER_LOGIN") end
end

local function enableAddon(opts)
    local NS, env, m = bootAddon(opts)
    settleSkinLogin(m)
    NS.addon:OnEnable()
    return NS, env, m
end

-- Where Kit.assertSurfaceParity's by-name form finds the LIVE half. Instances, not library tables,
-- because each stub mirrors what `lib:New(descriptor)` returned. One extra load, used for nothing
-- else and handed to no case.
local surfaceNS, surfaceMock = loadAddon()
Kit.setSurfaceSource{
    ["LibKa0s-DebugLog-1.0"]  = surfaceNS.DebugLog,
    ["LibKa0s-Slash-1.0"]     = surfaceNS.SlashCommands,
    ["LibKa0s-Options-1.0"]   = surfaceNS.addon.Settings.Helpers,
    ["LibKa0s-Launcher-1.0"]  = surfaceNS.Launcher,
    ["LibKa0s-Lifecycle-1.0"] = surfaceNS.Lifecycle,
    ["LibKa0s-Compat-1.0"]    = surfaceMock.LibStub("LibKa0s-Compat-1.0", true),
    ["LibKa0s-Schema-1.0"]    = surfaceMock.LibStub("LibKa0s-Schema-1.0", true),
}

-- The table every suite reaches as `local T = _G.PGFE_TEST`. Kit.expose merges `test` and the kit
-- assertions in beside these keys.
_G.PGFE_TEST = Kit.expose{
    newAddon    = newAddon,
    bootAddon   = bootAddon,
    enableAddon = enableAddon,
    settleSkinLogin = settleSkinLogin,   -- the client's one PLAYER_LOGIN, to the skin's retry frame
    loadAddon   = loadAddon,
    root        = root,
    LibStub     = surfaceMock.LibStub,
    -- The kit's secret-value simulator, for the paths a protected name reaches (tests/_kit/secrets.lua).
    secret            = Kit.secret,
    installSecretType = Kit.installSecretType,
}

-- The diagnostics-dump contract's consumer facts (debug-logging-§14): the kit's cases run through
-- THIS addon's dispatcher, on a fresh, fully enabled instance per case, and "disabled" goes through
-- the same write seam the Master controls checkbox and `/pgfe disable` use.
local diagNS
Kit.diagnostics = {
    brand       = "Ka0s Premade Groups Filter Extension",
    dispatch    = function(line) diagNS.addon:OnSlashCommand(line) end,
    console     = function() return diagNS.DebugLog end,
    setDebug    = function(on) diagNS.State.debug = on and true or false end,
    setDisabled = function(off) diagNS.addon.Settings.Helpers.Set("enabled", not off) end,
    reset       = function() diagNS = enableAddon() end,
}

-- The typed-value gate's consumer facts (skinning-§1, kit revision 50).
Kit.skinValues = {}
-- The skin-switch test's: tests/skin_surfaces.lua declares what this addon paints (skinning-§1).
Kit.skinSwitch = dofile("tests/skin_surfaces.lua")(enableAddon)

-- Order is stable. Kit.assertSuiteInventory (called by Kit.run) fails the run in both directions:
-- a name here with no file, and a test_*.lua on disk (tests/ or tests/_kit/) with no name here.
Kit.run{
    dir    = "tests/",
    suites = {
        "test_harness",
        "test_surface_parity",
        "test_setup",
        "test_slash",
        "test_disabled",
        "test_regions",
        "test_targeting",
        "test_season",
        "test_expression",
        "test_filters",
        "test_presets",
        "test_envinject",
        "test_blocklist",
        "test_save_boxes",
        "test_regiontags",
        "test_bridge",
        "test_apply",
        "test_panel",
        "test_panel_layout",
        "test_window_titles",
        "test_layers",
        "test_settings_layout",
        "test_skinsetup",
        "test_launcher_skin_entry",
        "test_skin",
        "test_titlebar",
        "test_tooltips",
        "test_menu_selected",
        "test_skin_picker",
        "test_skin_eui",
        "test_skin_outline",
        "test_skin_verb",
        "test_testmode",
        "test_fade",
        "test_sample_names",
        "test_reset",
        "test_diagnostics",
        "test_glyphs",
        "test_vendor_sync",
        { name = "test_eol",                  dir = "tests/_kit/" },   -- line-endings-§7
        { name = "test_prose",                dir = "tests/_kit/" },   -- localization-§5
        { name = "test_layout_cap",           dir = "tests/_kit/" },   -- layout-§1
        { name = "test_diagnostics_contract", dir = "tests/_kit/" },   -- debug-logging-§14
        { name = "test_lizard_sighted",       dir = "tests/_kit/" },   -- automated-tests-§3
        { name = "test_skin_values",          dir = "tests/_kit/" },   -- skinning-§1
        { name = "test_skin_switch",          dir = "tests/_kit/" },   -- skinning-§1
        { name = "test_client_globals", dir = "tests/_kit/" },   -- clients-§6
        { name = "test_toc_paths",            dir = "tests/_kit/" },   -- toc-file-§5
        { name = "test_foreverdb_loads",      dir = "tests/_kit/" },   -- performance-§14
    },
}
