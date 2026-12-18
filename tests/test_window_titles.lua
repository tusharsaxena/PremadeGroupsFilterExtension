-- tests/test_window_titles.lua — every window title bar reads the addon's name without the brand
-- word (WT-PGFE, Ka0sAddonsCommonTasks docs/2026-12-18-WINDOW_TITLES, owner ruling 2026-12-18): the
-- attached panel and the debug console take NS.BRAND_SHORT, while NS.BRAND keeps "Ka0s" for the uses
-- listed beside other addons (settings, launcher, skin owner label, diagnostics markers).

local T = _G.PGFE_TEST
local test, assertEqual, assertTrue = T.test, T.assertEqual, T.assertTrue

test("window titles: the short name is the brand without Ka0s", function()
    local NS = T.newAddon()
    assertEqual(NS.BRAND_SHORT, "Premade Groups Filter Extension")
    assertEqual(NS.BRAND, "Ka0s " .. tostring(NS.BRAND_SHORT), "the brand stays the short name with Ka0s")
end)

test("window titles: the attached panel reads the bare name", function()
    -- red under: locales/enUS.lua's `L.PANEL_TITLE = NS.BRAND`
    local NS = T.enableAddon{}
    local f = NS.Panel.Create(); NS.Panel.Refresh()
    assertEqual(f.__title, "Premade Groups Filter Extension")
end)

test("window titles: the debug console reads the bare name", function()
    -- red under: core/DebugLogSetup.lua's `title = BRAND`
    local NS = T.enableAddon()
    NS.DebugLog:Show()
    local f = NS.DebugLog._frameForTest
    assertTrue(f ~= nil, "the console was built")
    assertEqual(f.titleText, "Premade Groups Filter Extension \226\128\148 Debug")
    NS.DebugLog:Hide()
end)
