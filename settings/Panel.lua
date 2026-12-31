local addonName, NS = ...
-- settings/Panel.lua — the landing page body and the General page (Master controls, Filters,
-- Region tags, Window, Skin).
--
-- The landing page is the host's own buildMain (logo, notes, slash command list) and draws no tab
-- strip (options-ui-§5/§13). The General page renders through the tabbed renderer, in five
-- tabs: `Master controls`, composed from one declaration and holding only its mandated rows
-- (options-ui-§15); `Filters`, the extension's filters switch and a line saying where the filter
-- options are (the attached panel); `Region tags`, the region-tag switch leading the tags'
-- colors, each portal's preview line ending in the unknown realm's mark (TS-2); `Window`, the fade settings and
-- Tool window scale; and `Skin`, the library's Skin tab over the skin.* rows (core/SkinSetup.lua), last,
-- followed while EllesmereUI is loaded by a pointer to Premade Groups Filter's own EllesmereUI
-- skin. The addon draws no positionable frame of its own -- the filter panel is anchored to PGF's
-- dialog -- so the block is frameless (no scale, alpha, lock or reset position) and carries no
-- visibility row: when the panel shows is decided by PGF's dialog and category, not by a setting
-- (ratified: docs/ARCHITECTURE.md -> Documented deviations). Its test mode (R7-PG) shows that
-- panel on its own: the Test mode box.

local PGFE     = NS.addon
local Settings = PGFE.Settings
local Helpers  = Settings.Helpers
local C        = NS.C
local L        = NS.L

-- The landing page's logo: a larger render of the launcher logo, in the same folder.
local MAIN_LOGO_TEXTURE = ("Interface\\AddOns\\%s\\media\\logos\\premadegroupsfilterextension.logo.tga"):format(addonName)

-- The landing page body, through the library's builder (options-ui-§5): logo (at the library's
-- 300x300 default, so no logoSize), the TOC notes line,
-- then the Slash Commands heading and one row per NS.COMMANDS entry. It replaced a private copy
-- that drew the logo as a texture straight on a pooled AceGUI SimpleGroup frame and never took it
-- off: after a re-render the frame came back as another SimpleGroup (the spacer under the heading)
-- still carrying the logo, so the page showed it twice. The builder keeps one texture per frame
-- and hides it in the group's OnRelease.
function Helpers.BuildMainContent(ctx)
    Helpers.BuildLandingPage(ctx, {
        logo     = MAIN_LOGO_TEXTURE,
        notes    = function() return NS.Meta("Notes") or "" end,
        sections = { {
            heading = NS.L["Slash Commands"],
            rows    = function()
                local Sl = NS.SlashCommands
                return Sl and Sl:LandingRows() or {}
            end,
        } },
    })
end

local function showResetPopup()
    Settings.EnsureResetPopup()
    NS.ShowPopup("PREMADEGROUPSFILTEREXTENSION_RESET_ALL")
end

local MASTER_ROWS, MASTER_TAIL = Helpers.MasterControls{
    prefix           = "",
    page             = "general",
    addonName        = NS.BRAND_SHORT,   -- with Ka0s the Enable label passes 40 characters (options-ui-§35)
    frameless        = true,
    omit             = { visibility = true },
    debugConsolePath = "state.debugConsole",
    minimapPath      = "global.minimap.shown",
    -- The test mode (R7-PG): a session row whose set is modules/Panel.lua's switch
    -- (settings/Schema.lua binds it). Frameless packing: it opens its own line. The library's row
    -- declares default = false (OptionsComposeMaster minor 2), so Reset all settings ends the mode.
    testModePath     = "state.testMode",
    notes            = { testMode = L["Here it shows the filter panel on its own in the middle of the screen, with your current filters. Apply and Clear need Premade Groups Filter's window, so they wait until you open it."] },
    defaults         = { enabled = C.PROFILE.enabled, debugConsole = false },
    onResetAll       = showResetPopup,
}

-- The Enable row drives the latch: the same Set the CLI, the launcher and a profile switch make.
local MASTER_HOOKS = {
    enabled = function(v)
        if NS.Lifecycle then NS.Lifecycle:Set(NS.HOLD_DISABLED, not v) end
    end,
}

for _, row in ipairs(MASTER_ROWS) do
    row.section  = "general"
    row.onChange = MASTER_HOOKS[row.path]
end
Settings.StampClosureRows(MASTER_ROWS)
NS.SchemaRuntime.AddRows(MASTER_ROWS, 1)

-- ── Filters (the General page's second tab) ─────────────────────────────────────────────────────
--
-- The extension's filters switch, in its own group so its own tab (options-ui-§13): a feature
-- switch, not a Master controls row (options-ui-§15). Added right after MASTER_ROWS, so the tab
-- sits second. The filter options themselves are on the attached
-- panel, not in the schema (settings/Schema.lua), so the tab says where in a note row: text in the
-- schema, with no path, so `/pgfe list` and the resets skip it (LibKa0s Options, the `note` row).
local FILTER_GROUP = L["Filters"]
local REGION_GROUP = L["Region tags"]
local FILTER_ROWS = {
    -- The attached panel's first box. Separate from Enable: this one leaves the panel up and only
    -- takes the filters out of PGF.
    { path = "filtersActive", type = "bool", default = C.PROFILE.filtersActive,
      page = "general", section = "general", group = FILTER_GROUP,
      label = NS.L.FILTERS_ACTIVE, tooltip = NS.L.FILTERS_ACTIVE_TOOLTIP,
      onChange = function(v) NS.Apply.OnFiltersToggled(v and true or false) end },
    { type = "note", page = "general", section = "general", group = FILTER_GROUP,
      text = L["The filter options are on the panel under Premade Groups Filter's window: open the Group Finder, choose Dungeons, and it appears below PGF's filters."] },
}
Settings.StampClosureRows(FILTER_ROWS)
NS.SchemaRuntime.AddRows(FILTER_ROWS)

-- ── Region tags (the General page's third tab) ──────────────────────────────────────────────────
--
-- The region tag on Group Finder rows and applicants (modules/RegionTags.lua), switched on or off
-- by the tab's leading row, drawn unheaded above the portals (options-ui-§7). Read on every row
-- paint, so it needs no onChange: the next search or list refresh shows the change. Its OWN row
-- list, added before REGION_ROWS and never inside it: Settings.ResetRegionColors walks
-- REGION_ROWS, and Reset region tag colors resets the twelve colors, not this switch. Added
-- right after FILTER_ROWS, so its place in `/pgfe list` stays where it was.
local TAG_SWITCH_PATH = "showRegionTags"
local TAG_SWITCH_ROWS = {
    { path = TAG_SWITCH_PATH, type = "bool", default = C.PROFILE.showRegionTags,
      page = "general", section = "general", group = REGION_GROUP,
      label = L.SHOW_REGION_TAGS, tooltip = L.SHOW_REGION_TAGS_TOOLTIP },
}
Settings.StampClosureRows(TAG_SWITCH_ROWS)
NS.SchemaRuntime.AddRows(TAG_SWITCH_ROWS)

-- One color row per region bucket, `regionColors.<key>` (profile), so the tag colors go through
-- the schema like every other setting: the panel's picker, `/pgfe get|set|reset regionColors.oce`
-- and both resets. No alpha: a |c escape has none. Read on every row paint (modules/RegionTags.lua
-- caches the hex per stored table), so no onChange: the next search or list refresh shows it.
-- The tab is a host tab: per portal a heading, a line of every tag in its current color, then the
-- portal's pickers three to a line; a button under both puts the twelve defaults back. A
-- picker's label spells its code out (the REGION_PICKER_ locale keys); NS.Regions.LABELS stays
-- the tag text the Group Finder and the attached panel draw. Every color goes unread while the
-- switch is off, so L.REGION_COLOR_TOOLTIP ends with the dependent-row tail naming it, last after
-- the REGION_TIP_ line (options-ui-§21); the pickers are not dimmed (a MAY, options-ui-§17).
local PORTAL_HEADINGS = {
    US = L["Americas and Oceania (US realms)"],
    EU = L["Europe (EU realms)"],
}
local PICKERS_PER_LINE = 3

local REGION_ROWS = {}
for _, key in ipairs(NS.Regions.ALL_KEYS) do
    REGION_ROWS[#REGION_ROWS + 1] = {
        path = "regionColors." .. key, type = "color", hasAlpha = false,
        default = C.PROFILE.regionColors[key],
        page = "general", section = "general", group = REGION_GROUP,
        label = L["REGION_PICKER_" .. key:upper()],
        tooltip = L["REGION_TIP_" .. key:upper()] .. "\n\n" .. L.REGION_COLOR_TOOLTIP,
        regionKey = key,
    }
end
NS.SchemaRuntime.AddRows(REGION_ROWS)

-- ── Window (the General page's tab after Region tags; LibKa0s#98) ──────────────────────────────
--
-- The library's three fade rows (O.FadeRows, OptionsAppearance minor 9): Fade windows and displays,
-- Fade-in duration (s), Fade-out duration (s), at `window.*` in the profile (defaults/Profile.lua),
-- the sliders disabled while the fade is off; then Tool window scale (LibKa0s#167), the size of the
-- library's own windows, which no switch dims. Added after the Region tags rows and before the Skin
-- rows, so the strip reads Master controls, Filters, Region tags, Window, Skin (options-ui, standard
-- v2.133.0). Read live by the library through NS.RegisterFade (core/PGFE.lua), so no onChange of
-- ours: the scale row carries the library's, which resizes the open windows. The library's rows say their tooltip as `desc`; the host's renderer and `/pgfe list` read `tooltip`.
--
-- The scale row's tooltip names what TOOL_SCALE lists (LibKa0s#179): the library windows this addon opens
-- and no others, so one added here one day joins the list. No masterScale: there is no such row here.
local TOOL_SCALE = { windows = { "debugConsole", "copy", "skinPicker" } }
local WINDOW_ROWS = Helpers.FadeRows{ base = "window", toolScale = TOOL_SCALE }
for _, row in ipairs(WINDOW_ROWS) do
    row.section = "general"
    row.tooltip = row.tooltip or row.desc
end
NS.SchemaRuntime.AddRows(WINDOW_ROWS)

--- Every tag of one portal in its current color, spaced, then the unknown realm's `?` in the skin's
--- mark, the row painter's own (RegionTags.UnknownTag): the tab's preview line, so the player sees
--- every tag a Group Finder row can draw before meeting it live (TS-2 of docs/test-sim/2026-12-09/).
function Settings.RegionPreviewText(portal)
    local RT, parts = NS.RegionTags, {}
    for _, key in ipairs(NS.Regions.KEYS[portal]) do parts[#parts + 1] = RT.Colored(key) end
    parts[#parts + 1] = RT.UnknownTag()
    return table.concat(parts, "   ")
end

--- Put every region color back to its default, as one bulk act (one debug line, one refresh).
function Settings.ResetRegionColors()
    local S = NS.SchemaRuntime
    S.BulkRun("reset", "region colors", function()
        for _, row in ipairs(REGION_ROWS) do S.ApplyDefault(row) end
    end)
end

local function renderRegionTab(ctx, rows)
    local AceGUI, scroll = Helpers.AceGUI, Helpers.EnsureScroll(ctx)
    if not (AceGUI and scroll) then return end
    -- The switch is picked out by path, never indexed by regionKey (it has none), and drawn first.
    local byKey = {}
    for _, row in ipairs(rows or {}) do
        if row.path == TAG_SWITCH_PATH then
            Helpers.RenderField(ctx, row)
        elseif row.regionKey then byKey[row.regionKey] = row end
    end
    for _, portal in ipairs({ "US", "EU" }) do
        -- Each portal heading takes the section's top gap, the first one after the unheaded switch
        -- included (LibKa0s#127: Section{gapAbove}, where a hand-set ctx.lastGroup stood).
        Helpers.Section(ctx, PORTAL_HEADINGS[portal], { gapAbove = true })
        -- The preview line takes the schema row gap above its color pickers (gapBelow).
        local preview = Helpers.TextRow(ctx, Settings.RegionPreviewText(portal),
            { fontObject = "GameFontHighlightLarge", gapBelow = true })
        if preview then
            ctx.refreshers[#ctx.refreshers + 1] = function() preview:SetText(Settings.RegionPreviewText(portal)) end
        end
        local line = AceGUI:Create("SimpleGroup")
        line:SetLayout("Flow")
        line:SetFullWidth(true)
        for _, key in ipairs(NS.Regions.KEYS[portal]) do
            if byKey[key] then Helpers.RenderField(ctx, byKey[key], line, 1 / PICKERS_PER_LINE - 0.01) end
        end
        scroll:AddChild(line)
    end
    Helpers.AddSpacer(scroll, 12)
    Helpers.InlineButtonPair(ctx, {
        text    = L["Reset region tag colors"],
        tooltip = L["Put every region tag back to its default color. Your other settings are not touched."],
        onClick = Settings.ResetRegionColors,
    })
end

-- ── Premade Groups Filter's own EllesmereUI skin (an advisory on the Skin tab) ──────────────────
--
-- Under the `eui` source the attached panel is EllesmereUI's (LibKa0s's provider paints it), but PGF's
-- dialog above it is skinned by a separate addon, Premade Groups Filter - EllesmereUI Skin. The
-- addon's own bridge gated its paint on that addon; the library's gate has exactly four conditions
-- (skinning-§5), so the pointer is kept as ADVICE, not a gate (PG-G2, DECISIONS D2): while
-- EllesmereUI is loaded, the Skin tab says under the library's rows whether that addon is loaded,
-- installed but disabled, or missing, and offers its CurseForge link when missing. It reads only
-- C_AddOns: whether its entry is on in EllesmereUI's own list would take a read of EllesmereUI's saved variables, which only the
-- library's provider may make (library-stack-§6).

local PGF_SKIN_ADDON = "PremadeGroupsFilter_EllesmereUI"
local PGF_SKIN_URL = "https://www.curseforge.com/wow/addons/premade-groups-filter-ellesmereui"

-- C_AddOns.IsAddOnLoaded's second answer (loaded, not merely loading): core/Compat.lua's reader,
-- shared with modules/PanelAccent.lua (PGFE-28).
local loaded = NS.Compat.IsAddOnLoaded

-- Installed at all: C_AddOns.DoesAddOnExist, else GetAddOnInfo's reason ("MISSING" when it is not in
-- the AddOns folder). A client without either reads as installed, so it never claims one missing.
local function installed(name)
    local api = C_AddOns
    if type(api) ~= "table" then return true end
    if type(api.DoesAddOnExist) == "function" then
        local ok, exists = pcall(api.DoesAddOnExist, name)
        if ok then return exists == true end
    end
    if type(api.GetAddOnInfo) == "function" then
        local ok, _, _, _, _, reason = pcall(api.GetAddOnInfo, name)
        if ok then return reason ~= "MISSING" end
    end
    return true
end

--- Premade Groups Filter's own EllesmereUI skin: "loaded", "disabled" (installed, not loaded) or
--- "missing"; nil while EllesmereUI itself is not loaded (nothing to advise).
function Settings.PGFSkinState()
    if not loaded("EllesmereUI") then return nil end
    if loaded(PGF_SKIN_ADDON) then return "loaded" end
    return installed(PGF_SKIN_ADDON) and "disabled" or "missing"
end

local PGF_SKIN_TEXT = {
    loaded   = L["Premade Groups Filter - EllesmereUI Skin is loaded, so Premade Groups Filter's window can match this panel under the EllesmereUI skin source."],
    disabled = L["Premade Groups Filter - EllesmereUI Skin is installed but disabled"] .. ". "
        .. L["Enable it in the AddOns list, then reload."],
    missing  = L["Premade Groups Filter - EllesmereUI Skin is not installed"] .. ". "
        .. L["Install it from CurseForge (copy the link below), then restart the game."],
}

-- The PGF skin's CurseForge link in a read-only edit box: anything typed puts the link back, and
-- focus selects it, ready for Ctrl+C. AceGUI pools the inner editbox frame, so nothing permanent
-- goes on it: no HookScript (it cannot be undone) and no field. While this box owns the frame its
-- OnEditFocusGained is a wrapper that runs AceGUI's own script and then selects; the box's release
-- puts AceGUI's script back before the frame returns to the pool, and forgets the box.
local function addPGFSkinLink(scroll)
    local AceGUI = Helpers.AceGUI
    if not AceGUI then return end
    local box = AceGUI:Create("EditBox")
    box:SetLabel(L["Get Premade Groups Filter - EllesmereUI Skin (select, then Ctrl+C):"])
    box:SetText(PGF_SKIN_URL)
    box:SetFullWidth(true)
    box:DisableButton(true)
    box:SetCallback("OnTextChanged", function(widget) widget:SetText(PGF_SKIN_URL) end)
    box:SetCallback("OnEnterPressed", function(widget) widget:SetText(PGF_SKIN_URL) end)
    local eb = box.editbox
    local aceFocus
    if eb and eb.GetScript and eb.SetScript then
        aceFocus = eb:GetScript("OnEditFocusGained")
        eb:SetScript("OnEditFocusGained", function(self, ...)
            if aceFocus then aceFocus(self, ...) end
            if self.HighlightText then self:HighlightText() end
        end)
    end
    -- Chained onto the skin's own release restore (AceGUI keeps one callback per event name).
    NS.SkinOnRelease(box, function(w)
        if eb and eb.SetScript then eb:SetScript("OnEditFocusGained", aceFocus) end
        if Settings.PGFSkinLinkBox == w then Settings.PGFSkinLinkBox = nil end
    end)
    scroll:AddChild(box)
    Settings.PGFSkinLinkBox = box
end

-- Decided at render time: installing or enabling an addon needs a restart or a reload, so the
-- state cannot change live.
local function renderPGFSkinAdvice(ctx)
    local state = Settings.PGFSkinState()
    if not state then return end
    local scroll = Helpers.EnsureScroll(ctx)
    if scroll then Helpers.AddSpacer(scroll, 12) end
    -- The link box sits one row gap under the line (LibKa0s#127), not flush on it.
    Helpers.TextRow(ctx, PGF_SKIN_TEXT[state], { gapBelow = state == "missing" })
    if scroll and state == "missing" then addPGFSkinLink(scroll) end
end

-- ── Skin (the General page's last tab; skinning-§2, §3) ─────────────────────────────────────────
--
-- The skin this addon wears, per profile (core/SkinSetup.lua). The tab is the library's
-- O.AppearanceTab (key "Appearance", labeled "Skin"), which draws every row below as its own
-- controls, so each carries `skipRender`; they stay schema rows so the defaults resolve, both resets
-- reach them, and `/pgfe get|set skin.skin` validates against `values`. Declared last, so the
-- group, and with it the tab, is last: the page has no Keybindings tab (skinning-§3).
--
-- Each onChange applies ONLY its own half (core/SkinSetup.lua says why): the tab and another addon's
-- "Copy to every Ka0s addon" call Skin:SetChoice before they write, so the write is a no-op, and a
-- bare `/pgfe set` still repaints. Nothing skin-related keys off the announce refresh.
local SKIN_GROUP = "Appearance"
local SKIN_DEFAULTS = C.PROFILE.skin
local function skinRow(leaf, row)
    row.path, row.default = "skin." .. leaf, SKIN_DEFAULTS[leaf]
    row.page, row.section, row.group, row.skipRender = "general", "general", SKIN_GROUP, true
    return row
end
local SKIN_ROWS = {
    skinRow("source", { type = "string", widget = "Dropdown", values = NS.SKIN_SOURCE_OPTIONS,
        label = L["Skin source"],
        tooltip = L["Where this addon's look comes from: the Ka0s skin chosen below, or EllesmereUI."],
        onChange = function(v) NS.ApplySkinChoice(v, nil) end }),
    skinRow("skin", { type = "string", widget = "Dropdown", values = NS.SKIN_OPTIONS,
        label = L["Skin"],
        tooltip = L["The Ka0s skin this addon wears. Changes every window and panel right away."],
        onChange = function(v) NS.ApplySkinChoice(nil, v) end }),
    -- The Scope's two exceptions, drawn by the same tab as check boxes.
    skinRow("ignorePanel", { type = "bool", widget = "CheckBox",
        label = L["Ignore settings panel"],
        tooltip = L["Keep this addon's settings panel in the game's own look. Its windows still wear the skin."],
        onChange = function(v) NS.ApplySkinIgnore(v, nil) end }),
    skinRow("ignoreFonts", { type = "bool", widget = "CheckBox",
        label = L["Ignore fonts"],
        tooltip = L["Keep every font in this addon as the game draws it. The skin still colors the text."],
        onChange = function(v) NS.ApplySkinIgnore(nil, v) end }),
    -- The Font and texture section's two overrides, LibSharedMedia keys, "" for the skin's own.
    -- Free text, not a Dropdown with `values`: a media pack may register its keys after this file
    -- loads, and `/pgfe set` takes any key.
    skinRow("font", { type = "string", widget = "EditBox",
        label = L["Font"],
        tooltip = L["The font this addon's text uses, over the skin's own. Empty keeps the skin's."],
        onChange = function(v) NS.ApplySkinOverride(v, nil) end }),
    skinRow("texture", { type = "string", widget = "EditBox",
        label = L["Texture"],
        tooltip = L["The texture this addon's bars use, over the skin's own. Empty keeps the skin's."],
        onChange = function(v) NS.ApplySkinOverride(nil, v) end }),
    -- The Font outline (LibKa0s-Skin-1.0 minor 9, ruling D-06), drawn by the same tab as its "Font
    -- outline" dropdown: where the skin outlines this addon's text. The library's three modes.
    skinRow("outline", { type = "string", widget = "Dropdown", values = NS.SKIN_OUTLINE_OPTIONS,
        label = L["Font outline"],
        tooltip = L["Where the skin outlines this addon's text: all of it, its HUD text only, or nowhere."],
        onChange = function(v) NS.ApplySkinOutline(v) end }),
    -- The first-run skin picker's memory: set when the picker closes, so it shows once per
    -- profile. Drawn by nothing; a reset puts it back to false.
    skinRow("pickerSeen", { type = "bool", widget = "CheckBox",
        label = L["Skin picker seen"],
        tooltip = L["Whether the first-run skin picker was closed on this profile."] }),
}
NS.SchemaRuntime.AddRows(SKIN_ROWS)

-- The library's tab entry: the source with EllesmereUI's four conditions, the nine skins, Font and
-- texture, the Scope, "Copy to every Ka0s addon..." and the note, drawn for the owner
-- core/SkinSetup.lua registered. `get` and `set` are that file's read and write seams. The own
-- condition names the FOLDER, as EllesmereUI's Third-Party list shows it, not the brand the other
-- lines print. The stub's AppearanceTab answers nil without the library: no tab is listed then.
local SKIN_TAB = Helpers.AppearanceTab({
    owner = addonName, get = NS.SkinChoice, set = NS.WriteSkinChoice,
    strings = {
        COND_own = L["PremadeGroupsFilterExtension is on in EllesmereUI's Third-Party Addons list"],
        COND_own_HINT = L["In EllesmereUI's Third-Party Addons list, turn on PremadeGroupsFilterExtension."],
    },
})

-- The host's Skin entry: a shallow copy of every field of the library's entry (key "Appearance",
-- label, tooltip, before, and any field a later LibKa0s adds), with only `render` replaced: it
-- passes every argument to the library's own render, then draws the PGF skin advice under the
-- library's rows (settings rework 2026-12-09, D1). The advice reads the client at render time, so
-- it is no schema row; it draws no picker and no heading, and changes none of the library's words.
-- skinning-§3 (v2.129.0, *Host lines under the rows*) rules exactly this wrap: lines under the
-- library's rows, never above them and never a skin control. No library seam is coming (G-42 of
-- the 2026-12-09 addon polish declined one), so the wrap stays.
local function withPGFSkinAdvice(tab)
    local entry, libRender = {}, tab.render
    for k, v in pairs(tab) do entry[k] = v end
    entry.render = function(ctx, ...)
        libRender(ctx, ...)
        renderPGFSkinAdvice(ctx)
    end
    return entry
end

local GENERAL_OPTS = { tabs = {
    { key = REGION_GROUP, render = renderRegionTab },
} }
if type(SKIN_TAB) == "table" then GENERAL_OPTS.tabs[#GENERAL_OPTS.tabs + 1] = withPGFSkinAdvice(SKIN_TAB) end

local AFTER_GROUP = {}
if Helpers.MASTER_GROUP then AFTER_GROUP[Helpers.MASTER_GROUP] = MASTER_TAIL end

local function buildGeneralPage(parentCategory)
    local ctx = Helpers.CreatePanel("PremadeGroupsFilterExtensionGeneralPanel", L["General"], {
        pageKey         = "general",
        defaultsButton  = true,
        -- The global reset: the library's words for Reset all settings (options-ui-§12).
        defaultsTooltip = Helpers.ResetAllTooltip(),
    })
    ctx.panel.defaultsOnClick = showResetPopup
    Helpers.SetRenderer(ctx, function(c)
        Helpers.ClearScroll(c)
        Helpers.RenderTabbedSchema(c, "general", AFTER_GROUP, nil, GENERAL_OPTS)
    end)
    -- AFTER SetRenderer, whose SetScript would drop an earlier hook: a re-show re-reads every row's
    -- refresher and disabled state (the renderer only draws on the first show).
    ctx.panel:HookScript("OnShow", function() Helpers.RefreshPanel(ctx, false) end)
    return _G.Settings.RegisterCanvasLayoutSubcategory(parentCategory, ctx.panel, L["General"])
end

Helpers.RegisterOptionsPage("general", L["General"], buildGeneralPage)

--- Register the settings category. Idempotent; called from OnEnable and from `/pgfe config`.
function Settings.Register()
    if PGFE._settingsRegistered or not _G.Settings
       or not _G.Settings.RegisterCanvasLayoutCategory
       or not _G.Settings.RegisterCanvasLayoutSubcategory then
        return
    end
    Helpers.CreateOptionsPanel()
    PGFE._settingsRegistered = true
end
