local _, NS = ...
-- settings/Schema.lua — the schema rows and the one write seam every settings path goes through.
--
-- One row per setting drives the panel widget, `/pgfe list|get|set|reset` and the defaults reset
-- (architecture-§5). This file declares none; they are spliced in at load. settings/Panel.lua adds
-- the General page's: the Master controls rows (composed by LibKa0s-Options-1.0), the Filters rows,
-- the Region tags rows, the Window rows and the Skin tab's skin.* rows. settings/Blocklist.lua adds
-- the Blocked Leaders page's row. The filter options are NOT schema rows: they are the attached
-- panel's per-character state, written by modules/Filters.lua (docs/ARCHITECTURE.md -> Settings
-- Schema names every store and its one owner).

local PGFE = NS.addon
local L    = NS.L
local C    = NS.C

PGFE.Settings = PGFE.Settings or {}
local Settings   = PGFE.Settings
Settings.Schema  = {}
Settings.Helpers = Settings.Helpers or {}
local Schema  = Settings.Schema
local Helpers = Settings.Helpers

local function pout(...) return NS.Print(...) end

local function deepcopy(v)
    if type(v) ~= "table" then return v end
    local c = {}
    for k, val in pairs(v) do c[k] = deepcopy(val) end
    return c
end

-- The test mode's row (R7-PG): modules/Panel.lua holds the flag. A refused start (combat, no PGF
-- dialog) prints why; one refused because the addon is stood down says nothing, as a feature row does.
local TEST_MODE = {
    get = function() return NS.Panel ~= nil and NS.Panel.IsTestMode() end,
    set = function(v)
        local ok, why = NS.Panel.SetTestMode(v)
        if not ok and why then pout(why) end
    end,
}

-- Session-only rows: storage is the console's or the panel's own flag, never SavedVariables.
local SESSION = {
    ["state.debugConsole"] = function()
        local DL = NS.DebugLog
        return DL and DL.ConsoleCheckbox and DL:ConsoleCheckbox() or nil
    end,
    ["state.testMode"] = function()
        return NS.Panel and NS.Panel.SetTestMode and TEST_MODE or nil
    end,
}

-- The Minimap button row reads and writes LibDBIcon's own `hide` in the GLOBAL store, inverted
-- (launcher-§3). There is no `shown` key anywhere.
local MINIMAP_PATH = "global.minimap.shown"
local function minimapStore()
    local db = PGFE.db
    return db and db.global and db.global.minimap
end
local GLOBAL = {
    [MINIMAP_PATH] = {
        get = function()
            local t = minimapStore()
            return not (t and t.hide)
        end,
        set = function(v)
            local t = minimapStore()
            if t then t.hide = not v end
            if NS.Launcher then NS.Launcher:SetShown(v and true or false) end
        end,
    },
}

--- Bind get/set closures onto the composed rows whose storage is not a profile path.
function Settings.StampClosureRows(rows)
    for _, row in ipairs(rows or {}) do
        local path = type(row) == "table" and row.path or nil
        local session, g = SESSION[path], GLOBAL[path]
        if session then
            row.get = function()
                local spec = session()
                return spec and spec.get() or false
            end
            row.set = function(v)
                local spec = session()
                if spec then spec.set(v and true or false) end
            end
        elseif g then
            row.get = g.get
            row.set = function(v) g.set(v and true or false) end
        end
    end
end

-- The [Set] line's value where its plain text would mislead: a color as its three channels, and a
-- test mode start that was refused. nil leaves the value to the seam, which calls this only while
-- logging is on.
local function formatForLog(row, value)
    if row.type == "color" and type(value) == "table" then
        return string.format("%.2f %.2f %.2f", tonumber(value.r) or 0, tonumber(value.g) or 0,
            tonumber(value.b) or 0)
    end
    if row.path == "state.testMode" and value and not TEST_MODE.get() then
        return "true (refused, still false)"
    end
end

-- THE WRITE SEAM. The panel checkbox, the CLI and the resets all land in S.Set.
local S = Settings.SchemaLib:New{
    rows         = Schema,
    resolveRoot  = function() return PGFE.db and PGFE.db.profile, 1 end,
    announce     = function() Helpers.RefreshAll() end,
    debug        = function(tag, fmt, ...) NS.Debug(tag, fmt, ...) end,
    debugEnabled = function() return NS.State.debug == true end,
    format       = formatForLog,
    print        = pout,
    -- The minimap button is a per-installation display preference: neither reset may touch it.
    resetExempt  = { [MINIMAP_PATH] = true },
}
NS.SchemaRuntime = S

Helpers.Get, Helpers.Set, Helpers.FindSchema, Helpers.ApplyDefault =
    S.Get, S.Set, S.FindRow, S.ApplyDefault
Settings.ConsumeResetCount = S.ConsumeResetCount

local VALID_TYPES = { bool = true, number = true, string = true, color = true }

--- Validate every row; returns the error count. The two `schema error` lines below are developer
--- diagnostics for a malformed row, not player-facing text, so they stay literal (not through NS.L).
function Helpers.ValidateSchema()
    local errors = S.Validate{ types = VALID_TYPES }
    for i, def in ipairs(Schema) do
        if type(def) == "table" then
            local where = "row #" .. i .. " (" .. tostring(def.path or "<no path>") .. ")"
            if type(def.section) ~= "string" then
                pout("|cffff0000schema error|r: " .. where .. ": missing or non-string `section`")
                errors = errors + 1
            end
            -- A note row is text in the schema: it has `text` (the library checks it), no label.
            if def.type ~= "note" and type(def.label) ~= "string" then
                pout("|cffff0000schema error|r: " .. where .. ": missing or non-string `label`")
                errors = errors + 1
            end
        end
    end
    return errors
end

--- The AceDB defaults tree: defaults/Profile.lua's three scopes, then every stored schema row.
function Settings.BuildDefaults()
    local out = {
        profile = deepcopy(C.PROFILE),
        char    = deepcopy(C.CHAR_DEFAULTS),
        global  = deepcopy(C.GLOBAL_DEFAULTS),
    }
    for _, def in ipairs(Schema) do
        if def.path and not def.sessionOnly and not GLOBAL[def.path] then
            local segs = {}
            for part in string.gmatch(def.path, "[^.]+") do segs[#segs + 1] = part end
            local parent = out.profile
            for i = 1, #segs - 1 do
                parent[segs[i]] = parent[segs[i]] or {}
                parent = parent[segs[i]]
            end
            parent[segs[#segs]] = deepcopy(def.default)
        end
    end
    return out
end

local function notGlobal(row) return not GLOBAL[row.path] end

--- The global reset IS a profile reset (options-ui-§12); the walk keeps only session rows.
function Settings.VetoedFromResetAll(row)
    return row.page == "profiles" or not row.sessionOnly
end

--- The active profile reset, counted for the OnProfileReset line (core/PGFE.lua) over the
--- profile's rows only (the global ones survive a profile reset). The descriptor's `resetProfile`
--- (settings/OptionsSetup.lua), so the library's O.RestoreAllDefaults runs it inside its bracket.
function Settings.ResetProfileCounted()
    local db = PGFE.db
    if not (db and db.ResetProfile) then return end
    local ok, err = pcall(S.ResetCounted, function() db:ResetProfile() end, notGlobal)
    if not ok then
        NS.Debug("Set", "reset profile '%s' to defaults (stopped by an error)", db:GetCurrentProfile())
        error(err, 0)
    end
end

--- Reset all settings WITHOUT LibKa0s-Options (settings/OptionsSetup.lua's library-absent branch
--- only): the profile reset, then the session rows. With the library this is O.RestoreAllDefaults,
--- never shadowed (anti-pattern #47, PGE-41).
function Settings.RestoreAllFallback()
    Settings.ResetProfileCounted()
    S.BulkRun("reset", "profile", function(info)
        info.profileReset = true
        for _, def in ipairs(Schema) do
            if not Settings.VetoedFromResetAll(def) then S.ApplyDefault(def) end
        end
    end)
end

function Helpers.RefreshAll()
    local H = Settings.Helpers
    if H and H.RefreshScalars then H.RefreshScalars() end
end

-- The popup's data when `/pgfe resetall` raised it. The slash verb is not the options surface and
-- keeps the addon's own combat rule, which lets the reset run (options-ui-§2).
Settings.RESET_FROM_SLASH = "slash"

function Settings.EnsureResetPopup()
    if Settings._resetPopupRegistered then return end
    Settings._resetPopupRegistered = true
    StaticPopupDialogs["PREMADEGROUPSFILTEREXTENSION_RESET_ALL"] = {
        text         = L["Reset this profile to the addon's defaults? Everything you have configured or added in it is discarded \226\128\148 your other profiles are not affected."],
        button1      = YES or "Yes",
        button2      = NO  or "No",
        timeout      = 0,
        whileDead    = true,
        hideOnEscape = true,
        OnAccept     = function(_, data)
            -- Settings.Helpers at call time: the LibKa0s-Options instance once it loaded.
            local H = Settings.Helpers
            -- Opened from the settings, the popup sits above the page's combat cover, so an accept
            -- can arrive mid-pull: refused through the library, which prints its gray notice once
            -- per combat (options-ui-§2, LibKa0s v1.130.0). The press was refused at the control.
            if data ~= Settings.RESET_FROM_SLASH and H.RefuseInCombat("reset", "all") then return end
            H.RestoreAllDefaults()
            pout(L["all settings reset to defaults"])
        end,
        OnHide       = NS.RestorePopupStrata,   -- puts back a lift over the panel (core/Popup.lua)
    }
end
