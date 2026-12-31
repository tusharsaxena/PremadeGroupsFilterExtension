-- tests/test_panel.lua — NS.Panel (docs/superpowers/plans/2026-10-09-m-plus-v0.1.md, Task 8): its
-- lifecycle, dropdowns, boxes, readout, season requests, Apply, collapse and presets.
-- tests/test_panel_layout.lua holds the owner feedback round (layout, tooltips, Smart).
--
-- The panel's frames come from tests/wow_mock.lua's PANEL FRAMES: every frame built under PGF's
-- dialog records its anchors, text, checked state and children, so a case reads back what the
-- player would see.

local T = _G.PGFE_TEST
local test, assertEqual, assertTrue, assertFalse = T.test, T.assertEqual, T.assertTrue, T.assertFalse
local H = dofile("tests/panel_helpers.lua")
local seasonFromScreenshot, menuEntries, typeInto = H.seasonFromScreenshot, H.menuEntries, H.typeInto
local ddText = H.ddText

test("panel: the module publishes its namespace table", function()
    local NS = T.newAddon()
    assertEqual(type(NS.Panel), "table")
end)

test("panel: anchored under PGF dialog, both edges", function()
    local NS, _, m = T.enableAddon{}
    local f = NS.Panel.Create()
    local p1, rel1, rp1, x1, y1 = f:GetPoint(1)
    assertEqual(p1, "TOPLEFT"); assertEqual(rel1, m.PremadeGroupsFilterDialog); assertEqual(rp1, "BOTTOMLEFT")
    local p2, rel2, rp2, x2, y2 = f:GetPoint(2)
    assertEqual(p2, "TOPRIGHT"); assertEqual(rel2, m.PremadeGroupsFilterDialog); assertEqual(rp2, "BOTTOMRIGHT")
    -- Flush: the skin's flat window sits on its rect (the retired metal border's 3px raise is gone).
    -- red under: the metal panel's ATTACH_RAISE
    assertEqual(x1, 0); assertEqual(x2, 0); assertEqual(y1, 0); assertEqual(y2, 0)
    assertEqual(f.__name, "PremadeGroupsFilterExtensionPanel")
    assertEqual(f.__template, "PortraitFrameTemplateMinimizable")
end)

test("panel: Create is idempotent", function()
    local NS = T.enableAddon{}
    assertTrue(NS.Panel.Create() == NS.Panel.Create())
end)

test("panel: visible only for shown dialog on the dungeon category", function()
    local NS, _, m = T.enableAddon{}
    NS.Panel.Create()
    m.pgf.dialog.shown = true; NS.Panel.UpdateVisibility(); assertTrue(NS.Panel.frame:IsShown())
    m.pgf.dialog.activeId = "c3f0"; NS.Panel.UpdateVisibility(); assertFalse(NS.Panel.frame:IsShown())
    m.pgf.dialog.activeId = "c2f4"; m.pgf.dialog.shown = false; NS.Panel.UpdateVisibility()
    assertFalse(NS.Panel.frame:IsShown())
end)

-- Spec §5 / spec-adversary #2: PGF minimized swaps in its mini panel (UI/Dialog.lua:178-182) while
-- activeId stays on Dungeons; the attached panel follows the ACTIVE panel, not the category.
test("panel: hidden while PGF's dialog is minimized", function()
    local NS, _, m = T.enableAddon{}
    NS.Panel.Create()
    NS.Panel.UpdateVisibility(); assertTrue(NS.Panel.frame:IsShown())
    m.pgf.dialog.activePanel = { name = "mini" }
    -- red under: test only IsDungeonCategory in Panel.UpdateVisibility
    NS.Panel.UpdateVisibility(); assertFalse(NS.Panel.frame:IsShown())
    m.pgf.dialog.activePanel = m.pgf.panel
    NS.Panel.UpdateVisibility(); assertTrue(NS.Panel.frame:IsShown())
end)

test("panel: created lazily, on the first UpdateVisibility that wants it", function()
    local NS, _, m = T.enableAddon{}
    m.pgf.dialog.shown = false; NS.Panel.UpdateVisibility()
    assertEqual(NS.Panel.frame, nil)
    m.pgf.dialog.shown = true; NS.Panel.UpdateVisibility()
    assertTrue(NS.Panel.frame ~= nil and NS.Panel.frame:IsShown())
end)

test("panel: the dialog's SwitchToPanel is hooked at load", function()
    local NS, _, m = T.enableAddon{}
    m.pgf.dialog:SwitchToPanel()
    assertTrue(NS.Panel.frame ~= nil and NS.Panel.frame:IsShown())
    m.pgf.dialog.activeId = "c3f0"; m.pgf.dialog:SwitchToPanel()
    assertFalse(NS.Panel.frame:IsShown())
end)

test("panel: hidden when stood down, and the dialog hook is a no-op", function()
    local NS, _, m = T.enableAddon{}
    NS.Panel.Create(); NS.Panel.UpdateVisibility(); assertTrue(NS.Panel.frame:IsShown())
    NS.addon:OnSlashCommand("disable")
    assertFalse(NS.Panel.frame:IsShown())
    m.pgf.dialog:SwitchToPanel(); NS.Panel.UpdateVisibility()
    assertFalse(NS.Panel.frame:IsShown())
    NS.addon:OnSlashCommand("enable")
    assertTrue(NS.Panel.frame:IsShown())
end)

-- Global Constraint (spec-adversary #8): every hook body returns at once when stood down.
test("panel: the dialog hook body returns at once while stood down", function()
    local NS, _, m = T.enableAddon{}
    NS.Panel.Create()
    local calls, real = 0, NS.Panel.UpdateVisibility
    NS.Panel.UpdateVisibility = function() calls = calls + 1; return real() end
    m.pgf.dialog:SwitchToPanel(); assertEqual(calls, 1)
    NS.addon:OnSlashCommand("disable")
    m.pgf.dialog:SwitchToPanel()
    -- red under: drop the stand-down return in the HookDialog callback
    assertEqual(calls, 1)
    NS.Panel.UpdateVisibility = real
end)


test("panel: the region dropdown lists this portal's regions", function()
    local NS, _, m = T.enableAddon{}
    m.currentRegion = 3
    NS.Panel.Create(); NS.Panel.Refresh()
    local entries = menuEntries(NS.Panel.frame.regionSelect)
    assertEqual(#entries, 7)
    assertEqual(entries[1].text, "ENG"); assertEqual(entries[1].data, "eng")
    assertTrue(NS.Panel.frame.regionSelect:IsShown())
    assertFalse(NS.Panel.frame.regionsUnsupported:IsShown())
end)

-- Owner request: a dropdown of checkboxes replaces the region chip buttons.
test("panel: ticking a region writes it and keeps the menu open; the button sums up", function()
    local NS, _, m = T.enableAddon{}
    m.currentRegion = 1
    NS.Panel.Create(); NS.Panel.Refresh()
    local dd = NS.Panel.frame.regionSelect
    assertTrue(dd.multi, "a multi-select keeps the library's menu open for the next tick")
    assertEqual(ddText(dd), NS.L.SELECT_ANY)
    local oce, chi = menuEntries(dd)[1], menuEntries(dd)[3]
    assertFalse(oce.isOn(oce.data))
    oce.set(oce.data)
    assertTrue(NS.Filters.Get().regions.oce); assertTrue(oce.isOn(oce.data))
    chi.set(chi.data)
    assertEqual(ddText(dd), "OCE, CHI")
    oce.set(oce.data)
    assertEqual(NS.Filters.Get().regions.oce, nil)
    assertEqual(ddText(dd), "CHI")
end)

test("panel: a long selection is summed up as a count", function()
    local NS = T.enableAddon{}
    NS.Panel.Create()
    local f = NS.Filters.Get()
    f.playstyles = { relaxed = true, competitive = true, carry = true }
    NS.Panel.Refresh()
    assertEqual(ddText(NS.Panel.frame.playstyleSelect), NS.L.SELECT_COUNT:format(3))
end)

test("panel: unsupported portal shows the note instead of the region dropdown", function()
    local NS, _, m = T.enableAddon{}
    m.currentRegion = 2
    NS.Panel.Create(); NS.Panel.Refresh()
    assertEqual(#menuEntries(NS.Panel.frame.regionSelect), 0)
    assertFalse(NS.Panel.frame.regionSelect:IsShown())
    assertTrue(NS.Panel.frame.regionsUnsupported:IsShown())
    assertEqual(NS.Panel.frame.regionsUnsupported:GetText(), NS.L.REGIONS_UNSUPPORTED)
end)

test("panel: the playstyle dropdown uses the game's names and writes the playstyles", function()
    local NS, _, m = T.enableAddon{}
    m.GROUP_FINDER_GENERAL_PLAYSTYLE4 = "Carry Offered (game)"
    NS.Panel.Create(); NS.Panel.Refresh()
    local entries = menuEntries(NS.Panel.frame.playstyleSelect)
    assertEqual(#entries, 4)
    assertEqual(entries[1].text, NS.L.PLAYSTYLE_LEARNING, "fallback when the global is absent")
    assertEqual(entries[4].text, "Carry Offered (game)")
    entries[2].set(entries[2].data)
    assertTrue(NS.Filters.Get().playstyles.relaxed)
    assertEqual(ddText(NS.Panel.frame.playstyleSelect), NS.L.PLAYSTYLE_RELAXED)
    local cb = NS.Panel.frame.checks.playstyleEnabled
    cb:SetChecked(true); cb:__fire("OnClick")
    assertTrue(NS.Filters.Get().playstyleEnabled)
end)

test("panel: a tick while stood down writes nothing", function()
    local NS = T.enableAddon{}
    NS.Panel.Create(); NS.Panel.Refresh()
    NS.addon:OnSlashCommand("disable")
    local e = menuEntries(NS.Panel.frame.playstyleSelect)[1]
    e.set(e.data)
    assertEqual(NS.Filters.Get().playstyles.learning, nil)
end)

test("panel: range field shows N-N for the current level", function()
    local NS = T.enableAddon{}
    NS.Filters.Get().keyLevel = 14
    NS.Panel.Create(); NS.Panel.Refresh()
    assertEqual(NS.Panel.frame.rangeBox:GetText(), "14-14")
end)

test("panel: typing into the range field puts the range back", function()
    local NS = T.enableAddon{}
    NS.Filters.Get().keyLevel = 12
    NS.Panel.Create(); NS.Panel.Refresh()
    local box = NS.Panel.frame.rangeBox
    box.__text = "junk"; box:__fire("OnTextChanged", true)
    assertEqual(box:GetText(), "12-12")
end)


-- Review F-003: a box that saved on every keystroke stored `4` while the player typed `45`.
test("panel: a level commits on Enter / focus loss, never per keystroke", function()
    local NS = T.enableAddon{}
    NS.Filters.Get().smartKeyLevel = false -- a manually set level
    NS.Panel.Create(); NS.Panel.Refresh()
    local box = NS.Panel.frame.levelBox
    typeInto(box, "15")
    -- red under: commit from OnTextChanged in Panel's numberBox
    assertEqual(NS.Filters.Get().keyLevel, 10, "nothing stored mid-typing")
    box:__fire("OnEnterPressed")
    assertEqual(NS.Filters.Get().keyLevel, 15)
    assertEqual(NS.Panel.frame.rangeBox:GetText(), "15-15")
    typeInto(box, "45")
    box:__fire("OnEditFocusLost")
    assertEqual(NS.Filters.Get().keyLevel, 15, "45 is out of range")
    -- red under: drop the re-sync on a rejected value
    assertEqual(box:GetText(), "15", "the box never shows a value that is not stored")
    box.__text = ""; box:__fire("OnEditFocusLost")
    assertEqual(NS.Filters.Get().keyLevel, 15); assertEqual(box:GetText(), "15")
    typeInto(box, "9"); box:__fire("OnEscapePressed")
    assertEqual(NS.Filters.Get().keyLevel, 15); assertEqual(box:GetText(), "15")
end)

test("panel: the age box commits whole values and re-syncs a rejected one", function()
    local NS = T.enableAddon{}
    NS.Panel.Create(); NS.Panel.Refresh()
    local box = NS.Panel.frame.ageBox
    typeInto(box, "30")
    assertEqual(NS.Filters.Get().maxAge, 15, "nothing stored mid-typing")
    box:__fire("OnEditFocusLost")
    assertEqual(NS.Filters.Get().maxAge, 30)
    typeInto(box, "999"); box:__fire("OnEnterPressed")
    assertEqual(NS.Filters.Get().maxAge, 30); assertEqual(box:GetText(), "30")
end)

test("panel: readout highlights targeted dungeons, grays the rest", function()
    local NS, _, m = T.enableAddon{}
    seasonFromScreenshot(m)
    NS.Filters.Get().keyLevel = 14
    NS.Panel.Create(); NS.Panel.Refresh()
    local text = NS.Panel.frame.readout:GetText()
    assertTrue(text:find("|cffffd100D 13|r", 1, true) ~= nil, text)
    assertTrue(text:find("|cff808080D 14|r", 1, true) ~= nil, text)
end)

test("panel: readout says loading until the season data arrives", function()
    local NS, _, m = T.enableAddon{}
    NS.Panel.Create(); NS.Panel.Refresh()
    NS.Panel.frame:Show()   -- a season event rebuilds a shown panel's readout only (PGE-47)
    assertEqual(NS.Panel.frame.readout:GetText(), NS.L.READOUT_LOADING)
    seasonFromScreenshot(m)
    m.fireEvent("CHALLENGE_MODE_MAPS_UPDATE")
    assertTrue(NS.Panel.frame.readout:GetText() ~= NS.L.READOUT_LOADING)
end)

-- C-06 / C-07: the season-data request goes out once per episode, from Season.GetDungeons (spec
-- section 4, the state machine), never once per CHALLENGE_MODE_MAPS_UPDATE round trip.
test("panel: an empty map table asks the server once, not every round trip", function()
    local NS, _, m = T.enableAddon{ mapTable = {} }
    local f = NS.Panel.Create(); NS.Panel.Refresh()
    m.fireEvent("CHALLENGE_MODE_MAPS_UPDATE")
    m.fireEvent("CHALLENGE_MODE_MAPS_UPDATE")
    m.fireEvent("CHALLENGE_MODE_MAPS_UPDATE")
    m.fireEvent("CHALLENGE_MODE_COMPLETED")
    typeInto(f.levelBox, "12"); f.levelBox:__fire("OnEnterPressed")
    -- red under: drop the request guard
    assertEqual(m.mapInfoRequests, 1)
    assertEqual(f.readout:GetText(), NS.L.READOUT_LOADING)
end)

test("panel: a populated map table still requests once", function()
    local NS, _, m = T.enableAddon{}
    seasonFromScreenshot(m)
    NS.Panel.Create(); NS.Panel.Refresh(); NS.Panel.Refresh()
    m.fireEvent("CHALLENGE_MODE_MAPS_UPDATE")
    m.fireEvent("MYTHIC_PLUS_CURRENT_AFFIX_UPDATE")
    -- red under: request only when GetDungeons is nil
    assertEqual(m.mapInfoRequests, 1)
end)

test("panel: a rollover re-arms the request once, not once per event", function()
    local NS, _, m = T.enableAddon{}
    seasonFromScreenshot(m)
    NS.Panel.Create(); NS.Panel.Refresh()
    local before = m.mapInfoRequests
    m.mapTable = {}
    m.fireEvent("CHALLENGE_MODE_MAPS_UPDATE")
    m.fireEvent("CHALLENGE_MODE_MAPS_UPDATE")
    -- red under: leave lastFull set on reset
    assertEqual(m.mapInfoRequests, before + 1)
end)

test("panel: one event after a rollover already sends the re-armed request", function()
    local NS, _, m = T.enableAddon{}
    -- Smart off, so the event makes exactly one season read (the readout's), not two.
    NS.Filters.Get().smartKeyLevel = false
    seasonFromScreenshot(m)
    NS.Panel.Create(); NS.Panel.Refresh()
    NS.Panel.frame:Show()   -- shown, so the readout reads the season (PGE-47: hidden, nothing reads)
    local before = m.mapInfoRequests
    m.mapTable = {}
    m.fireEvent("CHALLENGE_MODE_MAPS_UPDATE")
    -- red under: ResetRequest without the RequestOnce after it
    assertEqual(m.mapInfoRequests, before + 1)
end)

test("panel: PLAYER_ENTERING_WORLD re-arms the request", function()
    local NS, _, m = T.enableAddon{ mapTable = {} }
    NS.Panel.Create(); NS.Panel.Refresh()
    assertEqual(m.mapInfoRequests, 1)
    m.fireEvent("PLAYER_ENTERING_WORLD")
    m.fireEvent("CHALLENGE_MODE_MAPS_UPDATE")
    -- red under: drop the ResetRequest from OnPanelEnteringWorld
    assertEqual(m.mapInfoRequests, 2)
end)

test("panel: the affix event recomputes Smart and leaves loading", function()
    local NS, _, m = T.enableAddon{}
    NS.Filters.Get().smartKeyLevel = true
    local f = NS.Panel.Create(); NS.Panel.Refresh()
    f:Show()   -- a season event rewrites a shown panel's boxes and readout only (PGE-47)
    assertEqual(f.readout:GetText(), NS.L.READOUT_LOADING)
    seasonFromScreenshot(m)
    m.fireEvent("MYTHIC_PLUS_CURRENT_AFFIX_UPDATE")
    -- red under: drop the AFFIX FEATURE_EVENTS row
    assertEqual(NS.Filters.Get().keyLevel, 14)
    assertEqual(f.levelBox:GetText(), "14")
    assertTrue(f.readout:GetText() ~= NS.L.READOUT_LOADING)
end)

-- PGE-47: a season event reads the season once (Smart's level and the readout share the list), and
-- a hidden panel's readout is left for its next showing, whose Refresh rebuilds it.
test("panel: a season event reads the season once and leaves a hidden readout for the next show", function()
    local NS, _, m = T.enableAddon{}
    NS.Filters.Get().smartKeyLevel = true
    seasonFromScreenshot(m)
    local f = NS.Panel.Create(); NS.Panel.Refresh()
    f:Show()
    local reads = 0
    local get = m.C_ChallengeMode.GetMapTable
    m.C_ChallengeMode.GetMapTable = function(...) reads = reads + 1; return get(...) end
    m.fireEvent("CHALLENGE_MODE_COMPLETED")
    -- red under: ApplySmartLevel and updateReadout each reading Season.GetDungeons
    assertEqual(reads, 1, "one season read per event")
    f:Hide()
    local before = f.readout:GetText()
    for id in pairs(m.seasonBest) do m.seasonBest[id] = { intime = { level = 25 } } end
    reads = 0
    m.fireEvent("CHALLENGE_MODE_COMPLETED")
    -- red under: rebuilding a hidden panel's readout on every season event
    assertEqual(f.readout:GetText(), before, "a hidden panel's readout is not rebuilt")
    assertEqual(reads, 1, "Smart still reads once with the panel hidden")
    assertEqual(NS.Filters.Get().keyLevel, 26, "Smart still recomputes the level")
    NS.Panel.Refresh()   -- what UpdateVisibility runs as it shows the panel
    assertTrue(f.readout:GetText() ~= before, "the next show rebuilds it")
    assertTrue(f.readout:GetText():find("25", 1, true) ~= nil, f.readout:GetText())
    m.C_ChallengeMode.GetMapTable = get
end)

-- C-29 (Panel half): every tooltip handler gates on the stand-down, so OnLeave cannot hide a
-- tooltip the panel showed once the addon stands down. The STAND_DOWN row hides it instead, and
-- only when the panel (or a frame inside it) owns it.
test("panel: a stand-down hides a tooltip the panel showed", function()
    local NS, _, m = T.enableAddon{}
    local f = NS.Panel.Create(); NS.Panel.Refresh()
    f.levelBox:__fire("OnEnter")
    assertTrue(m.GameTooltip:GetOwner() == f.levelBox, "the panel's widget owns the tooltip")
    local hides, hide = 0, m.GameTooltip.Hide
    m.GameTooltip.Hide = function(self) hides = hides + 1; return hide(self) end
    NS.addon:OnSlashCommand("disable")
    -- red under: drop the tooltip hide in the STAND_DOWN row
    assertTrue(hides >= 1, "GameTooltip:Hide() ran on stand-down")
    T.assertNil(m.GameTooltip:GetOwner())
end)

test("panel: a stand-down leaves a tooltip owned outside the panel shown", function()
    local NS, _, m = T.enableAddon{}
    NS.Panel.Create(); NS.Panel.Refresh()
    local outside = m.CreateFrame("Frame", "SomeOtherAddonFrame", m.UIParent)
    m.GameTooltip:SetOwner(outside, "ANCHOR_RIGHT"); m.GameTooltip:Show()
    local hides, hide = 0, m.GameTooltip.Hide
    m.GameTooltip.Hide = function(self) hides = hides + 1; return hide(self) end
    NS.addon:OnSlashCommand("disable")
    -- red under: hide GameTooltip unconditionally in the STAND_DOWN row
    assertEqual(hides, 0)
    assertTrue(m.GameTooltip:GetOwner() == outside)
end)

-- C-10 (Panel store): Diagnostics reads whether the dialog hook went in.
test("panel: the dialog hook install is recorded", function()
    local NS = T.enableAddon{}
    -- red under: drop the Panel.dialogHooked store
    assertTrue(NS.Panel.dialogHooked == true)
end)

test("panel: checkboxes write their filter option", function()
    local NS = T.enableAddon{}
    NS.Panel.Create(); NS.Panel.Refresh()
    local cb = NS.Panel.frame.checks.experiencedLeader
    assertFalse(cb:GetChecked())
    cb:SetChecked(true); cb:__fire("OnClick")
    assertTrue(NS.Filters.Get().experiencedLeader)
end)

test("panel: Refresh re-reads the filters into the widgets", function()
    local NS = T.enableAddon{}
    NS.Panel.Create()
    local f = NS.Filters.Get(); f.experiencedLeader = true; f.maxAge = 30; f.keyLevel = 9
    NS.Panel.Refresh()
    assertTrue(NS.Panel.frame.checks.experiencedLeader:GetChecked())
    assertEqual(NS.Panel.frame.ageBox:GetText(), "30")
    assertEqual(NS.Panel.frame.levelBox:GetText(), "9")
end)

test("panel: Apply searches and prints; the range field follows", function()
    local NS, _, m = T.enableAddon{}
    seasonFromScreenshot(m)
    NS.Filters.Get().keyLevel = 14
    NS.Panel.Create(); NS.Panel.Refresh()
    NS.Panel.frame.applyButton:__fire("OnClick")
    assertEqual(m.pgf.calls.refresh, 1)
    assertEqual(NS.Panel.frame.rangeBox:GetText(), "14-14")
    assertTrue(#m.prints > 0)
end)

-- Review F-008: after an Apply the range field kept the applied range instead of the level box's.
test("panel: after an Apply the range field still follows the level", function()
    local NS, _, m = T.enableAddon{}
    seasonFromScreenshot(m)
    NS.Filters.Get().smartKeyLevel = false -- a manually set level
    NS.Filters.Get().keyLevel = 14
    NS.Panel.Create(); NS.Panel.Refresh()
    NS.Panel.frame.applyButton:__fire("OnClick")
    local box = NS.Panel.frame.levelBox
    box.__text = "15"; box:__fire("OnEnterPressed")
    -- red under: prefer Apply.LastRange in Panel's rangeText
    assertEqual(NS.Panel.frame.rangeBox:GetText(), "15-15")
end)

test("panel: Apply does nothing while stood down", function()
    local NS, _, m = T.enableAddon{}
    seasonFromScreenshot(m)
    NS.Panel.Create()
    NS.addon:OnSlashCommand("disable")
    NS.Panel.frame.applyButton:__fire("OnClick")
    assertEqual(m.pgf.calls.refresh, 0)
end)

test("panel: a missing PGF seam shows one line and disables Apply", function()
    local NS, _, m = T.enableAddon{}
    m.pgf.dialog.RefreshButton = nil
    NS.Panel.Create(); NS.Panel.Refresh()
    assertTrue(NS.Panel.frame.unsupported:IsShown())
    assertEqual(NS.Panel.frame.unsupported:GetText(), NS.L.PGF_UNSUPPORTED:format("Dialog.RefreshButton"))
    assertFalse(NS.Panel.frame.body:IsShown())
    assertFalse(NS.Panel.frame.applyButton:IsEnabled())
end)

test("panel: collapse folds to the title bar and is remembered in the profile", function()
    local NS = T.enableAddon{}
    local f = NS.Panel.Create(); NS.Panel.Refresh()
    f.collapseMark:__fire("OnClick", "LeftButton")
    assertTrue(NS.addon.db.profile.panelCollapsed)
    assertFalse(f.body:IsShown())
    assertEqual(f.__height, 1 + 30 + 1, "Ka0s Default's title band and its 1px edges (R5-PG2)")
    f.collapseMark:__fire("OnClick", "LeftButton")
    assertFalse(NS.addon.db.profile.panelCollapsed)
    assertTrue(f.body:IsShown())
    assertTrue(f.__height > 32)
end)

-- Review F-010: a profile switch carries its own panelCollapsed; the attached panel follows it.
test("panel: a profile switch refreshes the attached panel's layout", function()
    local NS = T.enableAddon{}
    local f = NS.Panel.Create(); NS.Panel.Refresh()
    assertTrue(f.body:IsShown())
    NS.addon.db.profile.panelCollapsed = true
    NS.addon:OnProfileChanged(nil, nil, "Other")
    -- red under: drop the Panel.Refresh call in PGFE's reloadProfile
    assertFalse(f.body:IsShown()); assertEqual(f.__height, 1 + 30 + 1)
end)

test("panel: preset Save as stores a named preset; Load refills the widgets", function()
    local NS, _, m = T.enableAddon{}
    NS.Panel.Create(); NS.Panel.Refresh()
    NS.Filters.Get().keyLevel = 18
    local dlg = m.StaticPopupDialogs.PGFE_PRESET_SAVE_AS
    assertTrue(dlg ~= nil and dlg.hasEditBox)
    dlg.OnAccept({ EditBox = { GetText = function() return "Push" end } })
    assertEqual(NS.Presets.List()[1], "Push")
    NS.Filters.Get().keyLevel = 5
    NS.Panel.SelectPreset("Push")
    assertEqual(NS.Filters.Get().keyLevel, 18)
    assertEqual(NS.Panel.frame.levelBox:GetText(), "18")
end)

test("panel: preset Delete removes the selected preset after confirming", function()
    local NS, _, m = T.enableAddon{}
    NS.Presets.Save("Old")
    NS.Panel.Create(); NS.Panel.Refresh()
    NS.Panel.SelectPreset("Old")
    m.StaticPopupDialogs.PGFE_PRESET_DELETE.OnAccept({}, "Old")
    assertEqual(#NS.Presets.List(), 0)
end)

-- red under: keep the dropdown's selection in a Panel local (it was session only)
test("panel: the selected preset is still selected after a reload", function()
    local NS = T.enableAddon{}
    NS.Presets.Save("Keep")
    NS.Panel.Create(); NS.Panel.SelectPreset("Keep")
    local saved = _G.PremadeGroupsFilterExtensionDB
    local NS2 = T.enableAddon{ afterFile = function() _G.PremadeGroupsFilterExtensionDB = saved end }
    NS2.Panel.Create(); NS2.Panel.Refresh()
    assertEqual(NS2.Presets.GetSelected(), "Keep")
    assertTrue(NS2.Panel.frame.saveButton:IsEnabled())
    assertTrue(NS2.Panel.frame.deleteButton:IsEnabled())
end)

test("panel: Enter in the Save as box saves and closes the popup", function()
    local NS, _, m = T.enableAddon{}
    NS.Panel.Create()
    m.StaticPopupDialogs.PGFE_PRESET_SAVE_AS.EditBoxOnEnterPressed({ GetText = function() return " Farm " end })
    assertEqual(NS.Presets.List()[1], "Farm")
    assertEqual(m.popupsHidden[1], "PGFE_PRESET_SAVE_AS")
end)

test("panel: a blank preset name is refused", function()
    local NS, _, m = T.enableAddon{}
    NS.Panel.Create()
    m.StaticPopupDialogs.PGFE_PRESET_SAVE_AS.OnAccept({ EditBox = { GetText = function() return "  " end } })
    assertEqual(#NS.Presets.List(), 0)
end)

-- Owner report (screenshot): the level box sat at a fixed x and covered the end of its label.
test("panel: each number box is anchored to the right of its own label", function()
    local NS = T.enableAddon{}
    local f = NS.Panel.Create()
    for _, box in ipairs({ f.levelBox, f.ageBox }) do
        local point, rel, relPoint, x = box:GetPoint(1)
        -- red under: a fixed TOPLEFT x offset in Panel's numberBox
        assertEqual(point, "LEFT"); assertEqual(relPoint, "RIGHT"); assertTrue(x > 0)
        assertTrue(type(rel) == "table" and rel ~= f.body, "anchored to a label, not the body")
    end
end)

test("panel: the expanded height fits every row", function()
    local NS = T.enableAddon{}
    local f = NS.Panel.Create(); NS.Panel.Refresh()
    -- One 26px pitch for every row: 26 + 8 toggle, 52 key + readout, 26 regions, 26 playstyle,
    -- 26 composition, 26 leader, 26 score, 26 age, 26 presets, 8 + 26 actions, plus the 28 title
    -- offset and the 12 bottom margin.
    assertEqual(f.__height, 318)
end)

-- Owner report (screenshots): the arrow showed maximize while expanded. PGF's convention
-- (UI/Dialog.lua MaximizeMinimize): expanded shows the collapse chevron (up), collapsed the expand one
-- (down). Re-pinned at LibKa0s#86 (AD-86-PGFE): the toggle is the strip's one extra, a single mark
-- whose chevron and words follow the state, where PGF's MaximizeMinimize template swapped two buttons.
test("panel: the collapse mark follows the stored collapsed state", function()
    local NS = T.enableAddon{}
    local f = NS.Panel.Create()
    local b = f.collapseMark
    NS.Panel.Refresh()
    assertEqual(b.icon.__texture, NS.Icon("chevron-up")); assertFalse(b.collapsed)
    assertEqual(b.__tip, NS.L.PANEL_COLLAPSE_TIP)
    b:__fire("OnClick", "LeftButton")
    assertEqual(b.icon.__texture, NS.Icon("chevron-down")); assertTrue(b.collapsed)
    assertEqual(b.__tip, NS.L.PANEL_EXPAND_TIP)
    b:__fire("OnClick", "LeftButton")
    assertEqual(b.icon.__texture, NS.Icon("chevron-up"))
    NS.addon.db.profile.panelCollapsed = true
    NS.addon:OnProfileChanged(nil, nil, "Other")
    -- red under: drop syncCollapseMark from Panel's applyLayout
    assertEqual(b.icon.__texture, NS.Icon("chevron-down"))
    -- Stood down, a click must not change the state, and the chevron keeps matching it.
    NS.addon:OnSlashCommand("disable")
    b:__fire("OnClick", "LeftButton"); assertEqual(b.icon.__texture, NS.Icon("chevron-down"))
    assertTrue(NS.addon.db.profile.panelCollapsed)
end)

test("panel: collapsed shows only the skin's title band; no metal header copies are built", function()
    -- red under: the retired metal instance's clipped border copies (headerArt) and its 32px strip.
    local NS = T.enableAddon{}
    local f = NS.Panel.Create()
    assertEqual(f.headerArt, nil)
    f.collapseMark:__fire("OnClick", "LeftButton")
    assertEqual(f.__height, 1 + 30 + 1, "the band and its edges")
    assertFalse(f.body:IsShown())
    NS.addon.db.profile.panelCollapsed = false
    NS.Panel.Refresh()
    assertEqual(f.__height, f.expandedHeight)
    assertTrue(f.body:IsShown())
end)

-- Owner request: Apply no longer takes keyboard focus into the copy box (it held movement and chat).
test("panel: Apply leaves focus alone; Enter in the copy box focuses the search box", function()
    local NS, _, m = T.enableAddon{}
    seasonFromScreenshot(m)
    NS.Filters.Get().smartKeyLevel = false -- a manually set level
    NS.Filters.Get().keyLevel = 14
    local searchFocused = 0
    m.LFGListFrame = { SearchPanel = { SearchBox = {
        IsVisible = function() return true end,
        SetFocus = function() searchFocused = searchFocused + 1 end,
    } } }
    local f = NS.Panel.Create(); NS.Panel.Refresh()
    local rangeFocused = 0
    f.rangeBox.SetFocus = function() rangeFocused = rangeFocused + 1 end
    f.applyButton:__fire("OnClick")
    assertEqual(m.pgf.calls.refresh, 1, "the Apply ran")
    -- red under: restore the rangeBox:SetFocus() in Panel's Apply OnClick
    assertEqual(rangeFocused, 0)
    f.rangeBox:__fire("OnEnterPressed")
    assertEqual(searchFocused, 1)
    -- Stood down, Enter does not reach for Blizzard's box.
    NS.addon:OnSlashCommand("disable")
    f.rangeBox:__fire("OnEnterPressed")
    assertEqual(searchFocused, 1)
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

test("panel: visibility logs on change only, and again after a stand-down", function()
    local NS, _, m = T.enableAddon{}
    NS.State.debug = true
    NS.DebugLog:Clear()
    NS.Panel.UpdateVisibility(); NS.Panel.UpdateVisibility()
    assertEqual(logged(NS, "[Panel] shown"), 1, "a repeat show is not logged")
    m.pgf.dialog.activeId = "c3f0"; NS.Panel.UpdateVisibility()
    assertEqual(logged(NS, "[Panel] hidden"), 1)
    m.pgf.dialog.activeId = "c2f4"; NS.Panel.UpdateVisibility()
    assertEqual(logged(NS, "[Panel] shown"), 2)
    NS.addon:OnSlashCommand("disable")
    NS.addon:OnSlashCommand("enable")
    -- red under: drop the DebugForget on the STAND_DOWN hide
    assertEqual(logged(NS, "[Panel] shown"), 3)
end)

-- ── the pixel watch stops at the panel (LibKa0s#132, ISS-LK132) ─────────────────────────────────

-- PGF's dialog and PVEFrame made frame-shaped, so LibKa0s-Core's pixel walk (GetObjectType,
-- GetParent, SetScale) can climb from the panel into them. The PGF fake's dialog is a plain table,
-- which ended the walk at the panel by accident; this gives the walk somewhere to go.
local function frameShapedParents(m)
    local function shape(t, parent)
        t.GetObjectType = function() return "Frame" end
        t.GetParent = function() return parent end
        t.SetScale = function(self, s) self.__scale = s end
        t.GetScale = function(self) return self.__scale or 1 end
        return t
    end
    local pve = shape({}, m.UIParent)
    shape(m.pgf.dialog, pve)
    -- BackdropTemplate's SetBackdrop is a per-frame mixin method in the client, which is what
    -- LibKa0s-Core's pixel backdrop reads (rawget); the mock answers it from the metatable, so a
    -- flat dropdown would never start a pixel watch here. Model the mixin on the frames that ask.
    local create = m.CreateFrame
    m.CreateFrame = function(frameType, name, parent, template)
        local fr = create(frameType, name, parent, template)
        if template and template:find("BackdropTemplate", 1, true) then
            local info
            rawset(fr, "SetBackdrop", function(_, i) info = i end)
            rawset(fr, "GetBackdrop", function() return info end)
        end
        return fr
    end
    return m.pgf.dialog, pve
end

local function scaleHooksOn(m, target)
    local n = 0
    for _, h in ipairs(m.hooks) do
        if h.target == target and h.name == "SetScale" then n = n + 1 end
    end
    return n
end

test("panel: the flat dropdowns' pixel watch post-hooks no SetScale on PGF's dialog or PVEFrame", function()
    local NS, _, m = T.enableAddon{}
    local dialog, pve = frameShapedParents(m)
    local f = NS.Panel.Create()
    local Core = m.LibStub("LibKa0s-Core-1.0")
    -- red under: drop the Core.PixelStop(f) in modules/Panel.lua's buildFrame
    assertTrue(Core.__pxStops[f] == true, "the panel is a registered pixel stop")
    assertEqual(scaleHooksOn(m, dialog), 0, "PremadeGroupsFilter's dialog is another addon's frame")
    assertEqual(scaleHooksOn(m, pve), 0, "PVEFrame is Blizzard's")
    assertTrue(scaleHooksOn(m, f) >= 1, "the panel's own scale is still watched (the stop is inclusive)")
end)

test("panel: a changed docked scale re-lays the pixel edges once, and an unchanged one not at all", function()
    local NS, _, m = T.enableAddon{}
    NS.Panel.Create()
    local Core = m.LibStub("LibKa0s-Core-1.0")
    local uiScale = m.UIParent.GetEffectiveScale
    m.UIParent.GetEffectiveScale = function() return 1 end
    local refreshes, orig = 0, Core.RefreshPixels
    Core.RefreshPixels = function(...) refreshes = refreshes + 1; return orig(...) end
    NS.Panel.UpdateVisibility(); NS.Panel.UpdateVisibility()
    assertEqual(refreshes, 0, "the scale the panel was built at")
    m.pgf.dialog.scale = 1.25
    -- red under: drop relayPixels from Panel.UpdateVisibility
    NS.Panel.UpdateVisibility()
    assertEqual(refreshes, 1)
    NS.Panel.UpdateVisibility()
    assertEqual(refreshes, 1, "the same scale again re-lays nothing")
    Core.RefreshPixels = orig
    m.UIParent.GetEffectiveScale = uiScale
end)

-- DC-2 of docs/debug-coverage/2026-12-30/ (debug-logging-§8, §9).
test("debug: a hidden panel says why, before it was ever built too, and only when it changes", function()
    -- red under: `hidden` with no reason, or a return ahead of the line while no panel is built.
    local NS, _, m = T.enableAddon{}
    local d, dungeons = m.pgf.dialog, m.pgf.panel
    local CLOSED = "[Panel] hidden: Premade Groups Filter's window is closed"
    local function look(shown, id, active)
        d.shown, d.activeId, d.activePanel = shown, id, active
        for _ = 1, 100 do NS.Panel.UpdateVisibility() end
    end
    d.shown = false
    NS.State.debug = false
    look(false, "c2f4", dungeons)
    assertEqual(#NS.DebugLog.buffer, 0, "nothing with logging off")
    NS.State.debug = true
    look(false, "c2f4", dungeons)
    assertEqual(NS.Panel.frame, nil, "no panel yet")
    assertEqual(logged(NS, CLOSED), 1)
    look(true, "c3f0", { name = "raid" })
    assertEqual(logged(NS, "[Panel] hidden: another category"), 1)
    look(true, "c2f4", { name = "mini" })
    assertEqual(logged(NS, "[Panel] hidden: minimized"), 1)
    assertEqual(NS.Panel.frame, nil, "still no panel")
    look(true, "c2f4", dungeons)
    assertEqual(logged(NS, "[Panel] shown"), 1)
    look(true, "c2f4", { name = "mini" })
    assertEqual(logged(NS, "[Panel] hidden: minimized"), 2, "and again once the panel exists")
    look(false, "c2f4", dungeons)
    assertEqual(logged(NS, CLOSED), 2)
    assertEqual(logged(NS, "[Panel] "), 6, "one line per change, none for the repeats")
end)

-- DC-11 of docs/debug-coverage/2026-12-30/ (debug-logging-§8).
test("debug: a number the panel puts back, and a refused jump to the search box, each write one line", function()
    -- red under: a value silently put back, or a pcall whose error is dropped.
    local NS, _, m = T.enableAddon{}
    NS.Filters.Get().smartKeyLevel = false
    NS.Filters.Get().keyLevel, NS.Filters.Get().maxAge = 14, 30
    local f = NS.Panel.Create(); NS.Panel.Refresh()
    local function enter(box, text)
        NS.DebugLog:Clear()
        box:SetText(text)
        box:__fire("OnEnterPressed")
        box:__fire("OnEditFocusLost")
        local out = {}
        for _, line in ipairs(NS.DebugLog.buffer) do out[#out + 1] = line:match("%[Panel%] (.*)$") end
        return table.concat(out, " / ")
    end
    NS.State.debug = true
    assertEqual(enter(f.levelBox, "99"), "key level '99' refused: 14 kept")
    assertEqual(enter(f.ageBox, ""), "max age '' refused: 30 kept")
    assertEqual(enter(f.levelBox, "15"), "", "a level that is stored writes no refusal")
    m.LFGListFrame = { SearchPanel = { SearchBox = {
        IsVisible = function() return true end,
        SetFocus = function() error("blocked by the client", 0) end,
    } } }
    NS.DebugLog:Clear()
    f.rangeBox:__fire("OnEnterPressed")
    assertEqual(logged(NS, "[Panel] search box focus refused: blocked by the client"), 1)
    NS.State.debug = false
    assertEqual(enter(f.levelBox, "99"), "", "nothing with logging off")
end)
