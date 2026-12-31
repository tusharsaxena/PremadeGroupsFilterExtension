local _, NS = ...
-- modules/Presets.lua — named, account-wide snapshots of the filter options (global.presets).
--
-- Save stores a deep copy of char.filters; Load deep-copies back into the live table in place, so
-- every holder of Filters.Get() sees the loaded values and the stored preset is never aliased. Load
-- lays the preset over a copy of the current filter defaults, so a preset saved before a filter key
-- existed still loads a complete option set.
--
-- The selected preset (the panel dropdown's choice) is per character, in char.selectedPreset, so it
-- survives a reload or login. Save and Load select; Delete clears it. A name another character
-- deleted from the shared registry reads back as no selection; GetSelected is a pure read, and the
-- stale name is dropped at login by PruneSelection (PGFE:OnInitialize), never by the getter.

local Presets = NS.Presets or {}
NS.Presets = Presets

local function copy(src)
    local out = {}
    for k, v in pairs(src) do out[k] = type(v) == "table" and copy(v) or v end
    return out
end

local function store() return NS.addon.db.global.presets end

local function cleanName(name)
    return type(name) == "string" and name:match("^%s*(.-)%s*$") or ""
end

local function char() return NS.addon.db.char end

--- @return string|nil name  the selected preset, nil when none is selected or it no longer exists.
--- A pure read: a stale name stays stored until PruneSelection runs.
function Presets.GetSelected()
    local name = char().selectedPreset
    if name ~= nil and store()[name] == nil then return nil end
    return name
end

--- Drop a selection whose preset another character deleted from the shared registry. Called once
--- from PGFE:OnInitialize, after AceDB and the migrations; global.presets cannot change under this
--- character mid-session except through Delete, which clears its own selection.
function Presets.PruneSelection()
    local name = char().selectedPreset
    if name ~= nil and store()[name] == nil then
        char().selectedPreset = nil
        -- Held until logging is turned on: at login it is always off.
        NS.DebugAtEnable("Preset", "selection '%s' pruned: gone from the registry", name)
    end
end

function Presets.List()
    local names = {}
    for name in pairs(store()) do names[#names + 1] = name end
    table.sort(names)
    return names
end

-- ── Premade Groups Filter's own part (PGFE-27) ───────────────────────────────────────────────────
--
-- A preset also carries PGF's Dungeons panel state, as preset.pgf = { version, fields, dungeons,
-- expression }, read and written only through core/PGFBridge.lua:
--   fields      the panel's own rows (Bridge.GetDungeonFilters: rating, members, roles, difficulty,
--               the four boxes), never the positional dungeon1..8 keys;
--   dungeons    the ticked rows by challenge-mode id, [cmID] = true. While an Apply holds the
--               player's own picks (char.dungeonSnapshot, PGE-50) those are stored, not Apply's;
--               a cmID gone with a new season simply ticks nothing;
--   expression  the user's part of the advanced filter, the [pgfe] block stripped
--               (Expression.Strip), so a load never doubles the block. Absent when the block was
--               damaged at save; the load then leaves the expression alone.
-- The part is read and written only while PGF's dialog is on the Dungeons category, minimized or
-- not (owner ruling, 2026-12-13): minimized, the state is written for PGF's next SwitchToPanel Init.
-- A load writes the user's expression without the block and drops the Apply snapshot, so PGF ends
-- in the not-applied state the preset recorded; Apply then rebuilds the block from the loaded
-- options. A preset with no pgf key (saved before PGFE-27) leaves PGF untouched.

local PGF_PART_VERSION = 1

-- The note key (a NS.L key) and its format argument when PGF's part cannot be read or written now.
local function pgfBlocked(loading)
    if loading and InCombatLockdown() then return "MSG_PRESET_PGF_COMBAT" end
    local ok, missing = NS.Bridge.Check()
    if not ok then return "MSG_PRESET_PGF_MISSING", missing end
    if not NS.Bridge.IsDungeonCategory() then return "MSG_PRESET_PGF_NOT_DUNGEONS" end
end

-- part, noteKey, noteArg: part nil when it was skipped.
local function capturePGF()
    local key, arg = pgfBlocked(false)
    if key then return nil, key, arg end
    local fields = NS.Bridge.GetDungeonFilters()
    if not fields then return nil, "MSG_PRESET_PGF_NOT_DUNGEONS" end
    local picks = char().dungeonSnapshot or NS.Bridge.GetDungeons() or {}
    local part = { version = PGF_PART_VERSION, fields = fields, dungeons = copy(picks) }
    local user, ok = NS.Expression.Strip(NS.Bridge.GetExpression())
    if not ok then return part, "MSG_PRESET_PGF_DAMAGED" end
    part.expression = user
    return part
end

-- noteKey, noteArg, or nil when the part was written.
local function restorePGF(name, part)
    if type(part) ~= "table" or part.version ~= PGF_PART_VERSION then return "MSG_PRESET_PGF_NONE", name end
    local key, arg = pgfBlocked(true)
    if key then return key, arg end
    if not NS.Bridge.SetDungeonFilters(type(part.fields) == "table" and part.fields or {}) then
        return "MSG_PRESET_PGF_NOT_DUNGEONS"
    end
    NS.Bridge.SetDungeons(type(part.dungeons) == "table" and part.dungeons or {})
    char().dungeonSnapshot = nil
    if type(part.expression) == "string" then NS.Bridge.SetExpression(part.expression) end
    NS.Bridge.Commit()
end

-- ok, err | ok, noteKey, noteArg. err "badName" for an empty or whitespace-only name. An existing
-- preset is overwritten. noteKey (a NS.L key) says why PGF's part was skipped or trimmed.
function Presets.Save(name)
    name = cleanName(name)
    if name == "" then
        NS.Debug("Preset", "save refused: badName")
        return false, "badName"
    end
    local preset = copy(NS.Filters.Get())
    local part, note, arg = capturePGF()
    preset.pgf = part
    store()[name] = preset
    char().selectedPreset = name
    NS.Debug("Preset", "saved '%s' (pgf %s)", name, part and (note or "ok") or tostring(note))
    return true, note, arg
end

-- ok, err | ok, noteKey, noteArg. err "missing" when no preset has this name. The extension's
-- options always load; noteKey (a NS.L key) says why PGF's part was not written.
function Presets.Load(name)
    name = cleanName(name)
    local src = store()[name]
    if not src then
        NS.Debug("Preset", "load '%s' refused: missing", name)
        return false, "missing"
    end
    local fresh = copy(NS.C.CHAR_DEFAULTS.filters)
    for k, v in pairs(copy(src)) do
        if k ~= "pgf" then fresh[k] = v end
    end
    local live = NS.Filters.Get()
    for k in pairs(live) do live[k] = nil end
    for k, v in pairs(fresh) do live[k] = v end
    char().selectedPreset = name
    local note, arg = restorePGF(name, src.pgf)
    NS.Debug("Preset", "loaded '%s' (pgf %s)", name, note or "ok")
    return true, note, arg
end

--- Print a Save/Load note (the PGF part's skip reason) through NS.Print; nothing when there is none.
function Presets.Report(note, arg)
    if note then NS.Print(NS.L[note]:format(arg)) end
end

function Presets.Delete(name)
    name = cleanName(name)
    local presets = store()
    if presets[name] == nil then
        NS.Debug("Preset", "delete '%s': absent", name)
    else
        presets[name] = nil
        if char().selectedPreset == name then char().selectedPreset = nil end
        NS.Debug("Preset", "deleted '%s'", name)
    end
    return true
end
