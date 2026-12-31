local _, NS = ...
-- modules/Filters.lua — the per-character filter options (char.filters).
--
-- Get() hands out the live AceDB table itself, so the panel, presets and Apply all read and write
-- the same storage; Presets.Load refills it in place to keep that identity stable.

local Filters = NS.Filters or {}
NS.Filters = Filters

function Filters.Get() return NS.addon.db.char.filters end

-- One `[Set]` line per change, written by the functions that change an option (PGE-57). A preset load
-- refills the table without them and has its own `[Preset]` line.
local function logChange(key, value) NS.Debug("Set", "filters.%s = %s", key, value) end

-- A changed set (`regions`, `playstyles`): its ticked keys sorted, or Any, as /pgfe diagnostics prints
-- them. The gate is asked first, so nothing is joined while logging is off.
local function logSet(name, set)
    if not (NS.State and NS.State.debug) then return end
    local keys = {}
    for k, on in pairs(set) do
        if on then keys[#keys + 1] = k end
    end
    table.sort(keys)
    logChange(name, #keys > 0 and table.concat(keys, ",") or "Any")
end

function Filters.Set(key, value)
    local f = Filters.Get()
    if f[key] == value then return end
    f[key] = value
    logChange(key, value)
end

-- "Enable the extension's filters": the `filtersActive` profile setting (a schema row,
-- settings/Panel.lua), not a filter option, so presets never carry it.
function Filters.IsActive()
    local p = NS.addon.db and NS.addon.db.profile
    return not (p and p.filtersActive == false)
end

-- Through the schema seam, so the settings page, `/pgfe set filtersActive` and the panel all run the
-- row's onChange (Apply.OnFiltersToggled).
function Filters.SetActive(on)
    NS.addon.Settings.Helpers.Set("filtersActive", on and true or false)
end

-- The composition exclusions, in menu order. Booleans in `filters` (noSameSpec, noSameClassRole),
-- applied only while `compositionEnabled` is on.
Filters.COMPOSITION = { "noSameSpec", "noSameClassRole" }

function Filters.ToggleComposition(key)
    local f = Filters.Get()
    f[key] = not f[key]
    logChange(key, f[key])
end

function Filters.ClearComposition()
    local f, any = Filters.Get(), false
    for _, k in ipairs(Filters.COMPOSITION) do
        any = any or f[k]
        f[k] = false
    end
    if any then logChange("composition", "Any") end
end

function Filters.SelectedComposition()
    local out, f = {}, Filters.Get()
    for _, k in ipairs(Filters.COMPOSITION) do
        if f[k] then out[#out + 1] = k end
    end
    return out
end

-- PGF's playstyle keywords (Main.lua: env.learning / relaxed / competitive / carry, one per
-- Enum.LFGEntryGeneralPlaystyle value 1..4), in the game's own order.
Filters.PLAYSTYLES = { "learning", "relaxed", "competitive", "carry" }

-- A multi-select with every option ticked means the same as none ticked: Any (no clause).
function Filters.IsAny(selected, total) return #selected == 0 or #selected >= total end

-- The keys of `set` that are among `keys`, in `keys` order.
local function selectedIn(set, keys)
    local out = {}
    for _, k in ipairs(keys) do
        if set[k] then out[#out + 1] = k end
    end
    return out
end

-- Answers whether anything was ticked.
local function clearIn(set, keys)
    local any = false
    for _, k in ipairs(keys) do
        any = any or set[k]
        set[k] = nil
    end
    return any
end

local function isFull(set, keys) return #keys > 0 and #selectedIn(set, keys) >= #keys end

-- Toggle `key` in `set` over the options `keys`. A stored all-ticked set is Any, so it is cleared
-- first and the tick selects that one option; ticking the last unticked option clears the set to
-- Any. With no option list (an unsupported portal) it is a plain toggle.
local function toggleIn(set, keys, key)
    if isFull(set, keys) then clearIn(set, keys) end
    set[key] = (not set[key]) or nil
    if isFull(set, keys) then clearIn(set, keys) end
end

local function portalKeys(portal) return (portal and NS.Regions.KEYS[portal]) or {} end

function Filters.ToggleRegion(key, portal)
    local set = Filters.Get().regions
    toggleIn(set, portalKeys(portal), key)
    logSet("regions", set)
end

function Filters.TogglePlaystyle(key)
    local set = Filters.Get().playstyles
    toggleIn(set, Filters.PLAYSTYLES, key)
    logSet("playstyles", set)
end

-- Any: this portal's regions untick (another portal's stay as stored); nil portal clears nothing.
function Filters.ClearRegions(portal)
    local set = Filters.Get().regions
    if clearIn(set, portalKeys(portal)) then logSet("regions", set) end
end

function Filters.ClearPlaystyles()
    local set = Filters.Get().playstyles
    if clearIn(set, Filters.PLAYSTYLES) then logSet("playstyles", set) end
end

-- The selected playstyle keys in PLAYSTYLES order.
function Filters.SelectedPlaystyles()
    return selectedIn(Filters.Get().playstyles or {}, Filters.PLAYSTYLES)
end

-- The selected region keys that belong to this portal, in Regions.KEYS[portal] order. A nil portal
-- (unsupported region) selects nothing.
function Filters.SelectedRegions(portal)
    return selectedIn(Filters.Get().regions, portalKeys(portal))
end

Filters.MAX_AGE   = 240

-- The selected regions as a clause list, or nil for no region clause: regions off, an unsupported
-- portal, or Any (none selected, or every one of this portal's regions).
local function regionClause(f, portal)
    if not (f.regionsEnabled and portal) then return nil end
    local selected = Filters.SelectedRegions(portal)
    if Filters.IsAny(selected, #portalKeys(portal)) then return nil end
    return selected
end

-- The selected playstyles, or nil for no playstyle clause: off, or Any (none or all selected).
local function playstyleClause(f)
    if not f.playstyleEnabled then return nil end
    local selected = Filters.SelectedPlaystyles()
    if Filters.IsAny(selected, #Filters.PLAYSTYLES) then return nil end
    return selected
end

-- The opts table Expression.BuildClauses takes. Regions per regionClause, playstyles per
-- playstyleClause; maxAge only when enabled; keyLevel always; blocked always (PGFE-3): the clause is
-- in every block Apply writes, and the env hook decides per result (modules/Blocklist.lua), so a
-- block, an unblock or the "Hide blocked leaders" switch takes effect with no re-apply.
function Filters.ToClauseOpts(portal)
    local f = Filters.Get()
    return {
        regions = regionClause(f, portal),
        playstyles = playstyleClause(f),
        noSameSpec = f.compositionEnabled and f.noSameSpec or nil,
        noSameClassRole = f.compositionEnabled and f.noSameClassRole or nil,
        experiencedLeader = f.experiencedLeader, keyLevel = f.keyLevel,
        maxAge = f.maxAgeEnabled and f.maxAge or nil,
        blocked = true,
    }
end

-- An integer in 1..max.
function Filters.IsWholeInRange(n, max)
    return type(n) == "number" and n >= 1 and n <= max and n == math.floor(n)
end

-- ok, errKey: "badLevel", "badAge" (integer 1..MAX_AGE).
function Filters.Validate()
    local f = Filters.Get()
    if not NS.Targeting.IsValidLevel(f.keyLevel) then return false, "badLevel" end
    if f.maxAgeEnabled and not Filters.IsWholeInRange(f.maxAge, Filters.MAX_AGE) then
        return false, "badAge"
    end
    return true
end

-- Smart key level: with smartKeyLevel on, keyLevel is set to Targeting.SmartLevel over the season's
-- dungeons; with no season data yet the stored level stands. Returns the key level. `dungeons` is a
-- list the caller already read (Season.GetDungeons; false for "still loading"), so one event reads
-- the season once (PGE-47); nil reads it here.
function Filters.ApplySmartLevel(dungeons)
    local f = Filters.Get()
    if not f.smartKeyLevel then return f.keyLevel end
    if dungeons == nil then dungeons = NS.Season.GetDungeons() end
    local level = NS.Targeting.SmartLevel(dungeons or nil)
    if level then Filters.Set("keyLevel", level) end
    return f.keyLevel
end
