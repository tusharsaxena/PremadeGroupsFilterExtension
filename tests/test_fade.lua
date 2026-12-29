-- tests/test_fade.lua — the window fade (LibKa0s#98, FF-2 of Ka0sAddonsCommonTasks
-- docs/2026-12-15-FADE_AND_FOLDED_MARKER/, calls C1-C5 and C8): the General > Window tab's three
-- fade rows (window.fade, window.fadeIn, window.fadeOut) and Tool window scale (window.toolScale,
-- LibKa0s#167), the config this addon registers with
-- LibKa0s-Widgets-1.0's fader, and the filter panel, the one window the addon builds, shown and
-- hidden through it, docked under Premade Groups Filter's dialog and alone in the test mode.
-- The test mode's own paths with the fades live (combat, the skin picker, PGF's dialog while the
-- mode is on, the collapsed panel) are pinned by TS-1 to TS-4 of docs/test-sim/2026-12-16/.
--
-- The kit runs every fade instantly (LIBKA0S_FADE_MODE = "instant", kit revision 76), so the end
-- states need nothing; the ramp cases switch the library to "live" and step it (W.FadeStep), and
-- every one puts the mode back with W.FadeMode(nil).

local T = _G.PGFE_TEST
local test, assertEqual, assertTrue, assertFalse, assertNil =
    T.test, T.assertEqual, T.assertTrue, T.assertFalse, T.assertNil

local OWNER = "PremadeGroupsFilterExtension"

local function widgets(m) return m.LibStub("LibKa0s-Widgets-1.0") end

--- Enabled, the first-run picker closed, PGF's dialog showing the panel (docked).
local function docked()
    local NS, _, m = T.enableAddon()
    NS.addon.Settings.Helpers.HideSkinPicker()
    m.pgf.dialog.shown = true
    NS.Panel.UpdateVisibility()
    return NS, m, widgets(m)
end

--- Run `fn` with the library's fades live, the mode put back however `fn` ends.
local function live(W, fn)
    W.FadeMode("live")
    local ok, err = pcall(fn)
    W.FadeFinish()
    W.FadeMode(nil)
    if not ok then error(err, 0) end
end

local function rowIndex(NS, pred)
    for i, row in ipairs(NS.addon.Settings.Schema) do
        if pred(row) then return i end
    end
    return nil
end

-- ── the Window tab ───────────────────────────────────────────────────────────────────────────────

test("fade: General > Window carries the library's three rows, defaults on, 0.2 s and 0.2 s (C1, C2)", function()
    -- red under: no O.FadeRows splice in settings/Panel.lua (no window.* rows in the schema).
    local NS = T.enableAddon()
    local H = NS.addon.Settings.Helpers
    local want = { ["window.fade"] = true, ["window.fadeIn"] = 0.2, ["window.fadeOut"] = 0.2 }
    for path, default in pairs(want) do
        local row = H.FindSchema(path)
        assertTrue(row ~= nil, path .. " is a schema row")
        assertEqual(row.page, "general", path .. " is on the General page")
        assertEqual(row.group, "Window", path .. " is on the Window tab")
        assertEqual(row.section, "general", path .. " carries the host's section")
        assertEqual(row.default, default, path .. "'s default")
        assertEqual(H.Get(path), default, path .. " reads its default on a fresh profile")
    end
    local fadeIn = H.FindSchema("window.fadeIn")
    assertEqual(fadeIn.min, 0); assertEqual(fadeIn.max, 1); assertEqual(fadeIn.step, 0.05)
    assertEqual(NS.C.PROFILE.window.fade, true, "defaults/Profile.lua states the defaults")
    assertEqual(NS.C.PROFILE.window.fadeIn, 0.2)
    assertEqual(NS.C.PROFILE.window.fadeOut, 0.2)
end)

-- LibKa0s#167 (v1.148.0): FadeRows' opt-in fourth row.
test("window tab: Tool window scale is the fourth row, 0.5 to 2, default 1", function()
    -- red under: FadeRows without `toolScale` (three rows), or no `window.toolScale` default.
    local NS, _, m = T.enableAddon()
    local W, H = widgets(m), NS.addon.Settings.Helpers
    local rows = {}
    for _, r in ipairs(NS.addon.Settings.Schema) do
        if r.group == "Window" then rows[#rows + 1] = r end
    end
    assertEqual(#rows, 4)
    local row = rows[4]
    assertEqual(row.path, "window.toolScale"); assertEqual(row.type, "number")
    assertEqual(row.label, "Tool window scale"); assertEqual(row.section, "general")
    assertEqual(row.default, 1); assertEqual(row.min, 0.5); assertEqual(row.max, 2); assertEqual(row.step, 0.05)
    assertNil(row.disabledIf, "the fade switch does not dim it")
    assertEqual(NS.C.PROFILE.window.toolScale, 1, "defaults/Profile.lua states the default")
    assertEqual(H.Get("window.toolScale"), 1)
    assertEqual(W.ToolScale(OWNER), 1)
    H.Set("window.toolScale", 1.5)
    assertEqual(W.ToolScale(OWNER), 1.5, "the fade source answers it")
end)

test("window tab: a new Tool window scale reaches the open debug console at once", function()
    -- red under: a host onChange put over the library's (the console keeps its size until reopened).
    local NS = T.enableAddon()
    local H = NS.addon.Settings.Helpers
    NS.DebugLog:Show()
    local f = NS.DebugLog._frameForTest
    assertTrue(f ~= nil and f:IsShown(), "the console is open")
    local got = {}
    f.SetScale = function(_, s) got[#got + 1] = s end
    f.GetScale = function() return got[#got] or 1 end
    H.Set("window.toolScale", 1.5)
    H.Set("window.toolScale", 1)
    assertEqual(#got, 2, "resized on each write, while open")
    assertEqual(got[1], 1.5, "the new scale"); assertEqual(got[2], 1, "and back")
end)

-- R2-PG (LibKa0s#179, v1.149.0): the tooltip is composed from the windows settings/Panel.lua names. This
-- addon opens three of the library's seven, and its Master controls hold no Master scale row.
test("window tab: Tool window scale's tooltip names this addon's own tool windows, no Master scale", function()
    -- red under: `toolScale = true` (no window named), a window this addon cannot open named, one it
    -- opens left out, masterScale passed, or a `tooltip` that is not the library's `desc`.
    local NS = T.enableAddon()
    local row = NS.addon.Settings.Helpers.FindSchema("window.toolScale")
    local tip = row.tooltip
    assertEqual(tip, row.desc)
    for word, here in pairs({ ["debug console"] = true, copy = true, ["skin picker"] = true, export = false,
        simulator = false, performance = false, icon = false, ["Master scale"] = false }) do
        assertEqual(tip:find(word, 1, true) ~= nil, here, word .. ": " .. tip)
    end
    assertNil(rowIndex(NS, function(r) return r.label == "Master scale" end), "no Master scale row to name")
    assertEqual(tip, "Scales this addon's debug console, copy and skin picker windows.")
end)

-- LibKa0s#168 (v1.148.0): the library adds "Default: <value>." to a composed row's tooltip at the hover.
test("window tab: a composed row's tooltip says its default once", function()
    -- red under: a row rebuilt without the library's stamp, or words that already say the default.
    local NS, _, m = T.enableAddon()
    local H = NS.addon.Settings.Helpers
    local ctx, tip = H.__panelFor("general"), m.GameTooltip
    for path, want in pairs({ ["window.fadeIn"] = "Default: 0.2 seconds.", ["window.toolScale"] = "Default: 1." }) do
        local widget, body = H.RenderField(ctx, H.FindSchema(path), H.EnsureScroll(ctx)), ""
        local saved = rawget(tip, "AddLine")
        tip.AddLine = function(_, text) body = body .. tostring(text) end
        widget:__fire("OnEnter")
        tip.AddLine = saved
        local _, n = body:gsub("Default: ", "")
        assertEqual(n, 1, path .. ": " .. body)
        assertTrue(body:find(want, 1, true) ~= nil, path .. ": " .. body)
    end
end)

test("fade: the Window tab sits after Region tags and before Skin (options-ui, standard v2.133.0)", function()
    -- red under: the window rows added after SKIN_ROWS (the tab would follow Skin) or before the
    -- Region tags rows.
    local NS = T.enableAddon()
    local L = NS.L
    local lastRegion = 0
    for i, row in ipairs(NS.addon.Settings.Schema) do
        if row.group == L["Region tags"] then lastRegion = i end
    end
    local firstWindow = rowIndex(NS, function(r) return r.group == "Window" end)
    local firstSkin = rowIndex(NS, function(r) return r.group == "Appearance" end)
    assertTrue(firstWindow ~= nil and lastRegion > 0 and firstSkin ~= nil, "all three tabs have rows")
    assertTrue(lastRegion < firstWindow, "Window follows Region tags")
    assertTrue(firstWindow < firstSkin, "Window comes before Skin")
end)

test("fade: the library reads this addon's config from the active profile, live (W.RegisterFade)", function()
    -- red under: no NS.RegisterFade in OnInitialize (FadeConfig answers the library defaults and
    -- ignores the profile).
    local NS, _, m = T.enableAddon()
    local W, H = widgets(m), NS.addon.Settings.Helpers
    H.Set("window.fadeIn", 0.5)
    H.Set("window.fadeOut", 0.35)
    local on, fin, fout = W.FadeConfig(OWNER)
    assertTrue(on, "on by default")
    assertEqual(fin, 0.5, "the fade-in duration the profile holds")
    assertEqual(fout, 0.35, "the fade-out duration the profile holds")
    H.Set("window.fade", false)
    assertFalse((W.FadeConfig(OWNER)), "the switch reaches the library at once")
end)

-- ── the docked panel ─────────────────────────────────────────────────────────────────────────────

test("fade: the docked panel shows through the fader and rests at full alpha", function()
    -- red under: Panel.UpdateVisibility's plain f:SetShown (no fader on the panel).
    local NS, _, W = docked()
    local f = NS.Panel.frame
    assertTrue(f:IsShown(), "the panel shows under the dialog")
    assertTrue(W.FaderOf(f) ~= nil, "it went through the fader")
    assertEqual(W.FaderOf(f):Alpha(), 1, "at its resting alpha")
    assertEqual(W.FadeIsFading(f), nil, "no fade left running (the kit's instant mode)")
end)

test("fade: the docked panel fades in and out with the profile's durations", function()
    -- red under: a plain SetShown in UpdateVisibility (the frame pops in and hides at once, never
    -- fading), or Panel.IsShown reading frame:IsShown (true through the fade-out).
    local NS, m, W = docked()
    local f = NS.Panel.frame
    m.pgf.dialog.activeId = "c3f0"; NS.Panel.UpdateVisibility()
    assertFalse(f:IsShown(), "hidden off the Dungeons category")
    live(W, function()
        m.pgf.dialog.activeId = "c2f4"; NS.Panel.UpdateVisibility()
        assertTrue(f:IsShown(), "shown at once")
        assertEqual(W.FadeIsFading(f), "in", "fading in")
        assertEqual(W.FaderOf(f):Alpha(), 0, "from nothing")
        W.FadeStep(0.1)
        local mid = W.FaderOf(f):Alpha()
        assertTrue(mid > 0 and mid < 1, "half way in after 0.1 s of 0.2 s")
        W.FadeStep(0.15)
        assertEqual(W.FadeIsFading(f), nil, "the fade-in ended")
        assertEqual(W.FaderOf(f):Alpha(), 1, "at full alpha")
        m.pgf.dialog.activeId = "c3f0"; NS.Panel.UpdateVisibility()
        assertEqual(W.FadeIsFading(f), "out", "fading out")
        assertTrue(f:IsShown(), "still drawn while it fades")
        assertFalse(NS.Panel.IsShown(), "but logically hidden from the first step (C5)")
        W.FadeStep(0.25)
        assertFalse(f:IsShown(), "hidden once the fade-out ends")
        assertEqual(W.FaderOf(f):Alpha(), 1, "its resting alpha put back for the next show")
    end)
end)

test("fade: a show during the panel's fade-out reverses it and never hides the frame (C5)", function()
    -- red under: a plain f:SetShown(true) in UpdateVisibility (invisible to the fader, whose
    -- fade-out still ends in a real Hide).
    local NS, m, W = docked()
    local f = NS.Panel.frame
    live(W, function()
        m.pgf.dialog.activeId = "c3f0"; NS.Panel.UpdateVisibility()
        W.FadeStep(0.1)
        m.pgf.dialog.activeId = "c2f4"; NS.Panel.UpdateVisibility()
        assertEqual(W.FadeIsFading(f), "in", "the fade-out turned round")
        W.FadeStep(0.5)
        assertTrue(f:IsShown(), "still shown")
        assertEqual(W.FaderOf(f):Alpha(), 1, "back at full alpha")
        assertTrue(NS.Panel.IsShown())
    end)
end)

test("fade: 0 s or the switch off makes the panel's show and hide instant", function()
    -- red under: the panel's fader registered for another owner (the profile's 0 s and off would
    -- not reach it; the library defaults would fade it).
    local NS, m, W = docked()
    local f, H = NS.Panel.frame, NS.addon.Settings.Helpers
    live(W, function()
        H.Set("window.fadeOut", 0)
        m.pgf.dialog.activeId = "c3f0"; NS.Panel.UpdateVisibility()
        assertFalse(f:IsShown(), "0 s out hides at once")
        H.Set("window.fadeOut", 0.2)
        H.Set("window.fade", false)
        m.pgf.dialog.activeId = "c2f4"; NS.Panel.UpdateVisibility()
        assertTrue(f:IsShown(), "shown")
        assertEqual(W.FadeIsFading(f), nil, "with the switch off, no fade")
        assertEqual(W.FaderOf(f):Alpha(), 1)
    end)
end)

-- ── the panel alone (test mode) ──────────────────────────────────────────────────────────────────

test("fade: the test mode's panel fades in alone and fades out still alone, docking once hidden", function()
    -- red under: UpdateVisibility docking before the hide (the panel would vanish under PGF's hidden
    -- dialog instead of fading out where it stood), or no OnHide dock (it would stay on UIParent).
    local NS, m, W = docked()
    local f = NS.Panel.frame
    m.pgf.dialog.shown = false; NS.Panel.UpdateVisibility()
    assertFalse(f:IsShown(), "nothing with the dialog closed")
    live(W, function()
        NS.SchemaRuntime.Set("state.testMode", true)
        assertTrue(f:IsShown() and f.alone, "alone")
        assertEqual(W.FadeIsFading(f), "in", "fading in")
        W.FadeStep(0.25)
        assertEqual(W.FaderOf(f):Alpha(), 1)
        NS.SchemaRuntime.Set("state.testMode", false)
        assertEqual(W.FadeIsFading(f), "out", "fading out")
        assertTrue(f.alone and f:GetParent() == m.UIParent, "where it stood, not docked mid-fade")
        W.FadeStep(0.25)
        assertFalse(f:IsShown(), "hidden")
        -- The client runs the frame's OnHide on the real Hide; the mock's Hide does not.
        f:__fire("OnHide")
        assertFalse(f.alone, "docked again once hidden")
        assertTrue(f:GetParent() == m.PremadeGroupsFilterDialog, "under PGF's dialog")
    end)
end)

test("fade: turning the test mode off and on again mid-fade keeps the panel up, alone", function()
    -- red under: the OnHide dock or UpdateVisibility docking a panel that is still logically wanted
    -- alone (a double toggle would leave it docked under a hidden dialog).
    local NS, m, W = docked()
    local f = NS.Panel.frame
    m.pgf.dialog.shown = false; NS.Panel.UpdateVisibility()
    live(W, function()
        NS.SchemaRuntime.Set("state.testMode", true)
        W.FadeStep(0.25)
        NS.SchemaRuntime.Set("state.testMode", false)
        W.FadeStep(0.05)
        NS.SchemaRuntime.Set("state.testMode", true)
        assertEqual(W.FadeIsFading(f), "in", "reversed")
        W.FadeStep(0.5)
        assertTrue(f:IsShown() and f.alone, "still up, alone")
        assertEqual(W.FaderOf(f):Alpha(), 1)
        assertTrue(f:GetParent() == m.UIParent)
    end)
end)

test("fade: the stand-down fades the panel out and docks it, instant headless", function()
    -- red under: the stand-down leaving an alone panel on UIParent (no dock after the faded hide).
    local NS, m = docked()
    local f = NS.Panel.frame
    m.pgf.dialog.shown = false; NS.Panel.UpdateVisibility()
    NS.SchemaRuntime.Set("state.testMode", true)
    assertTrue(f.alone)
    NS.addon.Settings.Helpers.Set("enabled", false)
    assertFalse(f:IsShown(), "hidden")
    assertFalse(f.alone, "docked")
end)

-- ── the panel alone, fades live, the test-mode paths (TS-1 to TS-4 of docs/test-sim/2026-12-16/) ──

--- Docked, then the dialog closed: the panel has nowhere to show but alone.
local function closedDialog()
    local NS, m, W = docked()
    m.pgf.dialog.shown = false; NS.Panel.UpdateVisibility()
    return NS, m, W
end

local function printsSince(m, mark, fragment)
    local n = 0
    for i = mark + 1, #m.prints do
        if tostring(m.prints[i]):find(fragment, 1, true) then n = n + 1 end
    end
    return n
end

--- `/pgfe test` with the dialog closed, stepped to full alpha.
local function aloneAtRest(NS, W)
    NS.addon:OnSlashCommand("test")
    local f = NS.Panel.frame
    assertTrue(NS.Panel.IsTestMode() and f.alone, "on, alone")
    W.FadeStep(0.25)
    assertEqual(W.FaderOf(f):Alpha(), 1, "at full alpha before the pull")
    return f
end

--- Hidden: the client's OnHide (the mock's Hide runs none) docks it under PGF's dialog.
local function assertDocksOnceHidden(m, W, f)
    assertFalse(f:IsShown(), "hidden")
    f:__fire("OnHide")
    assertFalse(f.alone, "docked once hidden")
    assertTrue(f:GetParent() == m.PremadeGroupsFilterDialog, "under PGF's dialog")
    assertEqual(W.FaderOf(f):Alpha(), 1, "its resting alpha put back")
end

test("fade: combat start ends the test mode; the panel fades out alone in combat and docks once hidden", function()
    -- TS-1. red under: an endOnCombat (or UpdateVisibility) that docks before the hide (the panel
    -- would vanish under PGF's hidden dialog instead of fading where it stood), or an OnHide that
    -- does not dock (left on UIParent).
    local NS, m, W = closedDialog()
    live(W, function()
        -- The handler alone: the fade-out it starts runs its length in combat (an unprotected frame).
        local f = aloneAtRest(NS, W)
        local mark = #m.prints
        m.inCombat = true
        NS.addon.OnTestModeCombat()
        assertFalse(NS.Panel.IsTestMode(), "combat start ended the mode")
        assertEqual(printsSince(m, mark, NS.L.TEST_MODE_COMBAT_END), 1, "the one line says why")
        assertEqual(W.FadeIsFading(f), "out", "fading out in combat")
        assertTrue(f:IsShown() and f.alone, "still drawn, still alone")
        assertTrue(f:GetParent() == m.UIParent, "where it stood: no dock mid-fade")
        assertFalse(NS.Panel.IsShown(), "logically hidden from the first step")
        W.FadeStep(0.1)
        assertTrue(f.alone and f:GetParent() == m.UIParent, "still where it stood half way out")
        W.FadeStep(0.15)
        assertDocksOnceHidden(m, W, f)
        -- In combat: refused, nothing shown, no fade started.
        mark = #m.prints
        NS.addon:OnSlashCommand("test")
        assertFalse(NS.Panel.IsTestMode(), "no start in combat")
        assertEqual(printsSince(m, mark, NS.L.TEST_MODE_COMBAT), 1, "the refusal says why")
        assertFalse(f:IsShown(), "nothing shown")
        assertEqual(W.FadeIsFading(f), nil, "and no fade started")
        m.inCombat = false
        -- The event route: the fader's combat watch, armed by the fade-out the handler starts, hears
        -- the same pull in the kit and ends that fade-out at once. Still alone until hidden, then docked.
        f = aloneAtRest(NS, W)
        m.inCombat = true
        m.__fire("PLAYER_REGEN_DISABLED")
        assertFalse(NS.Panel.IsTestMode(), "the pull ended the mode")
        assertEqual(W.FadeIsFading(f), nil, "no fade left running")
        assertTrue(f.alone, "it went where it stood")
        assertDocksOnceHidden(m, W, f)
        m.inCombat = false
    end)
end)

test("fade: the skin picker's preview fades the panel in alone, and its close fades it out and docks it", function()
    -- TS-2. red under: a picker close that docks the panel at once (it would vanish under PGF's
    -- hidden dialog instead of fading where it stood), or a reopen mid fade-out that leaves the
    -- panel docked under a hidden dialog.
    local NS, m, W = closedDialog()
    local H = NS.addon.Settings.Helpers
    local f = NS.Panel.frame
    live(W, function()
        local picker = NS.RunSkinVerb()
        assertTrue(picker ~= nil and picker:IsShown(), "the picker is up")
        assertTrue(NS.Panel.IsTestMode(), "the preview turned the mode on")
        assertEqual(W.FadeIsFading(f), "in", "the panel fades in")
        assertTrue(f:IsShown() and f.alone and f:GetParent() == m.UIParent, "alone")
        W.FadeStep(0.25)
        assertEqual(W.FaderOf(f):Alpha(), 1, "at full alpha")
        H.HideSkinPicker()
        assertFalse(NS.Panel.IsTestMode(), "the close turned it off")
        assertEqual(W.FadeIsFading(f), "out", "fading out")
        assertTrue(f.alone and f:GetParent() == m.UIParent, "where it stood")
        W.FadeStep(0.05)
        NS.RunSkinVerb()
        assertTrue(NS.Panel.IsTestMode(), "the reopen turned it on again")
        assertEqual(W.FadeIsFading(f), "in", "the fade-out turned round")
        W.FadeStep(0.5)
        assertTrue(f:IsShown() and f.alone and f:GetParent() == m.UIParent, "still up, alone")
        assertEqual(W.FaderOf(f):Alpha(), 1, "back at full alpha")
        H.HideSkinPicker()
        assertEqual(W.FadeIsFading(f), "out", "the close fades it out")
        W.FadeStep(0.25)
        assertDocksOnceHidden(m, W, f)
    end)
end)

test("fade: with the test mode on, PGF's dialog docks the panel and lets it go alone at full alpha; an OnHide keeps it alone", function()
    -- TS-3. red under: an OnHide hook that docks without asking Panel.IsTestMode() (Alt-Z would
    -- re-parent a panel the mode still wants under PGF's hidden dialog), or a transition that leaves
    -- the alpha below 1 or a fade running. The panel goes alone at once when the dialog closes: a
    -- re-parent of a shown frame, not a show, so the fader has nothing to fade (03_FIX_LIST.md, TS-3).
    local NS, m, W = closedDialog()
    local f = NS.Panel.frame
    live(W, function()
        aloneAtRest(NS, W)
        m.pgf.dialog.shown = true; NS.Panel.UpdateVisibility()
        assertTrue(NS.Panel.IsTestMode(), "the mode stays on")
        assertFalse(f.alone, "docked")
        assertTrue(f:GetParent() == m.PremadeGroupsFilterDialog, "under PGF's dialog")
        assertTrue(f:IsShown(), "shown")
        assertEqual(W.FadeIsFading(f), nil, "no fade under way")
        assertEqual(W.FaderOf(f):Alpha(), 1, "at full alpha")
        m.pgf.dialog.shown = false; NS.Panel.UpdateVisibility()
        assertTrue(f.alone and f:GetParent() == m.UIParent, "alone again")
        assertTrue(f:IsShown(), "shown")
        assertEqual(W.FadeIsFading(f), nil, "no fade under way")
        assertEqual(W.FaderOf(f):Alpha(), 1, "at full alpha")
        f:__fire("OnHide")   -- UIParent hidden by Alt-Z hides the panel with the mode still on
        assertTrue(f.alone and f:GetParent() == m.UIParent, "the guard keeps it alone")
        NS.SchemaRuntime.Set("state.testMode", false)
        assertEqual(W.FadeIsFading(f), "out", "the mode off fades it out")
        assertTrue(f.alone, "where it stood")
        W.FadeStep(0.25)
        assertDocksOnceHidden(m, W, f)
    end)
end)

test("fade: the collapsed panel alone fades in and out as one unit, its title carrying the test-mode word", function()
    -- TS-4. red under: a marker sync that drops the word at the start of a fade-out (the collapsed
    -- panel would fade out unmarked), or the strip shown on the collapsed panel.
    local NS, m, W = closedDialog()
    local f, L = NS.Panel.frame, NS.L
    local marked = L.PANEL_TITLE_TEST:format(L.PANEL_TITLE)
    NS.addon.db.profile.panelCollapsed = true
    local function stripShown() return f.testStrip ~= nil and f.testStrip ~= false and f.testStrip:IsShown() end
    live(W, function()
        NS.SchemaRuntime.Set("state.testMode", true)
        assertTrue(f:IsShown() and f.alone, "alone")
        assertEqual(W.FadeIsFading(f), "in", "fading in")
        assertEqual(f.titleText, marked, "the title carries the word from the first step")
        assertTrue(f.testStrip, "the strip is built alone")
        assertFalse(stripShown(), "but hidden on the collapsed panel")
        W.FadeStep(0.1)
        assertEqual(f.titleText, marked, "half way in")
        W.FadeStep(0.15)
        assertEqual(W.FaderOf(f):Alpha(), 1)
        NS.SchemaRuntime.Set("state.testMode", false)
        assertEqual(W.FadeIsFading(f), "out", "fading out")
        assertEqual(f.titleText, marked, "the word stays while the frame fades")
        assertFalse(stripShown(), "no strip mid-fade")
        W.FadeStep(0.1)
        assertEqual(f.titleText, marked, "half way out")
        NS.SchemaRuntime.Set("state.testMode", true)
        assertEqual(W.FadeIsFading(f), "in", "a toggle back turns it round")
        assertEqual(f.titleText, marked)
        W.FadeStep(0.5)
        NS.SchemaRuntime.Set("state.testMode", false)
        W.FadeStep(0.25)
        assertDocksOnceHidden(m, W, f)
        m.pgf.dialog.shown = true; NS.Panel.UpdateVisibility()
        assertTrue(f:IsShown() and not f.alone, "shown docked")
        assertEqual(f.titleText, L.PANEL_TITLE, "the title is plain docked")
        assertFalse(stripShown(), "and no strip")
    end)
end)
