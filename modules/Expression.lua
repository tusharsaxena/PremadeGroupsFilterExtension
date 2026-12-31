local _, NS = ...
-- modules/Expression.lua — pure: filter options to PGF's Advanced Expression block.
--
-- The addon owns one marked block inside PGF's Advanced Filter Expression. Merge rewrites it,
-- Strip removes it, and the user's own text around it is kept line for line (CRLF is normalized
-- to LF). When the user has real (non-comment) text, it is wrapped as `( ours ) and (` … `)` so
-- an `or` in it cannot leak.
-- `ours` is `( not pgfe_on or ( clauses ) )`: neutral whenever the env hook did not run.

local Expression = NS.Expression or {}
NS.Expression = Expression

Expression.MAX_LENGTH  = 2000 -- PGF's edit box limit (UI/Templates.xml)
Expression.MARK_BEGIN  = "-- [pgfe] begin: managed by Ka0s PGF Extension (Apply rewrites, Clear removes)"
Expression.MARK_END    = "-- [pgfe] end"
Expression.MARK_CLOSE  = "-- [pgfe] close"

local P_BEGIN, P_END, P_CLOSE = "^%s*%-%- %[pgfe%] begin", "^%s*%-%- %[pgfe%] end", "^%s*%-%- %[pgfe%] close"

local function splitLines(text)
    local out = {}
    for line in (text .. "\n"):gmatch("(.-)\r?\n") do out[#out + 1] = line end
    return out
end

-- Mirror of PGF.UI_NormalizeExpression: drop comment lines, trim, join with spaces.
function Expression.Normalize(text)
    local parts = {}
    for line in (text or ""):gmatch("([^\n]+)") do
        if not line:match("^%s*%-%-") then
            local t = line:match("^%s*(.-)%s*$")
            if t ~= "" then parts[#parts + 1] = t end
        end
    end
    return table.concat(parts, " ")
end

-- Clause order is fixed: regions, playstyles, samespec, sameclassrole, experienced leader, age,
-- blocked leaders. The last is `not pgfe_blocked` (PGFE-3): the env hook answers it per result from
-- the blocklist, so blocking or unblocking a leader never needs a re-apply.
-- (No leader-rating clause: PGF's own M+ Rating row filters on mprating.)
function Expression.BuildClauses(opts)
    local c = {}
    if opts.regions and #opts.regions > 0 then
        c[#c + 1] = "( " .. table.concat(opts.regions, " or ") .. " )"
    end
    if opts.playstyles and #opts.playstyles > 0 then
        c[#c + 1] = "( " .. table.concat(opts.playstyles, " or ") .. " )"
    end
    if opts.noSameSpec then c[#c + 1] = "pgfe_samespec == 0" end
    if opts.noSameClassRole then c[#c + 1] = "pgfe_sameclassrole == 0" end
    if opts.experiencedLeader and opts.keyLevel then
        c[#c + 1] = ("( mpmapintime and mpmapmaxkey >= %d )"):format(opts.keyLevel)
    end
    if opts.maxAge then c[#c + 1] = ("age <= %d"):format(opts.maxAge) end
    if opts.blocked then c[#c + 1] = "not pgfe_blocked" end
    return c
end

-- Returns the user's text with every managed line removed, and ok. Three shapes are damage: a
-- begin marker without an end marker, a close marker not followed by a `)` line, and a wrapped
-- block (its body ends `and (`) with no close + `)` pair after it. Deleting both the close marker
-- and its `)` is refused too (conservative). On damage the input comes back unchanged with
-- ok = false so the caller never writes over text it cannot account for.
function Expression.Strip(text)
    text = text or ""
    local lines, out, i = splitLines(text), {}, 1
    local wrapped, closed = false, false
    while i <= #lines do
        local line = lines[i]
        if line:find(P_BEGIN) then
            local j = i + 1
            while j <= #lines and not lines[j]:find(P_END) do j = j + 1 end
            if j > #lines then return text, false end
            wrapped = wrapped or (j > i + 1 and lines[j - 1]:match("and %(%s*$") ~= nil)
            i = j + 1
        elseif line:find(P_CLOSE) then
            if not (lines[i + 1] and lines[i + 1]:match("^%s*%)%s*$")) then return text, false end
            closed = true
            i = i + 2
        else
            out[#out + 1] = line
            i = i + 1
        end
    end
    if wrapped and not closed then return text, false end
    return table.concat(out, "\n"), true
end

--- Does the text carry the managed block's begin marker?
function Expression.HasBlock(text)
    return (text or ""):find("-- [pgfe] begin", 1, true) ~= nil
end

-- True when a line that PGF keeps (not a whole-line comment) carries a `--` outside a quoted
-- string. PGF joins the kept lines with spaces, so such a comment swallows everything after it,
-- the wrapper's closing `)` included, and the joined expression no longer compiles.
function Expression.HasInlineComment(text)
    for line in (text or ""):gmatch("([^\n]+)") do
        if not line:match("^%s*%-%-") then
            local quote, i, n = nil, 1, #line
            while i <= n do
                local ch = line:sub(i, i)
                if quote then
                    if ch == "\\" then i = i + 1 elseif ch == quote then quote = nil end
                elseif ch == '"' or ch == "'" then
                    quote = ch
                elseif ch == "-" and line:sub(i + 1, i + 1) == "-" then
                    return true
                end
                i = i + 1
            end
        end
    end
    return false
end

-- Returns the new expression text, or nil and "damaged" / "comment" / "toolong". "comment" is user
-- text with an inline `--` (HasInlineComment): wrapping it would hand PGF an unclosed `(`.
function Expression.Merge(text, clauses)
    local user, ok = Expression.Strip(text)
    if not ok then return nil, "damaged" end
    if #clauses == 0 then return user end
    if Expression.HasInlineComment(user) then return nil, "comment" end
    -- `not pgfe_on or`: the block lives in PGF's state, which outlives this addon's runtime (a
    -- stand-down, an AddOns-list disable, an uninstall). Only the env hook sets pgfe_on, so when it
    -- did not run the block passes every group instead of comparing nil pgfe_* values.
    local body = "( not pgfe_on or ( " .. table.concat(clauses, " and ") .. " ) )"
    local out
    if Expression.Normalize(user) == "" then
        -- Comment-only (or empty) user text: wrapping it would hand PGF `( … ) and ( )`.
        out = Expression.MARK_BEGIN .. "\n" .. body .. "\n" .. Expression.MARK_END
        if user ~= "" then out = out .. "\n" .. user end
    else
        out = table.concat({ Expression.MARK_BEGIN, body .. " and (", Expression.MARK_END,
            user, Expression.MARK_CLOSE, ")" }, "\n")
    end
    if #out > Expression.MAX_LENGTH then return nil, "toolong" end
    return out
end
