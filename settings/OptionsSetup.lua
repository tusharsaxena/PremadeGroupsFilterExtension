local addonName, NS = ...
-- settings/OptionsSetup.lua — the panel descriptor; Settings.Helpers IS the LibKa0s-Options instance.
--
-- The canvas shell, widget makers, flow engine, tab strip, header, Defaults button and scrollbar
-- patch are the library's (options-ui-§1). This file says where values live (the schema seam) and
-- what the landing page shows. The library-absent branch is LOAD-COMPLETING: every member a
-- settings file touches at load answers, the composers are hollow ({}), and opening the panel says
-- once that it is unavailable.
local PGFE = NS.addon
local Settings  = PGFE.Settings
local lib = LibStub and LibStub("LibKa0s-Options-1.0", true)
if not lib then
    local missing = NS.L["%s, so the settings panel is unavailable."]:format(NS.LIBKA0S_MISSING)
    local function announcer()
        local said = false
        return function()
            if said then return end
            said = true
            if NS.Print then NS.Print(missing) end
        end
    end
    local sayAtLoad, sayOnConfig = announcer(), announcer()
    local H = Settings.Helpers
    H.CreatePanel          = function() return { refreshers = {} } end
    H.EnsureDefaultsButton = function() end
    H.EnsureScroll         = function() return nil end
    H.ClearScroll          = function() end
    H.AddSpacer            = function() end
    H.Section              = function() end
    H.TextRow              = function() end
    H.AttachTooltip        = function() end
    H.InlineButtonPair     = function() end
    H.RenderField          = function() end
    H.SessionCheckbox      = function() end
    H.RenderRows           = function() end
    H.RenderSchema         = function() end
    H.RenderGrid           = function() end
    H.RenderTabbedSchema   = function() end
    H.TabStrip             = function() end
    H.PageBanner           = function() end
    H.PageHeader           = function() end
    H.SubTabStrip          = function() end
    -- LibKa0s v1.100.0 (OptionsNav 7): the side-tab rail; without the library it draws nothing.
    H.SideTabs             = function() return nil end
    H.SetChromeHeight      = function() end
    H.__bannerBand         = function() end
    H.__tabBand            = function() end
    H.__tabPlacement       = function() end
    H.__layoutTabs         = function() end
    H.__scrollTopInset     = function() end
    H.__releaseSubTabs     = function() end
    H.__tabArtHeight       = function() return 0 end
    H.__resetTabArtHeight  = function() end
    H.ColorPair            = function() return {} end
    H.FontGroup            = function() return {} end
    H.BorderGroup          = function() return {} end
    H.BarGroup             = function() return {} end
    H.PositionBlock        = function() return {}, nil end
    H.MasterControls       = function() return {}, function() end end
    H.ChoiceGrid           = function() end
    H.Drawer               = function() end
    H.IdInput              = function() end
    H.IdList               = function() end
    H.ResolveId            = function() return nil end
    H.UnnamedCandidates    = function() return nil end
    H.KeybindingsTab       = function() return nil end
    H.KeybindRows          = function() return nil end
    H.KEYBINDS_UNCHANGED   = "Key bindings are not changed."
    -- LibKa0s v1.78.0 (OptionsAppearance) and v1.79.0 (OptionsSkinPicker): no Skin tab and no
    -- first-run picker without the library; a tab built from AppearanceTab's nil is never listed.
    H.AppearanceTab        = function() return nil end
    H.AppearanceRows       = function() return nil end
    H.SkinPicker           = function() return nil end
    H.HideSkinPicker       = function() end
    -- LibKa0s v1.82.0 (OptionsSkinPicker 3): `/pgfe skin`'s act; without the library nothing opens.
    H.SkinVerb             = function() return nil, "absent" end
    -- LibKa0s v1.134.0 (OptionsAppearance 9): the General > Window tab's fade rows and Tool window
    -- scale. No library, no fader and no tab: an empty list.
    H.FadeRows             = function() return {} end
    H.SkinNotice = function() return nil, "unavailable" end
    -- LibKa0s v1.129.0 (OptionsSkinPickerQueue 2): the notice's combat retry. No library, nothing
    -- to ask and nothing armed.
    H.SkinNoticeArm = function()
        return {
            Ask     = function() return nil, "unavailable" end,
            Cancel  = function() end,
            Pending = function() return false end,
        }
    end
    -- A label's font (LibKa0s v1.85.0, OptionsWidgets minor 43), owed by every Options stub. No
    -- library, no widget to set it on.
    H.LabelFont            = function() end
    H.StrataTooltip        = function() return "" end
    H.ResetAllTooltip      = function() return "" end
    H.ID_NAME_HINT         = {}
    H.SelectTab            = function() end
    H.NavRail              = function() end
    H.SetRenderer          = function() end
    H.RegisterOptionsPage  = function() end
    H.RefreshAllPanels     = function() end
    H.RefreshPanel         = function() end
    H.RefreshScalars       = function() end
    -- LibKa0s v1.137.0 (OptionsTabbed minor 4): kept tabs. No library, no tab to keep: a view
    -- switch just runs the switch, and there is nothing to forget.
    H.ViewSwitch           = function(_, fn) if type(fn) == "function" then return fn() end end
    H.ForgetTabs           = function() end
    -- LibKa0s v1.138.0 (OptionsTabbed minor 5): no kept body to probe, so a probe is a no-op.
    H.KeepProbe            = function() end
    -- LibKa0s v1.139.0 (OptionsTabbed minor 6): no kept body to hang host objects or a later
    -- fill on; KeepOwn records nothing, and KeepDefer runs a part straight away.
    H.KeepOwn              = function() return false end
    H.KeepDefer            = function()
        return function(fn) if type(fn) == "function" then fn() end return true end, function() end, false
    end
    H.RestoreAllDefaults   = Settings.RestoreAllFallback
    -- LibKa0s v1.130.0 (Options minor 41): the published combat refusal. No library, no combat
    -- lock to refuse through, so nothing is ever refused.
    H.RefuseInCombat       = function() return false end
    H.LSMValues            = function() return function() return {} end end
    -- LibKa0s v1.123.0 (OptionsIconChooser 1): the icon chooser row and its lease; without the
    -- library there is no row, no lease, and nothing to stand down.
    H.IconChooser          = function() return nil end
    H.IconChooserLease     = function() return nil end
    H.__iconChooserLease   = H.IconChooserLease
    H.IconChooserStandDown = function() end
    H.IconChooserStandUp   = function() end
    H.IconChooserIsStoodDown = function() return false end
    -- LibKa0s v1.151.0 (OptionsSaveBox 1): the save box. No library, no page drawn: no box is made,
    -- none has a state, and there is no unsaved text to drop.
    H.SaveBox              = function() return nil end
    H.SaveBoxState         = function() return nil end
    H.DropSaveDrafts       = function() end
    H.PatchAlwaysShowScrollbar = function() end
    H.__pages              = function() return {} end
    H.__panels             = function() return {} end
    H.__panelFor           = function() return nil end
    H.CreateOptionsPanel   = function() sayAtLoad() end
    H.OpenOptionsPanel     = function() sayOnConfig() end
    return
end
local host = Settings.Helpers
-- Backs the color picker's 50 ms drag throttle (the Region tags tab). The addon embeds no AceTimer,
-- so the client's C_Timer; without it the drag commits every frame. The timer is a cancelable
-- C_Timer.NewTimer, tracked until it fires (PGE-31, slash-commands-§7): the stand-down runs each
-- pending callback at once, committing the player's last drag step, and cancels its timer, so
-- nothing wakes after the stand-down and no input is lost.
local pendingTimers = {}   -- handle -> the callback it will run
function Settings.ScheduleTimer(fn, delay)
    if not (C_Timer and C_Timer.NewTimer) then return fn() end
    local handle
    handle = C_Timer.NewTimer(delay, function()
        pendingTimers[handle] = nil
        fn()
    end)
    pendingTimers[handle] = fn
    return handle
end
NS.STAND_DOWN = NS.STAND_DOWN or {}
NS.STAND_DOWN[#NS.STAND_DOWN + 1] = function()
    local due = pendingTimers
    pendingTimers = {}
    for handle, fn in pairs(due) do
        handle:Cancel()
        fn()
    end
end
local O = lib:New({
    parentTitle = NS.BRAND,
    mainPanelName = "PremadeGroupsFilterExtensionParentPanel",
    addonName = addonName,
    print = function(line) NS.Print(line) end,
    debug = function(tag, fmt, ...) NS.Debug(tag, fmt, ...) end,
    get          = NS.SchemaRuntime.Get,
    set          = NS.SchemaRuntime.Set,
    applyDefault = NS.SchemaRuntime.ApplyDefault,
    -- The Skin tab's Font and Texture pickers: without it O.LSMValues answers only its "no media"
    -- row and the panel's font preload never runs (options-ui-§23).
    getLSM      = function() return LibStub and LibStub("LibSharedMedia-3.0", true) end,
    -- One page's rows: General's, or the Blocked Leaders page's (settings/Blocklist.lua, PGFE-3). A row
    -- with no page is General's, as every row was before the second page.
    rowsForPage = function(pageKey)
        local out = {}
        for _, row in ipairs(Settings.Schema) do
            if (row.page or "general") == pageKey then out[#out + 1] = row end
        end
        return out
    end,
    allRows     = function() return Settings.Schema end,
    validate = function() host.ValidateSchema() end,
    buildMain = function(ctx) Settings.Helpers.BuildMainContent(ctx) end,
    scheduleTimer = function(fn, delay) return Settings.ScheduleTimer(fn, delay) end,
    -- No colorDecode/colorEncode: the library's default keyed shape { r =, g =, b =, a = } is what
    -- defaults/Profile.lua stores and what `/pgfe set` parses a color into.
    bulkBegin = NS.SchemaRuntime.BulkBegin,
    bulkEnd   = NS.SchemaRuntime.BulkEnd,
    -- Counted, so OnProfileReset logs the rows the reset moved (settings/Schema.lua).
    resetProfile = function() Settings.ResetProfileCounted() end,
    profilesPage = true,
    skipRestoreAll = Settings.VetoedFromResetAll,
})
-- A host helper fills only a name the library instance does not define, so no library member is
-- ever shadowed (anti-pattern #47; PGE-41 found O.RestoreAllDefaults replaced this way).
for k, v in pairs(host) do
    if O[k] == nil then O[k] = v end
end
Settings.Helpers = O
function O.RefreshAll() O.RefreshScalars() end
