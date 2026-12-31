-- tests/test_settings_layout.lua — the General page's layout after item 020 (PG-LY): which row sits
-- on which tab, in what order, under which words.
--
-- Item 020 moves, regroups and relabels only. The first case is its guard: every stored path, its
-- type and its default, in /pgfe list order, pinned as they stood before the item's first edit, so
-- a moved key, a changed default or a lost or added setting fails here whatever else the item does.

local T = _G.PGFE_TEST
local test, assertEqual, assertTrue, assertFalse =
    T.test, T.assertEqual, T.assertTrue, T.assertFalse

-- The schema at HEAD before PG-LY (ff1650a): path, type, default. A color default is pinned as its
-- six-digit hex, the form defaults/Profile.lua's REGION_HEX writes it in.
local PINNED = {
    { "enabled",              "bool",  "true" },
    { "state.debugConsole",   "bool",  "false" },
    { "global.minimap.shown", "bool",  "true" },
    -- R7-PG: the Test mode box, a session row (nothing stored), composed after Minimap button.
    { "state.testMode",       "bool",  "false" },
    { "filtersActive",        "bool",  "true" },
    { "showRegionTags",       "bool",  "true" },
    { "regionColors.oce",     "color", "a330c9" },
    { "regionColors.la",      "color", "3399ff" },
    { "regionColors.chi",     "color", "ff4040" },
    { "regionColors.mex",     "color", "ff9f1c" },
    { "regionColors.bzl",     "color", "00ff98" },
    { "regionColors.eng",     "color", "ff4040" },
    { "regionColors.ger",     "color", "ff7c0a" },
    { "regionColors.fra",     "color", "ffff00" },
    { "regionColors.ita",     "color", "00ff98" },
    { "regionColors.spa",     "color", "3399ff" },
    { "regionColors.por",     "color", "8788ee" },
    { "regionColors.rus",     "color", "a330c9" },
    -- FF-2 (LibKa0s#98, Ka0sAddonsCommonTasks docs/2026-12-15-FADE_AND_FOLDED_MARKER/): the Window
    -- tab's three fade rows (O.FadeRows), between the Region tags and the Skin rows.
    { "window.fade",          "bool",  "true" },
    { "window.fadeIn",        "number", "0.2" },
    { "window.fadeOut",       "number", "0.2" },
    -- RV-PG (LibKa0s#167, v1.148.0): FadeRows' fourth row, Tool window scale, a new stored path.
    { "window.toolScale",     "number", "1" },
    -- PG-01 (the skinning rollout): the Skin tab's rows, appended last (settings/Panel.lua); the
    -- Font outline (LibKa0s v1.82.0, its default "hud" since v1.83.0) is the eighth.
    { "skin.source",          "string", "ka0s" },
    { "skin.skin",            "string", "ka0s" },
    { "skin.ignorePanel",     "bool",  "true" },
    { "skin.ignoreFonts",     "bool",  "false" },
    { "skin.font",            "string", "" },
    { "skin.texture",         "string", "" },
    { "skin.outline",         "string", "hud" },
    { "skin.pickerSeen",      "bool",  "false" },
    -- PGFE-3: the Blocked Leaders page's switch (settings/Blocklist.lua), after every General row.
    { "hideBlockedLeaders",   "bool",  "true" },
}

local function defaultText(row)
    local d = row.default
    if type(d) == "table" then
        local function byte(v) return math.floor(v * 255 + 0.5) end
        return ("%02x%02x%02x"):format(byte(d.r), byte(d.g), byte(d.b))
    end
    return tostring(d)
end

-- red under: any key, type or default change, or a row added, dropped or reordered in the schema
test("layout: every stored path, its type and its default are unchanged by item 020", function()
    local NS = T.newAddon()
    -- The rows with a path: a note row (XX-ADOPT) is text in the schema, not a setting.
    local schema = {}
    for _, row in ipairs(NS.addon.Settings.Schema) do
        if row.path then schema[#schema + 1] = row end
    end
    assertEqual(#schema, #PINNED, "the set of settings")
    for i, pin in ipairs(PINNED) do
        local row = schema[i]
        assertEqual(row.path, pin[1], "row " .. i .. "'s path")
        assertEqual(row.type, pin[2], pin[1] .. "'s type")
        assertEqual(defaultText(row), pin[3], pin[1] .. "'s default")
    end
end)

-- Render the General page as the client does and select one tab; answer the ctx.
local function openTab(NS, m, tab)
    local H = NS.addon.Settings.Helpers
    local p = m.__subcategories["General"]
    p:Show(); p:__fire("OnShow")
    local ctx = H.__panelFor("general")
    H.SelectTab("general", tab)
    return ctx
end

-- Every widget the tab drew, depth first, in draw order.
local function flatten(ctx)
    local out = {}
    local function walk(w)
        out[#out + 1] = w
        for _, c in ipairs(w.children or {}) do walk(c) end
    end
    for _, w in ipairs(ctx.scroll.children) do walk(w) end
    return out
end

local function firstIndex(list, pred)
    for i, w in ipairs(list) do if pred(w) then return i end end
end

test("layout: the region-tag switch leads the Region tags tab, unheaded, beside its colors", function()
    local NS, _, m = T.enableAddon{}
    local H = NS.addon.Settings.Helpers
    local row = H.FindSchema("showRegionTags")
    -- red under: showRegionTags left in FILTER_ROWS
    assertEqual(row.group, "Region tags")
    assertEqual(H.FindSchema("regionColors.oce").group, "Region tags")
    local all = flatten(openTab(NS, m, "Region tags"))
    local boxAt = firstIndex(all, function(w) return w.type == "CheckBox" end)
    local headAt = firstIndex(all, function(w) return w.type == "Heading" end)
    -- red under: renderRegionTab drawing the switch after the portal sections (or not at all)
    assertTrue(boxAt ~= nil, "the switch is drawn")
    assertEqual(all[boxAt].labelText, "Show region tags in the Group Finder")
    assertTrue(boxAt < headAt, "the switch comes before the first portal heading")
    local headings = {}
    for _, w in ipairs(all) do if w.type == "Heading" then headings[#headings + 1] = w.text end end
    -- red under: a "Display" heading over the switch; the old portal headings
    assertEqual(table.concat(headings, " | "), "Americas and Oceania (US realms) | Europe (EU realms)")
end)

test("layout: the color pickers say what each code means; the tag text is unchanged", function()
    local NS, _, m = T.enableAddon{}
    local labels = {}
    for _, w in ipairs(flatten(openTab(NS, m, "Region tags"))) do
        if w.type == "ColorPicker" then labels[#labels + 1] = w.labelText end
    end
    -- red under: the pickers labeled from NS.Regions.LABELS
    assertEqual(table.concat(labels, " | "),
        "OCE \226\128\148 Oceanic | LA \226\128\148 Los Angeles | CHI \226\128\148 Chicago"
        .. " | MEX \226\128\148 Latin America | BZL \226\128\148 Brazil"
        .. " | ENG \226\128\148 English | GER \226\128\148 German | FRA \226\128\148 French"
        .. " | ITA \226\128\148 Italian | SPA \226\128\148 Spanish | POR \226\128\148 Portuguese"
        .. " | RUS \226\128\148 Russian")
    assertEqual(NS.Regions.LABELS.oce, "OCE", "the Group Finder tag text")
end)

test("layout: Reset region tag colors resets the twelve colors only, never the switch", function()
    local NS, _, m = T.enableAddon{}
    local H = NS.addon.Settings.Helpers
    local button
    for _, w in ipairs(flatten(openTab(NS, m, "Region tags"))) do
        if w.type == "Button" then button = w end
    end
    -- red under: the old "Reset region colors" text
    assertEqual(button and button.text, "Reset region tag colors")
    H.Set("showRegionTags", false)
    H.Set("regionColors.oce", { r = 1, g = 1, b = 1, a = 1 })
    -- red under: the switch's row added inside REGION_ROWS
    NS.addon.Settings.ResetRegionColors()
    assertFalse(H.Get("showRegionTags"), "the switch is not a color")
    assertEqual(NS.RegionTags.Hex("oce"), "a330c9")
end)

test("layout: the Filters tab holds the extension's switch and says where the filters are", function()
    local NS, _, m = T.enableAddon{}
    local all = flatten(openTab(NS, m, "Filters"))
    local boxes, texts = {}, {}
    for _, w in ipairs(all) do
        if w.type == "CheckBox" then boxes[#boxes + 1] = w.labelText end
        if w.type == "Label" and type(w.text) == "string" and w.text ~= "" then texts[#texts + 1] = w.text end
    end
    -- red under: the old label, or showRegionTags still on the tab
    assertEqual(table.concat(boxes, " | "), "Enable the extension's filters")
    -- red under: the note row dropped from FILTER_ROWS
    assertEqual(texts[#texts], "The filter options are on the panel under Premade Groups Filter's window: "
        .. "open the Group Finder, choose Dungeons, and it appears below PGF's filters.")
end)

-- red under: addonName = NS.BRAND in settings/Panel.lua, whose Ka0s takes the label to 43 characters
test("layout: the Enable row names the addon within the 40-character label budget", function()
    local NS = T.newAddon()
    local label = NS.addon.Settings.Helpers.FindSchema("enabled").label
    assertEqual(label, "Enable Premade Groups Filter Extension")
    assertTrue(#label <= 40, "options-ui-§35's label budget")
end)

test("layout: the filters switch reads true on both surfaces", function()
    local NS = T.newAddon()
    local L = NS.L
    -- red under: the old "Use the extension's filters" strings, a form the glossary rules out
    -- (options-ui-§33), and a tooltip that said the dungeon checkboxes stay as they are
    assertEqual(L.FILTERS_ACTIVE, "Enable the extension's filters")
    assertEqual(L.MSG_INACTIVE, "The extension's filters are off; tick Enable the extension's filters first.")
    assertEqual(L.FILTERS_ACTIVE_TOOLTIP, "Turn the extension's filters on. While they are off, Apply is "
        .. "unavailable and this addon's block is out of Premade Groups Filter's advanced filter; your own "
        .. "text there is kept. Turning them off with the Dungeons filters open also puts the dungeon "
        .. "checkboxes back the way they were before you pressed Apply, and turning them on there writes the "
        .. "filters again. The same box is on the filter panel and on the General page > Filters. It does "
        .. "not turn the addon itself off. Default: on.")
    assertEqual(L.SHOW_REGION_TAGS_TOOLTIP, "Put the group leader's region tag (OCE, LA, CHI, ENG, GER, ...) "
        .. "in front of each Group Finder listing, and each applicant's tag in front of their name. Does "
        .. "nothing while PremadeRegions is loaded, which shows the same tag. Default: on.")
    assertEqual(L.REGIONS, "Server regions", "the panel's filter keeps its name")
end)

-- The pointer to Premade Groups Filter's own EllesmereUI skin (PG-06, DECISIONS D2): advice, not a
-- gate, and only while EllesmereUI is loaded. Drawn on the Skin tab under the library's rows
-- (settings rework 2026-12-09, D1); the Filters tab ends at its note row.
local PGF_SKIN_NAME = "Premade Groups Filter - EllesmereUI Skin"
local PGF_SKIN_URL = "https://www.curseforge.com/wow/addons/premade-groups-filter-ellesmereui"

-- The tab's non-empty labels in draw order, and its PGF skin link boxes (the Skin tab also draws
-- the library's Font and Texture boxes, so a box counts only while it holds the link).
local function tabTexts(NS, m, tab)
    local texts, boxes = {}, {}
    for _, w in ipairs(flatten(openTab(NS, m, tab))) do
        if w.type == "Label" and type(w.text) == "string" and w.text ~= "" then texts[#texts + 1] = w.text end
        if w.type == "EditBox" and w.text == PGF_SKIN_URL then boxes[#boxes + 1] = w end
    end
    return texts, boxes
end
local function filtersTexts(NS, m) return tabTexts(NS, m, "Filters") end
local function skinTexts(NS, m) return tabTexts(NS, m, "Appearance") end

test("layout: without EllesmereUI neither the Skin nor the Filters tab carries a PGF skin pointer", function()
    local NS, _, m = T.enableAddon{}
    for _, read in ipairs({ skinTexts, filtersTexts }) do
        local texts, boxes = read(NS, m)
        assertEqual(#boxes, 0)
        for _, t in ipairs(texts) do assertTrue(t:find(PGF_SKIN_NAME, 1, true) == nil, t) end
    end
end)

test("layout: under EllesmereUI the Skin tab names a missing PGF skin, with its link right under it", function()
    local NS, _, m = T.enableAddon{ mock = function(mm) mm.installEUI{ pgfSkin = "missing" } end }
    local texts, boxes = skinTexts(NS, m)
    -- red under: the Skin entry passed through without the wrapped render
    assertTrue(texts[#texts]:find(PGF_SKIN_NAME .. " is not installed", 1, true) ~= nil, texts[#texts])
    assertEqual(#boxes, 1, "the CurseForge link box")
    assertEqual(boxes[1].text, PGF_SKIN_URL)
end)

-- The Filters tab's pointer line (XX-ADOPT, LibKa0s#59). The first case was written against the
-- host-drawn line and holds on both sides of the move; the second pins the schema note row.
local POINTER = "The filter options are on the panel under Premade Groups Filter's window: "
    .. "open the Group Finder, choose Dungeons, and it appears below PGF's filters."

test("layout: the Filters pointer draws once, ends the Filters tab, and is no setting", function()
    local NS, _, m = T.enableAddon{ mock = function(mm) mm.installEUI{ pgfSkin = "missing" } end }
    local texts = filtersTexts(NS, m)
    local at, count
    count = 0
    for i, t in ipairs(texts) do
        if t == POINTER then at, count = i, count + 1 end
    end
    -- red under: both the note row and the host-drawn line, or neither
    assertEqual(count, 1, "the pointer draws once")
    -- red under: the skin advice left on the Filters tab, under the pointer
    assertEqual(at, #texts, "nothing follows the pointer on Filters")
    m.prints = {}
    NS.addon:OnSlashCommand("list")
    assertTrue(#m.prints > 0, "/pgfe list printed")
    for _, line in ipairs(m.prints) do
        -- red under: the row given a path, or /list walking it
        assertTrue(tostring(line):find("filter options are on the panel", 1, true) == nil, tostring(line))
    end
end)

-- The dim face is the library's (its own suites pin it); the mock's Label has no font string.
test("layout: the Filters pointer is a schema note row the page draws", function()
    local NS, _, m = T.enableAddon{}
    local Settings = NS.addon.Settings
    local note
    for _, row in ipairs(Settings.Schema) do
        if row.type == "note" and row.group == "Filters" then note = row end
    end
    -- red under: the line back in AFTER_GROUP[FILTER_GROUP]
    assertTrue(note ~= nil, "the schema carries the note")
    assertEqual(note.text, POINTER)
    assertEqual(note.group, "Filters")
    -- red under: Helpers.ValidateSchema asking a note for a label
    assertEqual(Settings.Helpers.ValidateSchema(), 0)
    -- red under: the row left out of the Filters group, or a skipRender on it
    assertEqual(filtersTexts(NS, m)[1], POINTER)
end)

test("layout: the link box selects on focus and leaves the pooled editbox frame as it found it", function()
    -- red under: a HookScript (it cannot be undone) or a field left on AceGUI's pooled frame.
    local NS, _, m = T.enableAddon{ mock = function(mm) mm.installEUI{ pgfSkin = "missing" } end }
    local AceGUI = m.LibStub("AceGUI-3.0")
    -- Every EditBox gets an inner editbox frame as AceGUI's pool hands it back, with AceGUI's own
    -- focus script on it. The Skin tab draws the library's boxes too; the link box's is the one
    -- checked.
    local highlights, aceFocus = {}, function() end
    local function ctor()
        AceGUI.WidgetRegistry.EditBox = nil
        local w = AceGUI:Create("EditBox")
        AceGUI.WidgetRegistry.EditBox = ctor
        local frame = m.CreateFrame("EditBox")
        frame.HighlightText = function(self) highlights[self] = (highlights[self] or 0) + 1 end
        frame:SetScript("OnEditFocusGained", aceFocus)
        w.editbox = frame
        return w
    end
    AceGUI.WidgetRegistry.EditBox = ctor
    local _, boxes = skinTexts(NS, m)
    AceGUI.WidgetRegistry.EditBox = nil
    assertEqual(#boxes, 1)
    local pooled = boxes[1].editbox
    pooled:__fire("OnEditFocusGained")
    assertEqual(highlights[pooled], 1, "focus selects the link")
    boxes[1]:Release()
    assertTrue(rawequal(pooled:GetScript("OnEditFocusGained"), aceFocus), "AceGUI's focus script is back")
    pooled:__fire("OnEditFocusGained")
    assertEqual(highlights[pooled], 1, "the next owner of the frame inherits nothing")
    for k in pairs(pooled) do
        assertTrue(type(k) ~= "string" or k:find("pgfe", 1, true) == nil, "field left on the frame: " .. tostring(k))
    end
end)

test("layout: under EllesmereUI the Skin tab names a disabled or loaded PGF skin, with no link", function()
    for state, words in pairs({ [false] = "is installed but disabled", [true] = "is loaded" }) do
        local NS, _, m = T.enableAddon{ mock = function(mm) mm.installEUI{ pgfSkin = state } end }
        local texts, boxes = skinTexts(NS, m)
        assertTrue(texts[#texts]:find(words, 1, true) ~= nil, texts[#texts])
        assertEqual(#boxes, 0)
    end
end)

-- The strip after the settings rework 2026-12-09 (D1, amendments 1 and 4). The Skin entry is a
-- copy of the library's with only its render wrapped: same key, so a stored active tab still
-- resolves, the library's label, and last.
-- red under: renderPGFSkinAdvice left on AFTER_GROUP[FILTER_GROUP]; the Skin entry rebuilt by hand
-- with another key or label; the advice drawn before the library's rows
test("layout: the General strip ends at Skin, and the skin advice follows the library's rows there", function()
    local NS, _, m = T.enableAddon{ mock = function(mm) mm.installEUI{ pgfSkin = "loaded" } end }
    local H = NS.addon.Settings.Helpers
    local lib = H.AppearanceTab({})
    local ftexts = filtersTexts(NS, m)
    assertEqual(ftexts[#ftexts], POINTER, "Filters ends at its note row")
    for _, t in ipairs(ftexts) do assertTrue(t:find(PGF_SKIN_NAME, 1, true) == nil, t) end
    assertEqual(lib.key, "Appearance")
    local ctx = openTab(NS, m, "Appearance")
    assertEqual(ctx.activeTab, "Appearance", "the Skin entry's key still resolves")
    local labels = {}
    for i, b in ipairs(ctx.__tabLayout.buttons) do labels[i] = b.__ka0sTabTipLabel end
    assertEqual(table.concat(labels, " | "),
        table.concat({ H.MASTER_GROUP, "Filters", "Region tags", "Window", lib.label }, " | "),
        "the strip, with the Window tab (FF-2) before the library's Skin label, last")
    local all, cond, advice = flatten(ctx)
    for i, w in ipairs(all) do
        local text = tostring(w.text or w.labelText or "")
        if text:find("is on in EllesmereUI's Third-Party Addons list", 1, true) then cond = cond or i end
        if text:find(PGF_SKIN_NAME .. " is loaded", 1, true) then advice = i end
    end
    assertTrue(cond ~= nil, "the library's conditions are drawn")
    assertTrue(advice ~= nil, "the advice is drawn")
    assertTrue(cond < advice, "the advice comes after the library's rows")
end)

-- options-ui-§21, Dependent rows: every color goes unread while the switch is off
-- (modules/RegionTags.lua), so each picker's tooltip ends with the switch's exact label.
-- red under: L.REGION_COLOR_TOOLTIP left without the "Needs <switch label>." tail
test("layout: every region color's tooltip ends by naming the switch it needs", function()
    local NS = T.newAddon()
    local tail = "Needs " .. NS.L.SHOW_REGION_TAGS .. "."
    local n = 0
    for _, row in ipairs(NS.addon.Settings.Schema) do
        if type(row.path) == "string" and row.path:find("^regionColors%.") then
            n = n + 1
            assertEqual(row.tooltip:sub(-#tail), tail, row.path)
        end
    end
    assertEqual(n, 12, "all twelve region colors")
end)

test("layout: the header Defaults describes the reset in Reset all settings' own words", function()
    local NS, _, m = T.enableAddon{}
    local H = NS.addon.Settings.Helpers
    local ctx = openTab(NS, m, H.MASTER_GROUP)
    -- red under: the host's own "Reset every %s setting to its default" string
    assertEqual(ctx.panel.defaultsTooltip, H.ResetAllTooltip())
    assertTrue(H.ResetAllTooltip() ~= "", "a real tooltip from the library")
end)

-- red under: the switch's tooltip without its default or the filters-off case, or the page's Defaults
-- not saying which profile it resets (options-ui-§32, §33)
test("layout: the Blocked Leaders page's tooltips say the default, the filters and the profile", function()
    local NS, _, m = T.enableAddon{}
    local H = NS.addon.Settings.Helpers
    assertEqual(H.FindSchema("hideBlockedLeaders").tooltip, "Hide every group whose leader is on your "
        .. "blocklist. The filter is part of this addon's block in Premade Groups Filter's Dungeons filter, "
        .. "so Apply once on the Dungeons panel; after that, blocking or unblocking a leader takes effect at "
        .. "once. Off: blocked leaders' groups show again, still marked Blocked by PGFE in their tooltip. "
        .. "They also show while the filters are off on the General page > Filters. The list itself is kept. "
        .. "Default: on.")
    local p = m.__subcategories["Blocked Leaders"]
    p:Show(); p:__fire("OnShow")
    assertEqual(p.defaultsTooltip, "Restore every Blocked Leaders setting on this profile to its default: "
        .. "Hide blocked leaders. The blocklist itself is kept.")
end)

-- ── the note gaps (LibKa0s#127, ISS-LK127) ──────────────────────────────────────────────────────

-- The scroll's direct children after the one at `i`.
local function nextChild(ctx, i) return ctx.scroll.children[i + 1] end

test("layout: each portal's preview line takes the schema row gap, and each heading one top gap", function()
    local NS, _, m = T.enableAddon{}
    local O = m.LibStub("LibKa0s-Options-1.0")
    local ctx = openTab(NS, m, "Region tags")
    local S = NS.addon.Settings
    local previews, headings = 0, 0
    for i, w in ipairs(ctx.scroll.children) do
        if w.type == "Label" and (w.text == S.RegionPreviewText("US") or w.text == S.RegionPreviewText("EU")) then
            previews = previews + 1
            local sp = nextChild(ctx, i)
            assertTrue(O.__isSpacer(sp), "a library spacer under the preview")
            -- red under: the hand-written AddSpacer(scroll, 6) after the preview
            assertEqual(sp.height, S.Helpers.ROW_VSPACER, "the preview's gap is the row gap")
        elseif w.type == "Heading" then
            headings = headings + 1
            local before = ctx.scroll.children[i - 1]
            assertTrue(O.__isSpacer(before), "one top gap above each portal heading")
            assertTrue(not O.__isSpacer(ctx.scroll.children[i - 2]), "never two")
        end
    end
    assertEqual(previews, 2); assertEqual(headings, 2)
    assertEqual(#T.flushNotes(ctx.scroll, nil, O.__isSpacer), 0, "no note sits flush on the control below it")
end)

test("layout: under EllesmereUI the missing-skin line sits one row gap above its link box", function()
    local NS, _, m = T.enableAddon{ mock = function(mm) mm.installEUI{ pgfSkin = "missing" } end }
    local ctx = openTab(NS, m, "Appearance")
    -- This instance's Options library: the kit's default reader is another load's.
    local O = m.LibStub("LibKa0s-Options-1.0")
    -- red under: renderPGFSkinAdvice's TextRow without gapBelow
    assertEqual(#T.flushNotes(ctx.scroll, nil, O.__isSpacer), 0, "the line is not flush on the link box")
end)
