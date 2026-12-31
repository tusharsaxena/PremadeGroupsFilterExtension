local _, NS = ...
-- modules/Panel.lua — the filter panel attached under PGF's dialog.
--
-- TEST MODE (R7-PG): `/pgfe test`, the Master controls box, the launcher entry and the skin picker's
-- preview turn on a session-only mode (THE TEST MODE, below) that shows the panel ALONE, centered on
-- UIParent, while PGF's dialog does not show it, looking exactly as it does docked (R7-PG2) but for
-- its marker: the library's amber test strip under the title band, or the mode word on the collapsed
-- title (THE TEST-MODE MARKER, below; TS-1 of docs/test-sim/2026-12-09/).
--
-- Built like PGF's own dialog (PGF UI/Dialog.xml: PortraitFrameTemplateMinimizable, the
-- ButtonFrameTemplateNoPortraitMinimizable border, portrait hidden, the dialog's strata) and its
-- filter rows (PGF UI/Templates.xml PremadeGroupsFilterBasicTemplate: a check button and a
-- GameFontHighlight title at x+35) (ratified: docs/ARCHITECTURE.md -> Documented deviations), and
-- painted by the skin (below). Anchored across the dialog's bottom edge,
-- so its width follows PGF's. Shown while the dialog is shown on the Dungeons category, or alone in
-- the test mode, and never while the addon is stood down; built lazily the first time it is wanted. Collapsed, only the title
-- strip is left.
--
-- The rows, their widgets and tooltips are modules/PanelRows.lua's (PGE-43), taken here from
-- NS.PanelRows.
--
-- THE FADE (LibKa0s#98, FF-2 of Ka0sAddonsCommonTasks docs/2026-12-15-FADE_AND_FOLDED_MARKER/): every
-- show and hide of the panel goes through the library's fader (NS.FadeSetShown, core/WidgetsSetup.lua)
-- with the General > Window settings, docked and alone alike, so it fades in when PGF's dialog
-- shows it or the test mode puts it up, and out when either lets it go; a show during a fade-out
-- reverses it. Panel.IsShown is the LOGICAL state (false from the start of a fade-out). An alone
-- panel stays where it stands while it fades out and docks once hidden (the frame's OnHide), so the
-- fade-out is seen rather than cut by a re-parent under PGF's hidden dialog. The panel is not a
-- protected frame and has no opacity setting: its resting alpha is 1. The rows, boxes and the test
-- strip inside it are parts of the window and never fade on their own.
--
-- ── THE SKIN: ONE FRAME, PAINTED ONCE (skinning-§1, §2; the rollout's PG-02, the follow-ups' PG-01) ─
--
-- Panel.frame, named FRAME_NAME, is painted once through NS.Skin at build (paint) and every call is
-- recorded, so the library replays each later switch onto it, Ka0s Default included: LibKa0s v1.81.0
-- retired the stock look under Ka0s Default (owner ruling R-2), and with it the never-painted metal
-- instance this panel kept beside a skinned twin (decision D-05). A player who wants the client's look
-- picks WoW Default. NS.Skin.OnLooksChanged, which the library fires after its repaint, refreshes the
-- panel, which re-writes the colors read from tokens: the locked boxes, the dimmed copy label, the
-- readout markup and the tooltip lines are read at write time, so no look value is typed here
-- (anti-pattern #107). The panel is a window, not the settings panel, so "Ignore settings panel"
-- leaves it skinned (D-01); "Ignore fonts" gives its strings their template faces, in the library.
-- Without the library the facade's primitives do nothing and the frame keeps the template's art.

local Panel = NS.Panel or {}
NS.Panel = Panel

local L = NS.L
local LEVEL = NS.Constants.LAYERS.LEVEL   -- the panel's level band: core/Constants.lua
local STRATA = NS.Constants.LAYERS.STRATA -- the panel alone (test mode): core/Constants.lua

local FRAME_NAME    = "PremadeGroupsFilterExtensionPanel"
local BORDER_LAYOUT = "ButtonFrameTemplateNoPortraitMinimizable"
local BODY_TOP      = -28
local BODY_BOTTOM   = 12
-- The skin's Checkbox draws its box this far inside the check button (modules/PanelRows.lua's CHECK_SIZE).
local CHECK_INSET   = 4

-- The rows and their widgets: modules/PanelRows.lua, which loads first (PGE-43, layout-§1).
local Rows = NS.PanelRows
local stoodDown, label, syncArrows = Rows.stoodDown, Rows.label, Rows.syncArrows
local updateReadout, updateRange = Rows.updateReadout, Rows.updateRange
local applySmart, isSmart, setLocked = Rows.applySmart, Rows.isSmart, Rows.setLocked
local setCopyEnabled, definePopups = Rows.setCopyEnabled, Rows.definePopups

-- ── layout and collapse ─────────────────────────────────────────────────────────────────────────

-- Collapsed, the panel shows only its title strip: the skin's title band and its marks.
-- Ka0s Default's title band, for a facade that names none (the degraded one, without the library).
local HEADER_H    = 30
-- The title-bar marks (LibKa0s#86; standalone-windows, *Title-bar controls*, v2.113.0): the strip
-- W.HeaderButtons builds (core/WidgetsSetup.lua's NS.HeaderButtons), right-aligned, left to right
-- the collapse toggle (the panel's one extra) · settings, and no close. One size, pitch and paint
-- path, NS.HEADER's: an 18px slot holding 12px art, PAD (6) in from the band's right end and GAP (6)
-- apart. The degraded strip (no library) is the toggle alone, wearing its glyph.
local MARK           = NS.HEADER
local GLYPH_COLLAPSE = "-"
local GLYPH_EXPAND   = "+"
-- The title's room past the marks: S.Header's gap between a control and the title.
local TITLE_GAP      = 4

-- The collapse toggle follows the stored state on every layout, because a profile switch changes
-- the state without a click: expanded it shows the collapse chevron (up) and says *Collapse*,
-- collapsed the expand chevron (down) and *Expand* (PGF's convention, UI/Dialog.lua
-- MaximizeMinimize). Written on a change only: every Refresh lands here.
local function syncCollapseMark(f, collapsed)
    local b = f.collapseMark
    if not b or b.collapsed == collapsed then return end
    b.collapsed = collapsed
    b.__words = collapsed and L.PANEL_EXPAND_TIP or L.PANEL_COLLAPSE_TIP
    b.__tip = b.__words
    local setArt = rawget(b, "SetArt")   -- a member WidgetsHeader 3 sets on its own marks only
    if type(setArt) == "function" then
        -- The library owns a mark's art: SetArt records it (GetArt) and keeps the crop and fit.
        setArt(b, collapsed and "chevron-down" or "chevron-up")   -- RV124A-PGFE, headersetart
    elseif b.icon then
        b.icon:SetTexture(NS.Icon(collapsed and "chevron-down" or "chevron-up"))
    elseif b.label then
        b.label:SetText(collapsed and GLYPH_EXPAND or GLYPH_COLLAPSE)
    end
end

-- The title band's inset and height, read off the band frame itself, S.Band(f) (LibKa0s
-- SkinPaintExtras 17, R5-PG1): Shell lays it on every paint `win.borderSize` in from a flat edge,
-- else 1, `title.height` high, and flush and 25px high while EllesmereUI paints this owner. The
-- library is the one place that geometry is worked out. Read live, so a switch moves what sits on
-- it. Without the library there is no band frame, and the band is Ka0s Default's: 1 in, HEADER_H.
local function bandRect(f)
    local band = f.band
    if band then
        local _, _, _, x = band:GetPoint(1)
        local h = band:GetHeight()
        if type(x) == "number" and type(h) == "number" and h > 0 then return x, h end
    end
    return 1, HEADER_H
end

-- The collapsed height: the band plus the edge above and below it, inset + h + inset (a switch to a
-- skin with another band refolds). Shell lays the band `inset` down and draws the edge inside the
-- frame, so the band's height alone ran the band `inset` px past the bottom edge (R5-PG2, images 59
-- to 61: a strip below the border in every skin). EllesmereUI's bar is flush: 0 + 25 + 0.
local function collapsedHeight(f)
    local inset, h = bandRect(f)
    return inset + h + inset
end

-- The header's click band: the title band's depth, capped at the body's top so a click in the
-- body's top gap never collapses the panel (a band deeper than BODY_TOP would reach into it).
local function headerClickHeight(inset, h)
    return math.min(inset + h, -BODY_TOP)
end

-- The header's click band covers the band up to the marks. With the library the marks and the title
-- are S.Header's (paint), which places them again on every switch; without it there is no band
-- frame, so each mark is put on Ka0s Default's band middle here, RIGHT at y = the band's middle, at
-- the offset the strip recorded, as S.Header would. Anchored only when the band moved: every
-- Refresh lands here.
local function placeHeader(f)
    local hb = f.headerButtons
    if not hb then return end
    local inset, h = bandRect(f)
    if f.placedInset == inset and f.placedBand == h then return end
    f.placedInset, f.placedBand = inset, h
    if not f.band then
        for _, e in ipairs(hb.right) do
            e.frame:ClearAllPoints()
            e.frame:SetPoint("RIGHT", f, "TOPRIGHT", -(inset + e.x), -(inset + h / 2))
        end
    end
    local hc = f.headerClick
    if not hc then return end
    hc:ClearAllPoints()
    hc:SetPoint("TOPLEFT", f, "TOPLEFT", 0, 0)
    hc:SetPoint("TOPRIGHT", f, "TOPRIGHT", -(inset + f.marksReach), 0)
    hc:SetHeight(headerClickHeight(inset, h))
end

-- ── THE TEST-MODE MARKER (preview-mode, *Where the strip sits*; TS-1 of docs/test-sim/2026-12-09/) ─
--
-- Alone, the panel is a window drawn for the test mode, and from standard v2.129.0 a surface the
-- test mode alone puts on screen owes the marker even when it draws live data (preview-mode, the
-- marker bullet; G-18 of the 2026-12-09 addon polish), so it carries the library's amber strip
-- (NS.TestStrip, built lazily the first time the panel stands alone), docked by the library under the
-- skin's title band (`dock = "title"`, the band frame S.Band answers, f.band), never anchored here
-- (anti-pattern #118). While it shows, the body and the unsupported line move down by the strip's
-- BodyOffset plus whatever part of the band reaches below the body's top (Ka0s Default's band ends
-- 31px down, the body starts 28px down), and the panel grows by the same drop, so no row is covered.
-- Collapsed alone, the strip goes with the body and the title carries the mode word, first
-- (L.PANEL_TITLE_TEST); alone with no strip (no library), the word stays on expanded too. Docked, the
-- plain title and no strip. The strip's right-click ends the mode through the schema seam, the one
-- switch every other surface writes.

-- The body's drop under a shown strip, else 0.
local function stripDrop(f)
    local s = f.testStrip
    if not (s and s:IsShown() and type(s.BodyOffset) == "function") then return 0 end
    local inset, h = bandRect(f)
    return s:BodyOffset() + math.max(0, inset + h + BODY_TOP)
end

-- The body and the unsupported line at their top less `drop`. Re-anchored on a change only.
local function layBody(f, drop)
    if f.bodyDrop == drop then return end
    f.bodyDrop = drop
    f.body:ClearAllPoints()
    f.body:SetPoint("TOPLEFT", 12, BODY_TOP - drop)
    f.body:SetPoint("BOTTOMRIGHT", -10, 8)
    f.unsupported:ClearAllPoints()
    f.unsupported:SetPoint("TOPLEFT", 14, BODY_TOP - drop)
end

local function buildStrip(f)
    if f.testStrip ~= nil or not f.band then return end
    f.testStrip = NS.TestStrip(f, {
        text = L.TEST_STRIP, kind = "test", L = { END_TEST = L.TEST_STRIP_END },
        onEnd = function() NS.SchemaRuntime.Set("state.testMode", false) end,
        dock = "title", titleBar = f.band, window = f,
    }) or false
end

-- The strip shown alone and expanded, the title's mode word alone and collapsed (or with no strip).
local function syncTestMarker(f, collapsed)
    local s = f.testStrip
    if s then s:SetShown(f.alone and not collapsed) end
    local word = f.alone and (collapsed or not s)
    local title = word and L.PANEL_TITLE_TEST:format(L.PANEL_TITLE) or L.PANEL_TITLE
    if f.titleText == title then return end
    f.titleText = title
    f:SetTitle(title)
end

local function applyLayout(f)
    local collapsed = NS.addon.db.profile.panelCollapsed == true
    local ok, missing = NS.Bridge.Check()
    syncTestMarker(f, collapsed)
    local drop = stripDrop(f)
    layBody(f, drop)
    f:SetHeight(collapsed and collapsedHeight(f) or f.expandedHeight + drop)
    placeHeader(f)
    syncArrows(f)
    syncCollapseMark(f, collapsed)
    f.body:SetShown(ok and not collapsed)
    f.unsupported:SetShown(not ok and not collapsed)
    if not ok then f.unsupported:SetText(L.PGF_UNSUPPORTED:format(missing)) end
    f.applyButton:SetEnabled(ok and NS.Filters.IsActive() and not f.alone)
    f.clearButton:SetEnabled(not f.alone)
end

local function setCollapsed(on)
    if not Panel.frame then return end
    if not stoodDown() then NS.addon.db.profile.panelCollapsed = on and true or false end
    if on then NS.CloseMenu() end   -- the menu is a shared popup: hiding its row does not reach it
    applyLayout(Panel.frame)
end

-- THE TIMING (PL-R-PremadeGroupsFilterExtension, MEASURE; LibKa0s DebugLogTiming 1). The panel's
-- first open ("panel open", the build and the first Refresh, against the 50 ms open budget), each
-- later show from hidden ("panel show"), the fold ("panel fold") and the test-mode start ("panel
-- test mode", with the build when it is the first) are each one TIMING line in `/pgfe debug` and a
-- count in the diagnostics' timing section; the transitions against the 16 ms budget. `timing` is
-- the one under way, so an outer timer (the test mode) is not doubled by UpdateVisibility's.
local timing

local function startTimer(name, kind)
    if timing then return nil end
    timing = NS.DebugLog:OpenTimer(name, kind)
    return timing
end

local function doneTimer(t)
    if not t then return end
    timing = nil
    t:Done()
end

-- The collapse toggle's click, and the header strip's: nothing while stood down.
local function toggleCollapsed()
    if stoodDown() then return end
    local t = startTimer("panel fold", "transition")
    setCollapsed(NS.addon.db.profile.panelCollapsed ~= true)
    doneTimer(t)
    if PlaySound and SOUNDKIT then PlaySound(SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON) end
end

-- The toggle's tooltip says nothing while the addon is stood down, as every other panel tooltip:
-- its words are put back on `__tip`, which the strip reads on each hover, only while standing up.
local function guardTip(b)
    local enter = b:GetScript("OnEnter")
    b:SetScript("OnEnter", function(self, ...)
        self.__tip = (not stoodDown()) and self.__words or nil
        if enter then return enter(self, ...) end
    end)
end

-- The title-bar marks through the strip (LibKa0s#86): the collapse toggle, then settings, and no
-- close. The template's close would hide the panel under a dialog that stays open, so it is hidden
-- and the strip builds none (`close = false`). The settings mark opens this addon's settings through
-- the opener the launcher registered (`settings` nil); PGF's dialog is FULLSCREEN, over the HIGH
-- settings window, so it is hidden first (`hideOnSettings`), and the docked panel, its child, with
-- it. `place = false`: S.Header (paint) places the marks on the band from the recorded offsets, and
-- placeHeader without the library. Each mark's color is the strip's: `icon.tint` at rest, `text.link`
-- under the pointer, through the owner's facade, recorded, so a switch repaints it.
local function buildMarks(f, dialog)
    if f.CloseButton then f.CloseButton:Hide() end
    local hb = NS.HeaderButtons(f, {
        frame = f, place = false, close = false, hideOnSettings = dialog,
        settingsTip = L.PANEL_SETTINGS_TIP,
        extras = { { key = "collapse", icon = "chevron-up", glyph = GLYPH_COLLAPSE,
            tip = L.PANEL_COLLAPSE_TIP, onClick = toggleCollapsed } },
    })
    f.collapseMark, f.settingsMark = hb.extras.collapse, hb.settings
    if f.collapseMark then guardTip(f.collapseMark) end
    local reach = 0
    for _, e in ipairs(hb.right) do reach = math.max(reach, e.x + MARK.SIZE) end
    f.marksReach = reach
end

-- The header strip toggles too (owner request): a click anywhere on the title band does what the
-- collapse toggle does. It spans the band from the left edge to just short of the marks
-- (placeHeader), so each mark keeps its own click; the title text above it takes no mouse, so clicks
-- reach this button.
local function buildHeaderClick(f)
    local b = CreateFrame("Button", nil, f)
    b:SetPoint("TOPLEFT", f, "TOPLEFT", 0, 0)
    b:SetPoint("TOPRIGHT", f, "TOPRIGHT", -(1 + f.marksReach), 0)
    b:SetHeight(headerClickHeight(1, HEADER_H))
    b:RegisterForClicks("LeftButtonUp")
    b:SetScript("OnClick", toggleCollapsed)
    f.headerClick = b
end

-- PortraitFrameTemplateMinimizable starts its TitleContainer 58px in from the left (room for the
-- portrait, hidden here) but only 24px in from the right (Blizzard SharedUIPanelTemplates.xml), so
-- the title sat ~17px right of center. Re-anchored the same distance in on both sides (titleInset):
-- TITLE_INSET, or the marks' reach plus TITLE_GAP where that is more, even on the whole header and
-- clear of the marks.
--
-- The template also anchors TitleText TOP 5px down that 20px container, which left the text about
-- 4px above the arrow on the 30px band (R5-PG1, images 42 and 43). So the container takes Ka0s
-- Default's band (1px down, HEADER_H high) and the text LEFT and RIGHT on it, which is its vertical
-- middle: the degraded install's header. With the library, S.Header (paint) then anchors the text to
-- the band frame itself by `title.align`, in every skin, a LEFT title TITLE_INSET in.
local TITLE_INSET = 24

local function titleInset(f) return math.max(TITLE_INSET, f.marksReach + TITLE_GAP) end

local function centerTitle(f)
    local tc = f.TitleContainer
    if type(tc) ~= "table" or not tc.ClearAllPoints then return end
    local inset = titleInset(f)
    tc:ClearAllPoints()
    tc:SetPoint("TOPLEFT", f, "TOPLEFT", inset, -1)
    tc:SetPoint("TOPRIGHT", f, "TOPRIGHT", -inset, -1)
    tc:SetHeight(HEADER_H)
    local title = tc.TitleText
    if type(title) ~= "table" or not title.ClearAllPoints then return end
    title:ClearAllPoints()
    title:SetPoint("LEFT", tc, "LEFT", 0, 0)
    title:SetPoint("RIGHT", tc, "RIGHT", 0, 0)
end

-- A host-matched surface (frame-layering-§1): the panel takes PGF's dialog strata by reading it,
-- so a PGF release that moves its dialog takes the panel along; a dialog that cannot say leaves it
-- inheriting, as a child does. Its level is the dialog's + LEVEL.ABOVE_HOST, set before any of the
-- panel's own frames are built, so they are born in the band core/Constants.lua names.
local function layerWithDialog(f, dialog)
    local strata = type(dialog.GetFrameStrata) == "function" and dialog:GetFrameStrata()
    if type(strata) == "string" then f:SetFrameStrata(strata) end
    local dialogLevel = type(dialog.GetFrameLevel) == "function" and dialog:GetFrameLevel()
    if type(dialogLevel) == "number" then f:SetFrameLevel(dialogLevel + LEVEL.ABOVE_HOST) end
end

-- ── the paint ───────────────────────────────────────────────────────────────────────────────────

-- Every font string of `frame`, the role each takes: the dimmed notes `disabled`, the copy label its
-- face only (`body` or dimmed, dimText's), every other label and the readout `body`. Bare S.Text, never
-- `{ panel = true }`: the panel is a window, so it keeps the skin under Ignore settings panel (D-01).
local function paintTexts(S, f, frame)
    for _, r in ipairs({ frame:GetRegions() }) do
        if type(r) == "table" and r.IsObjectType and r:IsObjectType("FontString") then
            if r == f.copyLabel then S.Font(r)
            elseif r == f.unsupported or r == f.regionsUnsupported then S.Text(r, "disabled")
            else S.Text(r, "body") end
        end
    end
end

-- The panel through the owner's facade, once, at build: each call is recorded, so the library replays
-- it on every later switch (and hands it to EllesmereUI's facade under the eui source). The template's
-- border, its Bg and the title streaks fade under the skin's window (`stock` is the list of template
-- art to fade, under every skin); the template's title takes the title role. The title-bar marks are
-- the strip's (buildMarks), which painted them as it built them: no box under them, one paint path
-- with every Ka0s window's marks (LibKa0s#86). The panel's own SetScript calls all ran in the
-- builders, before any primitive hooked a script.
local function paint(f)
    local S = NS.Skin
    S.Shell(f, { stock = { f.Bg, f.TopTileStreaks } })
    local title = type(f.TitleContainer) == "table" and f.TitleContainer.TitleText
    if title then S.Text(title, "title") end
    -- The header on the band (R5-PG1): S.Band is the band Shell lays, as a frame (nil without the
    -- library); S.Header anchors the title by `title.align` and the marks RIGHT at the offsets the
    -- strip recorded, both at y 0 on the band, so both sit on its middle. Recorded, so every switch
    -- lays and places them again.
    f.band = S.Band(f)
    S.Header(f, { title = title or nil, inset = TITLE_INSET, right = f.headerButtons.right })
    S.Checkbox(f.activeCheck, { borderInset = CHECK_INSET })
    for _, cb in pairs(f.checks) do S.Checkbox(cb, { borderInset = CHECK_INSET }) end
    for _, box in ipairs({ f.levelBox, f.ageBox, f.rangeBox }) do S.EditBox(box) end
    for _, b in ipairs({ f.saveButton, f.saveAsButton, f.deleteButton, f.applyButton, f.clearButton }) do
        S.Button(b)
    end
    paintTexts(S, f, f)
    paintTexts(S, f, f.body)
end

-- DOCKED: flush under the dialog, its child, so it shows and hides with it, at the dialog's width
-- and effective scale; a flat window sits on its rect, in the dialog's strata and level band.
-- ALONE (test mode): UIParent's child, centered, at STRATA.ALONE so the skin picker (DIALOG)
-- previewing on it stays in front, and otherwise exactly the docked panel (R7-PG2, smoke round 7
-- images 71 to 74): the same title, header, paint and rows, at the docked width and scale. The width
-- is the one it last showed docked at, else the dungeon panel's (Bridge.DockedWidth), else
-- DOCKED_W; never the hidden dialog's GetWidth, which is PGF's template 300 until the dialog shows
-- the dungeon panel, and the rows, built for 420, overlapped at it. The scale is the dialog's
-- effective scale over UIParent's (the dialog is a PVEFrame child), read live: a hidden frame still
-- answers it. The skin's paint is all anchored to the frame (S.Shell's bands, S.Band, S.Header), so it
-- moves with it; Panel.UpdateVisibility refreshes the layout after every switch.
local DOCKED_W = 420   -- PGF UI/DungeonPanel.lua:110, when the bridge cannot say
local function dock(f, dialog)
    f:SetParent(dialog)
    layerWithDialog(f, dialog)
    f:SetScale(1)
    f:ClearAllPoints()
    f:SetPoint("TOPLEFT", dialog, "BOTTOMLEFT", 0, 0)
    f:SetPoint("TOPRIGHT", dialog, "BOTTOMRIGHT", 0, 0)
    f.alone = false
    if f.testStrip then f.testStrip:Hide() end
end

local function positive(n) return type(n) == "number" and n > 0 and n or nil end

local function effectiveScale(frame)
    return frame and type(frame.GetEffectiveScale) == "function" and positive(frame:GetEffectiveScale())
end

-- The dialog's effective scale over UIParent's: the scale the docked panel drew at.
local function dockedScale(dialog)
    local d, ui = effectiveScale(dialog), effectiveScale(UIParent)
    return (d and ui) and d / ui or 1
end

local function standAlone(f, dialog)
    f:SetParent(UIParent)
    f:SetFrameStrata(STRATA.ALONE)
    f:SetScale(dockedScale(dialog))
    f:ClearAllPoints()
    f:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
    f:SetWidth(f.dockedWidth or NS.Bridge.DockedWidth() or DOCKED_W)
    f.alone = true
    buildStrip(f)
end

local function buildFrame(dialog)
    local f = CreateFrame("Frame", FRAME_NAME, dialog, "PortraitFrameTemplateMinimizable")
    -- First, before any row is built: every pixel watch under the panel stops at it, so the flat
    -- dropdowns write no SetScale hook onto PGF's dialog or PVEFrame (core/CoreSetup.lua).
    NS.PixelStop(f)
    layerWithDialog(f, dialog)
    f:SetBorder(BORDER_LAYOUT)
    f:SetPortraitShown(false)
    f:SetTitle(L.PANEL_TITLE)
    f.titleText = L.PANEL_TITLE
    f:EnableMouse(true)
    dock(f, dialog)
    f.checks = {}
    local body = CreateFrame("Frame", nil, f)
    body:SetPoint("TOPLEFT", 12, BODY_TOP)
    body:SetPoint("BOTTOMRIGHT", -10, 8)
    f.body, f.bodyDrop = body, 0   -- layBody re-anchors it under a shown test strip
    local y = 0
    for _, build in ipairs(Rows.BUILDERS) do y = build(f, body, y) end
    f.expandedHeight = -BODY_TOP - y + BODY_BOTTOM
    f.dropdowns = { f.regionSelect, f.playstyleSelect, f.compositionSelect, f.presetDropdown }
    f.unsupported = label(f, "", 14, BODY_TOP, "GameFontDisable")
    f:HookScript("OnHide", function()
        NS.CloseMenu()
        -- An alone panel that faded out docks once hidden, unless the test mode still wants it alone
        -- (UIParent hidden by Alt-Z hides it too).
        if f.alone and not Panel.IsTestMode() then dock(f, NS.Bridge.GetDialog()) end
    end)
    buildMarks(f, dialog)
    centerTitle(f)
    buildHeaderClick(f)
    paint(f)
    f.pxScale = dockedScale(dialog)
    return f
end

-- A skin change (the library fires it after the repaint): the panel is refreshed, which re-writes the
-- colors read from tokens and refolds a collapsed panel to the new title band. Nothing while stood
-- down; the stand-up's UpdateVisibility refreshes.
local function onLooksChanged()
    if not Panel.frame or stoodDown() then return end
    Panel.Refresh()
end

-- ── public surface ──────────────────────────────────────────────────────────────────────────────

--- Build the panel under PGF's dialog. Idempotent.
--- @return table|nil frame  nil when PGF's dialog is absent
function Panel.Create()
    if Panel.frame then return Panel.frame end
    local dialog = NS.Bridge.GetDialog()
    if not dialog then return nil end
    definePopups()
    -- The skin's listener goes in with the panel (no panel, nothing to follow before it).
    NS.Skin.OnLooksChanged(onLooksChanged)
    Panel.frame = buildFrame(dialog)
    Panel.frame:Hide()   -- UpdateVisibility shows it
    Panel.Refresh()
    return Panel.frame
end

--- Re-read the filter options into every widget and rebuild the readout. With Smart on, the key
--- level is recomputed first.
function Panel.Refresh()
    local f = Panel.frame
    if not f then return end
    applySmart()
    local filters = NS.Filters.Get()
    for key, cb in pairs(f.checks) do cb:SetChecked(filters[key] and true or false) end
    f.activeCheck:SetChecked(NS.Filters.IsActive())
    f.levelBox:SetText(tostring(filters.keyLevel or ""))
    setLocked(f.levelBox, filters.smartKeyLevel == true)
    f.ageBox:SetText(tostring(filters.maxAge or ""))
    f.regionSelect.RefreshSummary()
    f.playstyleSelect.RefreshSummary()
    f.compositionSelect.RefreshSummary()
    setCopyEnabled(f, filters.keyTargeting == true)
    local selected = NS.Presets.GetSelected() ~= nil
    f.saveButton:SetEnabled(selected)
    f.deleteButton:SetEnabled(selected)
    f.presetDropdown:RefreshPresets()
    updateReadout(f)
    updateRange(f)
    applyLayout(f)
    -- After SetChecked: the accent ring follows the box (PGFE-28, modules/PanelAccent.lua).
    NS.PanelAccent.Sync(f)
end

-- ── THE TEST MODE (R7-PG; preview-mode, skinning-§10) ──────────────────────────────────────────
--
-- Session-only: the flag lives here and never in SavedVariables. Every surface writes the schema's
-- session row `state.testMode` (settings/Schema.lua), whose set is Panel.SetTestMode, so the verb,
-- the Master controls box, the launcher entry and the skin picker's preview stay one switch. While it
-- is on and the dialog does not show the panel, the panel shows alone (standAlone) with the current
-- filters; the dialog showing it docks it as before, and the mode stays on. Refused in combat and
-- ended when combat starts: PLAYER_REGEN_DISABLED is heard on NS.addon (OnTestModeCombat,
-- events-frames-taint-§1: no private frame in an addon that embeds AceEvent), registered only while
-- the mode is on, so nothing listens in combat at rest (the performance-§12 exemption). Reset all
-- settings ends it (the row's default), and so does the stand-down.
local testMode = false

local function endOnCombat()
    if not testMode then return end
    NS.SchemaRuntime.Set("state.testMode", false)
    NS.Print(L.TEST_MODE_COMBAT_END)
end

--- PLAYER_REGEN_DISABLED on NS.addon, while the test mode is on. Reached with the mode off (after
--- the stand-down), endOnCombat returns at once.
function NS.addon.OnTestModeCombat() endOnCombat() end

local function watchCombat(on)
    if on then
        NS.SafeRegisterEvent(NS.addon, "PLAYER_REGEN_DISABLED", "OnTestModeCombat", NS.rejectedEvents)
    else
        NS.addon:UnregisterEvent("PLAYER_REGEN_DISABLED")
    end
end

--- Is the test mode on? The Test mode box, the launcher and the picker's isActive read this.
function Panel.IsTestMode() return testMode end

--- Does PGF's dialog show the panel: shown, maximized, on the Dungeons category (its active panel
--- is the dungeon panel), the addon standing up?
local function dialogShowsPanel()
    return not stoodDown() and NS.Bridge.IsDialogShown() and NS.Bridge.IsDungeonCategory()
        and NS.Bridge.IsDungeonPanelActive()
end

--- Is the panel on screen, or is the dialog showing it (built on its next visibility pass)? The
--- picker's isShown: a panel the dialog shows needs no test mode under the picker.
function Panel.IsShown()
    if dialogShowsPanel() then return true end
    return Panel.frame ~= nil and NS.FadeShown(Panel.frame)
end

-- A refused start: the guard goes to the log, the line (or nil) to the caller.
local function refuseTest(guard, line)
    NS.Debug("Panel", "test mode refused: %s", guard)
    return false, line
end

--- Turn the test mode on or off. Answers true, or false and the line saying why it is refused
--- (stood down, in combat, or no PGF dialog to build the panel from). Reached through the schema
--- seam's `state.testMode` row, never called by a surface directly.
function Panel.SetTestMode(on)
    on = on and true or false
    if on == testMode then return true end
    local t
    if on then
        if stoodDown() then return refuseTest("stoodDown", nil) end
        if InCombatLockdown() then return refuseTest("inCombat", L.TEST_MODE_COMBAT) end
        t = startTimer("panel test mode", "transition")
        if not Panel.Create() then
            if t then timing = nil end
            return refuseTest("noDialog", L.TEST_MODE_NO_DIALOG)
        end
    end
    testMode = on
    watchCombat(on)
    NS.Debug("Panel", "test mode %s", on and "on" or "off")
    Panel.UpdateVisibility()
    doneTimer(t)
    return true
end

--- Shown docked iff the dialog shows it (dialogShowsPanel); else shown alone while the test mode is
--- on; else hidden, and docked again. The Bridge.HookDialog callback; also runs on
--- PLAYER_ENTERING_WORLD and on every test-mode change.
-- The placement decision: docked (the dialog shows the panel), alone (the test mode, the dialog not
-- showing it), or neither (hidden).
local function placement()
    local docked = dialogShowsPanel()
    local alone = not docked and testMode and not stoodDown()
    return docked, alone and true or false
end

-- Move the frame between docked and alone when the decision changed. Only for a panel that is
-- wanted: a panel being let go keeps its place for its fade-out (dockOnceHidden).
local function transition(f, dialog, alone)
    if alone and not f.alone then standAlone(f, dialog)
    elseif not alone and f.alone then dock(f, dialog) end
end

-- After a hide: an alone panel the hide already took off screen (no fade, or a frame that was not
-- shown) docks now; one still fading out docks from its OnHide (buildFrame).
local function dockOnceHidden(f, dialog)
    if f.alone and not f:IsShown() then dock(f, dialog) end
end

-- Docked and shown, the dialog's width is the panel's: kept for the panel alone (standAlone).
local function keepDockedWidth(f, dialog)
    local w = type(dialog.GetWidth) == "function" and dialog:GetWidth()
    f.dockedWidth = positive(w) or f.dockedWidth
end

-- Why the panel is not shown: the checks of dialogShowsPanel, asked again for the debug line.
local function hiddenLine()
    if stoodDown() then return "hidden: the addon is off" end
    if not NS.Bridge.IsDialogShown() then return "hidden: Premade Groups Filter's window is closed" end
    if not NS.Bridge.IsDungeonCategory() then return "hidden: another category" end
    return "hidden: minimized"
end

-- Written on a change only: the dialog hook and PLAYER_ENTERING_WORLD re-run this often. The gate is
-- asked first, so nothing is looked up while logging is off.
local function logVisibility(alone, want)
    if not (NS.State and NS.State.debug) then return end
    local line = want and "shown" or hiddenLine()
    if alone then line = "shown alone (test mode)" end
    NS.DebugChanged("panel.vis", "Panel", line)
end

-- The dialog's effective scale is above the pixel stop, so a change to it reaches no hook: re-lay the
-- pixel edges when the scale the panel draws at differs from the one they were laid at. A compare,
-- not a re-lay, on the many calls where nothing moved (the dialog hook, PLAYER_ENTERING_WORLD).
local function relayPixels(f, dialog)
    local s = dockedScale(dialog)
    if s == f.pxScale then return end
    f.pxScale = s
    NS.RefreshPixels()
end

function Panel.UpdateVisibility()
    local docked, alone = placement()
    local want = docked or alone
    local t
    if want and not Panel.frame then
        t = startTimer("panel open", "open")
    elseif want and Panel.frame and not NS.FadeShown(Panel.frame) then
        t = startTimer("panel show", "transition")
    end
    if want and not Panel.frame then Panel.Create() end
    if not Panel.frame then
        if t then timing = nil end
        logVisibility(alone, want)
        return
    end
    local f = Panel.frame
    local dialog = NS.Bridge.GetDialog()
    if want then transition(f, dialog, alone) end
    if docked then keepDockedWidth(f, dialog) end
    NS.FadeSetShown(f, want)
    if want then relayPixels(f, dialog) else dockOnceHidden(f, dialog) end
    logVisibility(alone, want)
    if want then Panel.Refresh() end
    doneTimer(t)
end

--- Load a preset into the filter options and show it as selected (the dropdown's setSelected),
--- printing the one note on Premade Groups Filter's part when it was not written (PGFE-27).
function Panel.SelectPreset(name)
    if stoodDown() then return end
    local ok, note, arg = NS.Presets.Load(name)
    if not ok then return end
    NS.Presets.Report(note, arg)
    Panel.Refresh()
end

-- ── events, stand-down, hooks ───────────────────────────────────────────────────────────────────

local addon = NS.addon

-- Season data arrived or changed: Smart recomputes the level (the panel need not exist), then the
-- readout is rebuilt. The level box and copy box are rewritten only under Smart, so a level the
-- player is typing is not overwritten. The season is read once and shared by both (PGE-47), and
-- only when something needs it: a hidden panel is left alone, because UpdateVisibility's Refresh
-- rebuilds the readout and the boxes as it shows the panel.
function addon.OnPanelSeasonData()
    if stoodDown() then return end
    local f = Panel.frame
    local shown = f ~= nil and NS.FadeShown(f)
    if not shown and not isSmart() then return end
    local dungeons = NS.Season.GetDungeons() or false
    NS.Filters.ApplySmartLevel(dungeons)
    if not shown then return end
    if isSmart() then
        f.levelBox:SetText(tostring(NS.Filters.Get().keyLevel or ""))
        updateRange(f)
    end
    updateReadout(f, dungeons)
end

-- A loading screen re-arms the season-data request, so one lost on the way recovers here.
function addon.OnPanelEnteringWorld()
    NS.Season.ResetRequest()
    Panel.UpdateVisibility()
end

NS.FEATURE_EVENTS[#NS.FEATURE_EVENTS + 1] = { "CHALLENGE_MODE_MAPS_UPDATE", "OnPanelSeasonData" }
NS.FEATURE_EVENTS[#NS.FEATURE_EVENTS + 1] = { "CHALLENGE_MODE_COMPLETED", "OnPanelSeasonData" }
NS.FEATURE_EVENTS[#NS.FEATURE_EVENTS + 1] = { "MYTHIC_PLUS_CURRENT_AFFIX_UPDATE", "OnPanelSeasonData" }
NS.FEATURE_EVENTS[#NS.FEATURE_EVENTS + 1] = { "PLAYER_ENTERING_WORLD", "OnPanelEnteringWorld" }
NS.STAND_DOWN[#NS.STAND_DOWN + 1] = function()
    -- The tooltip handlers gate on the stand-down, so OnLeave can no longer hide a tooltip the
    -- panel showed: hide it here, when its owner is the panel or a frame inside it. The walk stops
    -- at a frame whose GetParent answers itself.
    if Panel.frame and GameTooltip and GameTooltip.GetOwner then
        local o = GameTooltip:GetOwner()
        while o and o ~= Panel.frame do
            local p = o:GetParent()
            if p == o then o = nil else o = p end
        end
        if o then GameTooltip:Hide() end
    end
    -- The test mode ends with the addon (its watch let go of), and the panel fades out and docks
    -- again (at once when the hide was instant, else from its OnHide).
    testMode = false
    watchCombat(false)
    if Panel.frame then
        NS.FadeHide(Panel.frame)
        dockOnceHidden(Panel.frame, NS.Bridge.GetDialog())
    end
    -- Re-arm the visibility line, so the stand-up's "shown" is written rather than held as a
    -- repeat. DebugForget is on the instance only (core/DebugLogSetup.lua publishes no bare name).
    NS.DebugLog.DebugForget("panel.vis")
end
NS.STAND_UP[#NS.STAND_UP + 1] = Panel.UpdateVisibility

-- Installed at FILE LOAD (hooks at load; never AceHook). The callback returns at once while stood
-- down (the stand-down already hid the panel; the stand-up re-runs UpdateVisibility). Whether the
-- hook went in is kept on Panel.dialogHooked, for Diagnostics.
Panel.dialogHooked = NS.Bridge.HookDialog(function()
    if stoodDown() then return end
    Panel.UpdateVisibility()
end)
