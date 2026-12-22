local addonName, NS = ...
-- core/DebugLogSetup.lua — NS.DebugLog from a descriptor; publishes the bare NS.Debug seam.
--
-- The console window, the copy window, the formatters, the buffer, the gates and the diagnostics
-- report's frame are LibKa0s-DebugLog-1.0's (debug-logging). This file supplies the frame-name
-- prefix, the title, the monospace font, the addon FOLDER name, where the session-only flag lives,
-- what the [Init] line says and where the report's sections come from — plus the degradation stub.

local lib = LibStub and LibStub("LibKa0s-DebugLog-1.0", true)

local BRAND = NS.BRAND

if not lib then
    -- Degrade, never error. The stub answers every member the addon calls; SetEnabled still flips
    -- the addon's own flag and still acknowledges. What is lost is the window, said once.
    local missing = NS.L["%s, so the debug console window is unavailable."]:format(NS.LIBKA0S_MISSING)
    local said = false
    local function sayOnce()
        if said then return end
        said = true
        if NS.Print then NS.Print(missing) end
    end

    NS.DebugLog = {
        buffer          = {},
        Add             = function() end,
        Debug           = function() end,
        DebugOnce       = function() end,
        DebugChanged    = function() end,
        DebugForget     = function() end,
        DebugAtEnable   = function() end,
        Clear           = function() end,
        Show            = function() sayOnce() end,
        Hide            = function() end,
        Toggle          = function() sayOnce() end,
        IsShown         = function() return false end,
        IsEnabled       = function() return (NS.State and NS.State.debug) and true or false end,
        RefreshHeader   = function() end,
        ShowCopy        = function() sayOnce() end,
        UpdateScrollBar = function() end,
        UpdateStatus    = function() end,
        BufferSize      = function() return 0 end,
        LastLine        = function() return nil end,
        FindLine        = function() return nil end,
        CopyText        = function() return "" end,
        MakeCloseButton = function() return nil end,
        Text            = function(_, key) return key end,
        BuildDiagnostics = function()
            return { lines = {}, dropped = 0, capped = false, capsHit = false }
        end,
        SetEnabled      = function(_, on)
            on = not not on
            if NS.State then NS.State.debug = on end
            if NS.Print then
                NS.Print(on and NS.L["debug logging |cff40ff40ON|r"] or NS.L["debug logging |cffff4040OFF|r"])
            end
            if on then sayOnce() end
        end,
        ConsoleCheckbox = function()
            return {
                label   = NS.L["Debug console"],
                tooltip = missing,
                get     = function() return false end,
                set     = function() sayOnce() end,
            }
        end,
        RunDiagnostics  = function()
            if NS.Print and NS.L then
                NS.Print(NS.L["%s is unavailable: the LibKa0s library did not load."]
                    :format("/pgfe diagnostics"))
            end
            return 0
        end,
        DebugVerb       = function() return false end,
        -- LibKa0s v1.105.0 (DebugLogDiagnostics 11): with no console a report streams to chat,
        -- with no pointer line, and a value serializes to one plain line.
        Report          = function(_, _, _, fn)
            local n = 0
            if type(fn) == "function" then
                fn(function(line)
                    n = n + 1
                    if NS.Print then NS.Print(NS.SafeToString(line)) end
                end)
            end
            return n
        end,
        -- LibKa0s v1.137.0 (DebugLog minor 26): with no console no report is ever queued, so
        -- nothing is left to cancel.
        CancelReport    = function() return 0 end,
        -- LibKa0s v1.137.0 (DebugLogTiming 1): the open timer and long-frame watch. No console,
        -- nothing timed or kept: a timer whose marks and Done do nothing, and an empty list.
        OpenTimer       = function()
            return { Mark = function() end, Done = function() return nil end }
        end,
        TimingNote      = function() end,
        Timings         = function() return {} end,
        TimingSection   = function() end,
        WatchLongFrames = function() end,
        Serialize       = function(_, v)
            return { NS.SafeToString(type(v) == "table" and "<table>" or v) }, false
        end,
    }
    NS.Debug         = NS.DebugLog.Debug
    NS.DebugOnce     = NS.DebugLog.DebugOnce
    NS.DebugChanged  = NS.DebugLog.DebugChanged
    NS.DebugAtEnable = NS.DebugLog.DebugAtEnable
    return
end

NS.DebugLog = lib:New({
    name      = addonName,          -- seeds the frame globals
    addonName = addonName,          -- the folder the shared marks' texture paths are built from
    title     = NS.BRAND_SHORT,   -- the bare name on the title bar (WT-PGFE)
    font      = type(NS.FONT_MONO) == "string" and NS.FONT_MONO or "Fonts\\ARIALN.TTF",
    slash     = "/pgfe",
    -- A report longer than REPORT_SYNC_LINES (100) fills the console a step at a time (DebugLog
    -- minor 26, X-9; performance-§13: a report verb is a frame in scope). Only /pgfe blocklist runs
    -- that long, past 99 blocked leaders. The stand-down cancels a fill under way (below).
    stepReports = true,

    -- The flag stays the ADDON's, session-only and never in SavedVariables (debug-logging-§5).
    isEnabled  = function() return (NS.State and NS.State.debug) and true or false end,
    setEnabled = function(on) if NS.State then NS.State.debug = on end end,

    -- Call-time forwarders, never captured references.
    print        = function(line) NS.Print(line) end,
    safeToString = function(v) return NS.SafeToString(v) end,

    initSummary = function()
        local addon = NS.addon
        if addon and addon.InitSummary then return addon:InitSummary() end
    end,

    onVisibilityChanged = function()
        local H = NS.addon and NS.addon.Settings and NS.addon.Settings.Helpers
        if H and H.RefreshAll then H.RefreshAll() end
    end,

    -- The diagnostics dump (debug-logging-§14). Read at RUN time: modules/Diagnostics.lua loads
    -- later. diagnosticsEnablesLogging is left out, so a run turns logging on for the session.
    brandName   = BRAND,
    diagnostics = function() return NS.Diagnostics and NS.Diagnostics.Sections() or {} end,

    L = {
        DIAG_WRITTEN = NS.L["Diagnostic report written to the debug console: %d lines. Use Copy to share it."],
        -- DebugLogDiagnostics minor 19 (LibKa0s#154): with `stepReports` a run also steps, and while
        -- lines are still to come (a long report, or one queued behind a filling report) this is the line.
        DIAG_QUEUED  = NS.L["Diagnostic report: %d lines written to the debug console, %d to come."],
    },
})

-- The long-frame watch (DebugLogTiming 1): a frame over 100 ms writes one line naming the last timed
-- work. Its OnUpdate is set only while logging is on, so it costs nothing at rest; and it is let go
-- of while the addon stands down (a disabled addon runs nothing per frame, tests/test_disabled.lua,
-- even after /pgfe diagnostics turned logging on) and taken back at the stand-up.
NS.DebugLog:WatchLongFrames(true)
NS.STAND_DOWN = NS.STAND_DOWN or {}
NS.STAND_UP   = NS.STAND_UP or {}
NS.STAND_DOWN[#NS.STAND_DOWN + 1] = function()
    NS.DebugLog:WatchLongFrames(false)
    NS.DebugLog:CancelReport()
end
NS.STAND_UP[#NS.STAND_UP + 1]     = function() NS.DebugLog:WatchLongFrames(true) end

-- The gated sink and the console's gates, published bare (DebugLog minor 18).
NS.Debug         = NS.DebugLog.Debug
NS.DebugOnce     = NS.DebugLog.DebugOnce
NS.DebugChanged  = NS.DebugLog.DebugChanged
NS.DebugAtEnable = NS.DebugLog.DebugAtEnable
