-- tests/test_reset.lua — what "Reset all settings" and a page's Defaults reach (PGE-10).
--
-- The global reset IS a profile reset (options-ui-§12): only the active profile is reset, the
-- session-only rows are swept, and the minimap button, a per-installation display preference in
-- the global store, survives both resets (launcher-§3). The `enabled` latch is re-read after the
-- reset, so a profile reset while disabled comes back running.
--
-- The code reads correct today, so each case can only go red against the mutation it names.

local T = _G.PGFE_TEST
local test, assertEqual, assertTrue, assertFalse = T.test, T.assertEqual, T.assertTrue, T.assertFalse

local NAME = "PremadeGroupsFilterExtension"

-- red under: ResetProfile on every profile
test("reset: Reset all settings resets only the active profile", function()
    local NS = T.enableAddon()
    local db, H = NS.addon.db, NS.addon.Settings.Helpers
    db:SetProfile("Other")
    H.Set("filtersActive", false)
    db:SetProfile("Default")
    H.Set("filtersActive", false)
    H.RestoreAllDefaults()
    assertEqual(db:GetCurrentProfile(), "Default", "the current key survives")
    assertTrue(H.Get("filtersActive"), "the active profile is reset")
    local names = table.concat(db:GetProfiles(), ",")
    assertEqual(names, "Default,Other", "the profile list survives")
    db:SetProfile("Other")
    assertFalse(H.Get("filtersActive"), "the other profile keeps its value")
end)

-- Text typed into a settings box and not saved was typed under the profile that is gone (options-ui-§36).
test("reset: a profile switch, copy and reset each drop the boxes' unsaved text, before anything else", function()
    local NS = T.enableAddon()
    local db, H, order = NS.addon.db, NS.addon.Settings.Helpers, {}
    db:SetProfile("Other")
    local drop, hide = H.DropSaveDrafts, NS.HideSkinPicker
    H.DropSaveDrafts = function(rows)
        order[#order + 1] = rows == nil and "drop" or "some"
        return drop(rows)
    end
    NS.HideSkinPicker = function(...)
        order[#order + 1] = "reload"
        return hide(...)
    end
    db:SetProfile("Default")
    db:CopyProfile("Other")
    db:ResetProfile()
    -- red under: no DropSaveDrafts in reloadProfile (core/PGFE.lua), or one after its first step
    assertEqual(table.concat(order, ","), "drop,reload,drop,reload,drop,reload")
end)

-- red under: drop the sessionOnly sweep in RestoreAllDefaults
test("reset: Reset all settings sweeps the debug console off", function()
    local NS = T.enableAddon()
    local H = NS.addon.Settings.Helpers
    H.Set("state.debugConsole", true)
    assertTrue(H.Get("state.debugConsole"))
    H.RestoreAllDefaults()
    assertFalse(H.Get("state.debugConsole"))
    assertFalse(NS.DebugLog:IsShown())
end)

-- red under: drop resetExempt (the SchemaRuntime descriptor in settings/Schema.lua) AND make Settings.VetoedFromResetAll return only row.page == "profiles"
-- Two layers protect the row on this path: db:ResetProfile() leaves `global` alone and the walk
-- reaches only sessionOnly rows (Settings.VetoedFromResetAll), and resetExempt vetoes it inside the
-- bracket (libs/LibKa0s/Schema.lua:649). Red-proved: either mutation alone keeps this case green;
-- both together turn it red.
test("reset: Reset all settings leaves the minimap button hidden", function()
    local NS, _, m = T.enableAddon()
    local H = NS.addon.Settings.Helpers
    H.Set("global.minimap.shown", false)
    assertFalse(m.minimapButtons[NAME].shown)
    H.RestoreAllDefaults()
    assertTrue(NS.addon.db.global.minimap.hide, "hide stays true")
    assertFalse(H.Get("global.minimap.shown"))
    assertFalse(m.minimapButtons[NAME].shown, "the button stays hidden")
end)

-- red under: drop resetExempt on the minimap row (the SchemaRuntime descriptor in settings/Schema.lua)
-- The page Defaults path brackets its writes (bulkBegin), so resetExempt is its only layer.
test("reset: the General page's Defaults leaves the minimap button hidden", function()
    local NS, _, m = T.enableAddon()
    local H = NS.addon.Settings.Helpers
    H.Set("global.minimap.shown", false)
    H.Set("filtersActive", false)
    H.RestoreDefaults("general")
    assertTrue(H.Get("filtersActive"), "the other General rows reset: the Defaults path ran")
    assertTrue(NS.addon.db.global.minimap.hide, "hide stays true")
    assertFalse(m.minimapButtons[NAME].shown, "the button stays hidden")
end)

-- red under: drop the Lifecycle:Set in reloadProfile
test("reset: Reset all settings while disabled comes back enabled and running", function()
    local NS = T.enableAddon()
    local H = NS.addon.Settings.Helpers
    NS.addon:OnSlashCommand("disable")
    assertTrue(NS.Lifecycle:IsHeld(NS.HOLD_DISABLED))
    H.RestoreAllDefaults()
    assertTrue(NS.addon.db.profile.enabled)
    assertFalse(NS.Lifecycle:IsHeld(NS.HOLD_DISABLED), "the disabled hold is released")
    assertFalse(NS.IsStoodDown())
end)

-- PGE-41 (anti-pattern #47): the host's helper copy loop must not shadow the library's
-- O.RestoreAllDefaults with a hand-rolled reset. The library's runs the act inside one bracket and
-- closes with O.RefreshAllPanels(); the host's never refreshed the panels.
local function countRefreshes(H)
    local n, base = 0, H.RefreshAllPanels
    H.RefreshAllPanels = function(...) n = n + 1; return base(...) end
    return function() H.RefreshAllPanels = base; return n end
end

test("reset: Reset all settings is the library's RestoreAllDefaults, refreshing the panels once", function()
    local NS = T.enableAddon()
    local H = NS.addon.Settings.Helpers
    local done = countRefreshes(H)
    H.Set("filtersActive", false)
    H.RestoreAllDefaults()
    -- red under: restore Helpers.RestoreAllDefaults in settings/Schema.lua (the copy loop shadows the library's)
    assertEqual(done(), 1, "one structural refresh")
    assertTrue(H.Get("filtersActive"), "the profile was reset")
end)

test("reset: the Reset all popup's accept runs the library's reset", function()
    local NS, _, m = T.enableAddon()
    local H = NS.addon.Settings.Helpers
    NS.addon.Settings.EnsureResetPopup()
    local done = countRefreshes(H)
    H.Set("filtersActive", false)
    m.StaticPopupDialogs["PREMADEGROUPSFILTEREXTENSION_RESET_ALL"].OnAccept()
    -- red under: the popup calling the host's captured Helpers table rather than Settings.Helpers
    assertEqual(done(), 1, "one structural refresh")
    assertTrue(H.Get("filtersActive"), "the profile was reset")
end)

test("reset: a profile reset still logs its counted row line once", function()
    local NS = T.enableAddon()
    local H = NS.addon.Settings.Helpers
    NS.State.debug = true
    H.Set("filtersActive", false)
    NS.DebugLog:Clear()
    H.RestoreAllDefaults()
    local n = 0
    for _, line in ipairs(NS.DebugLog.buffer) do
        if line:find("reset profile 'Default' to defaults (", 1, true) then n = n + 1 end
    end
    -- red under: a resetProfile hook that resets the profile outside S.ResetCounted
    assertEqual(n, 1, "the handler's one counted line")
end)

-- options-ui-§2, *A host confirmation is refused in combat too* (LibKa0s v1.130.0, Options minor 41;
-- anti-pattern #132). The popup sits at DIALOG above the page's combat cover, so its accept can
-- arrive mid-pull. The press is the library's (the Reset all settings button and the header and
-- footer Defaults refuse at the control); the accept is the host's, and refuses through
-- O.RefuseInCombat. The slash verb is not the options surface and keeps the addon's own rule.
local POPUP = "PREMADEGROUPSFILTEREXTENSION_RESET_ALL"

test("reset: the popup's accept, opened from the settings, is refused in combat", function()
    local NS, _, m = T.enableAddon()
    local H = NS.addon.Settings.Helpers
    NS.addon.Settings.EnsureResetPopup()
    H.Set("filtersActive", false)
    m.inCombat = true
    m.prints = {}
    m.StaticPopupDialogs[POPUP].OnAccept(nil, nil)
    -- red under: an OnAccept with no refusal (the profile is reset mid-combat)
    assertFalse(H.Get("filtersActive"), "nothing was written")
    local reset, notice = 0, 0
    for _, line in ipairs(m.prints) do
        if line:find("all settings reset to defaults", 1, true) then reset = reset + 1 end
        if line:find("settings are locked during combat", 1, true) then notice = notice + 1 end
    end
    assertEqual(reset, 0, "no reset line")
    -- red under: the host's own combat sentence, or InCombatLockdown() with no notice
    assertEqual(notice, 1, "the library's one gray notice")
    m.StaticPopupDialogs[POPUP].OnAccept(nil, nil)
    notice = 0
    for _, line in ipairs(m.prints) do
        if line:find("settings are locked during combat", 1, true) then notice = notice + 1 end
    end
    assertEqual(notice, 1, "still one notice this combat")
    m.inCombat = false
    m.StaticPopupDialogs[POPUP].OnAccept(nil, nil)
    assertTrue(H.Get("filtersActive"), "out of combat the accept resets")
end)

test("reset: /pgfe resetall's popup keeps the slash rule and resets in combat", function()
    local NS, _, m = T.enableAddon()
    local H = NS.addon.Settings.Helpers
    H.Set("filtersActive", false)
    m.inCombat = true
    NS.addon:OnSlashCommand("resetall")
    local shown = m.popupsShown[#m.popupsShown]
    assertEqual(shown and shown[1], POPUP, "the slash verb raised the reset popup")
    assertEqual(type(NS.addon.Settings.RESET_FROM_SLASH), "string", "the slash marker exists")
    -- red under: the slash verb raising the popup with no data, so the accept reads as the settings'
    assertEqual(shown and shown[4], NS.addon.Settings.RESET_FROM_SLASH, "marked as the slash verb's")
    m.StaticPopupDialogs[POPUP].OnAccept(nil, shown[4])
    -- red under: an accept that refuses whatever opened it
    assertTrue(H.Get("filtersActive"), "the slash verb's reset ran in combat")
end)
