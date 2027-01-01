local _, NS = ...
-- modules/Apply.lua — Apply and Clear orchestration over the bridge.
--
-- Every refusal is decided BEFORE anything is written: combat, a missing PGF seam, the dialog not
-- on the dungeon category, the dialog minimized (PGF then filters with its mini panel, so the
-- dungeon state would not take effect), invalid options, season data still loading, nothing untimed, and an expression
-- the merge refuses. Each return is `ok, msgKey, ...` where `...` are the format arguments of
-- NS.L[msgKey]. With Smart on, Run recomputes the key level once the prechecks pass
-- (Filters.ApplySmartLevel), so `/pgfe apply` and the button target the same level. Search() is
-- called only when the caller is inside a hardware event (opts.search). Every end writes one `[Apply]` /
-- `[Clear]` debug line: refuse() the refusals, logApplied() and Clear itself what was written. The
-- player's own expression text is never in one.
--
-- The dungeon checkboxes Apply replaces are the player's: the first Apply that writes them stores the
-- ticks it found in char.dungeonSnapshot ([cmID] = true, kept across a reload like PGF's own state),
-- and Clear hands them back to Bridge.SetDungeons and drops the snapshot (PGE-50). A later Apply while
-- one is held keeps it, so Clear restores the player's picks, never an earlier Apply's.

local Apply = NS.Apply or {}
NS.Apply = Apply

--- "N-N" of the last successful Apply with key targeting on; nil before one, and after an Apply
--- with targeting off (no range was targeted).
Apply.LastRange = nil

local VALIDATION_MSG = { badLevel = "MSG_BAD_LEVEL", badAge = "MSG_BAD_AGE" }
local EXPR_MSG = { damaged = "MSG_DAMAGED", comment = "MSG_INLINE_COMMENT", toolong = "MSG_TOOLONG" }

-- What a refusal turned on, for its debug line: the missing seam, the key level or the age.
local function refusalDetail(key, arg)
    if key == "MSG_NO_PGF" then return "missing", arg end
    local f = NS.Filters.Get()
    if key == "MSG_BAD_LEVEL" or key == "MSG_ALL_TIMED" then return "level", f.keyLevel end
    if key == "MSG_BAD_AGE" then return "age", f.maxAge end
end

-- One debug line per refusal; the arguments pass through unchanged.
local function refuse(tag, key, ...)
    local what, value = refusalDetail(key, (...))
    if what then
        NS.Debug(tag, "refused: %s (%s %s)", key, what, value)
    else
        NS.Debug(tag, "refused: %s", key)
    end
    return false, key, ...
end

-- The one line of an Apply that wrote. `clauses` are this addon's own conditions. The gate is asked
-- first, so nothing is joined while logging is off.
local function logApplied(ticked, clauses, length, searched)
    if not (NS.State and NS.State.debug) then return end
    local filters = table.concat(clauses, " and ")
    local tail = searched and ", searched" or ""
    if ticked then
        NS.Debug("Apply", "ok: %s dungeon rows, range %s, filters: %s, %s expr chars%s", ticked,
            Apply.LastRange, filters, length, tail)
    else
        NS.Debug("Apply", "ok: dungeon rows untouched, filters: %s, %s expr chars%s", filters, length, tail)
    end
end

-- `combatKey` is the act's own combat line: Run's "Cannot apply", Clear's "Cannot clear" (PGE-44).
local function precheck(combatKey)
    if InCombatLockdown() then return combatKey end
    local ok, missing = NS.Bridge.Check()
    if not ok then return "MSG_NO_PGF", missing end
    if not NS.Bridge.IsDungeonCategory() then return "MSG_NOT_DUNGEONS" end
    if not NS.Bridge.IsDungeonPanelActive() then return "MSG_MINIMIZED" end
end

-- nil when key targeting is off (checkboxes left alone); nil, errKey when it cannot proceed.
local function dungeonTargets(f)
    if not f.keyTargeting then return nil end
    local dungeons = NS.Season.GetDungeons()
    if not dungeons then return nil, "MSG_LOADING" end
    local targets = NS.Targeting.Compute(dungeons, f.keyLevel)
    if #targets == 0 then return nil, "MSG_ALL_TIMED" end
    return targets
end

--- Write the options into PGF's dungeon state and expression, then optionally search.
--- @param opts table|nil  { search = bool }
--- @return boolean ok
--- @return string msgKey
function Apply.Run(opts)
    local err, arg = precheck("MSG_COMBAT")
    if err then return refuse("Apply", err, arg) end
    if not NS.Filters.IsActive() then return refuse("Apply", "MSG_INACTIVE") end
    NS.Filters.ApplySmartLevel()
    local portal = NS.Regions.GetPortal()
    local valid, why = NS.Filters.Validate()
    if not valid then return refuse("Apply", VALIDATION_MSG[why]) end
    local f = NS.Filters.Get()
    local targets, tErr = dungeonTargets(f)
    if tErr then return refuse("Apply", tErr, f.keyLevel) end
    local clauses = NS.Expression.BuildClauses(NS.Filters.ToClauseOpts(portal))
    local text, xErr = NS.Expression.Merge(NS.Bridge.GetExpression(), clauses)
    if not text then return refuse("Apply", EXPR_MSG[xErr]) end
    -- The rows PGF actually has for the targets, not #targets (a row without a cmId is skipped).
    local ticked
    if targets then
        local char = NS.addon.db.char
        if char.dungeonSnapshot == nil then char.dungeonSnapshot = NS.Bridge.GetDungeons() or {} end
        ticked = NS.Bridge.SetDungeons(NS.Targeting.ToSet(targets))
    end
    NS.Bridge.SetExpression(text)
    NS.Bridge.Commit()
    Apply.LastRange = targets and NS.Targeting.RangeText(f.keyLevel) or nil
    local searched = opts and opts.search
    logApplied(ticked, clauses, #text, searched)
    if searched then NS.Bridge.Search() end
    if not targets then return true, "MSG_APPLIED_NO_TARGETING" end
    return true, "MSG_APPLIED", ticked, Apply.LastRange
end

--- Remove the managed block, restoring the user's own expression text and the dungeon ticks the
--- first Apply replaced (char.dungeonSnapshot), when it holds one.
--- @return boolean ok
--- @return string msgKey
function Apply.Clear()
    local err, arg = precheck("MSG_COMBAT_CLEAR")
    if err then return refuse("Clear", err, arg) end
    local text, xErr = NS.Expression.Merge(NS.Bridge.GetExpression(), {})
    if not text then return refuse("Clear", EXPR_MSG[xErr]) end
    NS.Bridge.SetExpression(text)
    local char = NS.addon.db.char
    local snap = char.dungeonSnapshot
    if snap then
        NS.Bridge.SetDungeons(snap)
        char.dungeonSnapshot = nil
    end
    NS.Bridge.Commit()
    NS.Debug("Clear", "ok: %s expr chars, dungeon rows %s", #text, snap and "restored" or "untouched")
    return true, "MSG_CLEARED"
end

--- The `filtersActive` row's onChange (settings/Panel.lua): every write of "Enable the extension's
--- filters" lands here, from the panel, the settings page or `/pgfe set`. Off removes the managed block;
--- on writes it back without a search. Only while PGF's dungeon panel is up: otherwise (PGF closed,
--- a profile reset from the settings page) nothing is written or printed, and the block's guard
--- (`pgfe_on`, modules/EnvInject.lua) keeps a block left in PGF's state neutral while it is off.
function Apply.OnFiltersToggled(on)
    if NS.IsStoodDown() then return end
    if NS.Bridge.IsDungeonPanelActive() then
        if on then Apply.Report(Apply.Run{}) else Apply.Report(Apply.Clear()) end
    else
        NS.Debug("Apply", "filters switch: nothing written, the Dungeons panel is not open")
    end
    if NS.Panel and NS.Panel.Refresh then NS.Panel.Refresh() end
end

--- Print a Run/Clear result through NS.Print.
function Apply.Report(_, key, ...)
    if key then NS.Print(NS.L[key]:format(...)) end
end
