-- tests/loader.lua
--
-- The instance factory: builds one fully ISOLATED addon in a fresh mock environment and returns
-- `(NS, env, mock)`, where `env` and `mock` are the same table (tests/wow_mock.lua sets `_G` to
-- itself). The sandbox and the TOC reader come from the shared kit (testing-§9); what stays here is
-- isolation, because nearly every case builds a fresh addon so no file-local state leaks between
-- cases. Chunks are compiled once and re-run per instance.

local Loader = dofile("tests/_kit/loader.lua")

-- Every file of libs/LibKa0s/LibKa0s.xml, in XML order: the TOC pulls them in through the .xml,
-- which tocFiles cannot see, and a module missing its floor dependency silently leaves the host
-- measuring its own degradation stub (testing-§9, anti-pattern #48).
local LIBKA0S = {
    "libs/LibKa0s/Core.lua",
    "libs/LibKa0s/CorePixel.lua",
    "libs/LibKa0s/CoreIcon.lua",
    "libs/LibKa0s/Tooltip.lua",
    "libs/LibKa0s/TooltipBlock.lua",
    "libs/LibKa0s/TooltipBlockRoles.lua",
    "libs/LibKa0s/Env.lua",
    "libs/LibKa0s/Compat.lua",
    "libs/LibKa0s/Role.lua",
    "libs/LibKa0s/Lifecycle.lua",
    "libs/LibKa0s/Stepper.lua",
    "libs/LibKa0s/StepperIndex.lua",
    "libs/LibKa0s/Bus.lua",
    "libs/LibKa0s/Schema.lua",
    "libs/LibKa0s/Pool.lua",
    "libs/LibKa0s/Item.lua",
    "libs/LibKa0s/Verdict.lua",
    "libs/LibKa0s/VerdictConstants.lua",
    "libs/LibKa0s/VerdictClassData.lua",
    "libs/LibKa0s/VerdictTierTokens.lua",
    "libs/LibKa0s/VerdictEvaluate.lua",
    "libs/LibKa0s/VerdictReads.lua",
    "libs/LibKa0s/VerdictCollect.lua",
    "libs/LibKa0s/VerdictFacts.lua",
    "libs/LibKa0s/VerdictScore.lua",
    "libs/LibKa0s/VerdictGear.lua",
    "libs/LibKa0s/VerdictSettings.lua",
    "libs/LibKa0s/Glow.lua",
    "libs/LibKa0s/Toast.lua",
    "libs/LibKa0s/Feed.lua",
    "libs/LibKa0s/FeedModel.lua",
    "libs/LibKa0s/FeedRow.lua",
    "libs/LibKa0s/FeedRowFit.lua",
    "libs/LibKa0s/FeedInput.lua",
    "libs/LibKa0s/FeedPreview.lua",
    "libs/LibKa0s/Callout.lua",
    "libs/LibKa0s/CalloutRoute.lua",
    "libs/LibKa0s/CalloutSound.lua",
    "libs/LibKa0s/CalloutSettings.lua",
    "libs/LibKa0s/WaypointArrow.lua",
    "libs/LibKa0s/WaypointArrowSettings.lua",
    "libs/LibKa0s/WaypointArrowProvider.lua",
    "libs/LibKa0s/Charts.lua",
    "libs/LibKa0s/ChartsRender.lua",
    "libs/LibKa0s/ChartsHeatmap.lua",
    "libs/LibKa0s/Media.lua",
    "libs/LibKa0s/MediaIcons.lua",
    "libs/LibKa0s/Skin.lua",
    "libs/LibKa0s/SkinOwnerTokens.lua",
    "libs/LibKa0s/SkinDefs.lua",
    "libs/LibKa0s/SkinDefsOthers.lua",
    "libs/LibKa0s/SkinPaint.lua",
    "libs/LibKa0s/SkinPaintExtras.lua",
    "libs/LibKa0s/SkinPaintTitle.lua",
    "libs/LibKa0s/SkinPaintHud.lua",
    "libs/LibKa0s/SkinAceConfirm.lua",
    "libs/LibKa0s/SkinPaintControls.lua",
    "libs/LibKa0s/SkinPaintNav.lua",
    "libs/LibKa0s/SkinEUI.lua",
    "libs/LibKa0s/SkinAce.lua",
    "libs/LibKa0s/Widgets.lua",
    "libs/LibKa0s/WidgetsDropdown.lua",
    "libs/LibKa0s/WidgetsReorder.lua",
    "libs/LibKa0s/WidgetsDragHandle.lua",
    "libs/LibKa0s/WidgetsDragHandleTip.lua",
    "libs/LibKa0s/WidgetsLineChart.lua",
    "libs/LibKa0s/WidgetsAutocomplete.lua",
    "libs/LibKa0s/WidgetsCopyWindow.lua",
    "libs/LibKa0s/WidgetsHeader.lua",
    "libs/LibKa0s/WidgetsBar.lua",
    "libs/LibKa0s/WidgetsDragPlace.lua",
    "libs/LibKa0s/WidgetsFramePick.lua",
    "libs/LibKa0s/WidgetsFade.lua",
    "libs/LibKa0s/WidgetsSearchBox.lua",
    "libs/LibKa0s/WidgetsLoading.lua",
    "libs/LibKa0s/WidgetsVirtualList.lua",
    "libs/LibKa0s/WidgetsReorderPool.lua",
    "libs/LibKa0s/WidgetsVirtualBand.lua",
    "libs/LibKa0s/WidgetsMarker.lua",
    "libs/LibKa0s/WidgetsToolScale.lua",
    "libs/LibKa0s/WidgetsSaveBox.lua",
    "libs/LibKa0s/Export.lua",
    "libs/LibKa0s/ExportWindow.lua",
    "libs/LibKa0s/ExportChat.lua",
    "libs/LibKa0s/DebugLog.lua",
    "libs/LibKa0s/DebugLogDiagnostics.lua",
    "libs/LibKa0s/DebugLogGates.lua",
    "libs/LibKa0s/DebugLogWindow.lua",
    "libs/LibKa0s/DebugLogTiming.lua",
    "libs/LibKa0s/Slash.lua",
    "libs/LibKa0s/SlashParse.lua",
    "libs/LibKa0s/Launcher.lua",
    "libs/LibKa0s/Options.lua",
    "libs/LibKa0s/OptionsRegistry.lua",
    "libs/LibKa0s/OptionsWidgets.lua",
    "libs/LibKa0s/OptionsFlow.lua",
    "libs/LibKa0s/OptionsIds.lua",
    "libs/LibKa0s/OptionsIdSuggest.lua",
    "libs/LibKa0s/OptionsIdList.lua",
    "libs/LibKa0s/OptionsTabs.lua",
    "libs/LibKa0s/OptionsTabbed.lua",
    "libs/LibKa0s/OptionsHeader.lua",
    "libs/LibKa0s/OptionsCombat.lua",
    "libs/LibKa0s/OptionsCompose.lua",
    "libs/LibKa0s/OptionsComposeMaster.lua",
    "libs/LibKa0s/OptionsScroll.lua",
    "libs/LibKa0s/OptionsNav.lua",
    "libs/LibKa0s/OptionsDrawer.lua",
    "libs/LibKa0s/OptionsKeybinds.lua",
    "libs/LibKa0s/OptionsAppearance.lua",
    "libs/LibKa0s/OptionsSkinPicker.lua",
    "libs/LibKa0s/OptionsSkinPickerQueue.lua",
    "libs/LibKa0s/OptionsSkinPickerRows.lua",
    "libs/LibKa0s/OptionsSwitch.lua",
    "libs/LibKa0s/OptionsMedia.lua",
    "libs/LibKa0s/OptionsIconChooser.lua",
    "libs/LibKa0s/OptionsDefaultLine.lua",
    "libs/LibKa0s/OptionsWindowTab.lua",
    "libs/LibKa0s/OptionsSaveBox.lua",
    "libs/LibKa0s/IconBrowserSources.lua",
    "libs/LibKa0s/IconBrowserWindow.lua",
    "libs/LibKa0s/IconBrowser.lua",
    "libs/LibKa0s/IconBrowserLease.lua",
    "libs/LibKa0s/Perf.lua",
    "libs/LibKa0s/PerfSampler.lua",
    "libs/LibKa0s/PerfCommands.lua",
    "libs/LibKa0s/PerfPanel.lua",
    "libs/LibKa0s/Sim.lua",
    "libs/LibKa0s/SimTimeline.lua",
    "libs/LibKa0s/SimPanel.lua",
    "libs/LibKa0s/SimPanelRender.lua",
}

-- Mock fields a factory's `opts` may seed before any source loads (see tests/wow_mock.lua).
local MOCK_OPTS = { "currentRegion", "realmName", "mapTable", "specID", "role", "classFile",
    "inCombat" }

return function(root, mockBuilder)
    local function abs(rel) return root .. "/" .. rel end

    -- The addon's own files, in TOC order, derived rather than restated.
    local tocFiles = Loader.tocFiles(abs("PremadeGroupsFilterExtension.toc"))

    local sources = {}
    for _, rel in ipairs(LIBKA0S) do sources[#sources + 1] = { path = rel, lib = true } end
    for _, rel in ipairs(tocFiles) do sources[#sources + 1] = { path = rel, lib = false } end

    local compiled = {}
    local function chunkFor(rel)
        local c = compiled[rel]
        if c == nil then
            local err
            c, err = loadfile(abs(rel))
            if not c then error(("loadfile(%s) failed: %s"):format(rel, tostring(err))) end
            compiled[rel] = c
        end
        return c
    end

    --- Build one instance.
    ---   opts.skip      = { "<relative path>", ... } omits those files: the degraded-install cases
    ---                    load the addon with the library genuinely ABSENT (testing-§8).
    ---   opts.mock      = function(mock) end runs against the fresh mock before any source loads.
    ---   opts.addonName = "<folder>" changes the first vararg the addon's own files receive.
    ---   opts.<field>   for each MOCK_OPTS name, seeds that mock field.
    ---   opts.afterFile = function(path, NS) end runs after each of the addon's own files (never a
    ---                    library file), with its TOC-relative path: the sentinel-locale case swaps
    ---                    NS.L in place right after locales/enUS.lua. Default nil.
    ---   opts.skin      = "<skin key>" makes that skin the client's default skin on this instance
    ---                    (LibKa0s-Skin-1.0's DefaultSkin, so NS.DEFAULT_SKIN and skin.skin's
    ---                    default), set after the library loads and before the addon's first file
    ---                    (skinning-§2; DropWatcher's loader carries the same option).
    -- A fresh mock with opts' MOCK_OPTS fields seeded and opts.mock run against it.
    local function seededMock(opts)
        local mock = mockBuilder()
        for _, k in ipairs(MOCK_OPTS) do
            if opts[k] ~= nil then mock[k] = opts[k] end
        end
        if type(opts.mock) == "function" then opts.mock(mock) end
        return mock
    end

    -- opts.skin as the client's default skin, once the library has loaded (see opts.skin above).
    local function chooseSkin(mock, key)
        local Skin = mock.LibStub and mock.LibStub("LibKa0s-Skin-1.0", true)
        if Skin then Skin.DefaultSkin = function() return key end end
    end

    -- Run one source file in env: a library file bare, an addon file with (name, NS) and afterFile.
    local function runSource(src, env, NS, opts)
        local chunk = chunkFor(src.path)
        setfenv(chunk, env)
        if src.lib then
            chunk()
        else
            chunk(opts.addonName or "PremadeGroupsFilterExtension", NS)
            if opts.afterFile then opts.afterFile(src.path, NS) end
        end
    end

    local function build(opts)
        opts = opts or {}
        local skipSet = {}
        for _, rel in ipairs(opts.skip or {}) do skipSet[rel] = true end

        local mock = seededMock(opts)
        local env = Loader.makeEnv(mock)
        local NS  = {}

        -- The kit's AceDB fake resolves a SavedVariables NAME against the real _G, so a previous
        -- instance's saved table would otherwise be adopted by this one.
        _G.PremadeGroupsFilterExtensionDB = nil

        local skinChosen = opts.skin == nil
        for _, src in ipairs(sources) do
            if not skinChosen and not src.lib then
                skinChosen = true
                chooseSkin(mock, opts.skin)
            end
            if not skipSet[src.path] then runSource(src, env, NS, opts) end
        end

        return NS, mock, mock
    end

    return setmetatable({
        sources  = sources,
        tocFiles = tocFiles,
        libFiles = LIBKA0S,
        root     = root,
    }, { __call = function(_, opts) return build(opts) end })
end
