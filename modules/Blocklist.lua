local _, NS = ...
-- modules/Blocklist.lua — the leader blocklist (PGFE-3, issue #3): group leaders the player never
-- wants to see again.
--
-- The list is account-wide, `global.blocklist`, keyed by the normalized `name-realm` (Blocklist.Key)
-- and holding `{ name = "Name-Realm", note = "", added = <time()> }`. Owner ruling 2026-12-13: leader
-- only (members are not matched), no expiry, a "Blocked by PGFE" tooltip line, no import or export.
--
-- Three surfaces read it, none of them a re-apply:
--   * modules/EnvInject.lua sets `pgfe_blocked` on every search result through PGF's env hook, so the
--     managed block's `not pgfe_blocked` clause (modules/Expression.lua) hides the group on the next
--     filter pass. `pgfe_blocked` answers false while "Hide blocked leaders" (`hideBlockedLeaders`)
--     is off, so that switch also needs no re-apply.
--   * the search entry's right-click menu (Menu.ModifyMenu on Blizzard's "MENU_LFG_FRAME_SEARCH_ENTRY"
--     tag) offers Block leader (PGFE) or Unblock leader (PGFE).
--   * the search entry's tooltip (a post-hook on LFGListUtil_SetSearchEntryTooltip) adds "Blocked by
--     PGFE" for a blocked leader, whether or not the group is hidden. The line is
--     Blocklist.TooltipLine(), which the Blocked Leaders page's General tab also previews
--     (settings/Blocklist.lua; TS-1 of docs/test-sim/2026-12-14/), so the two cannot drift.
-- Every list change asks PGF to filter the shown results again (Bridge.Refilter), so a block from the
-- menu takes the group off the list at once, and refreshes the settings page.

local Blocklist = NS.Blocklist or {}
NS.Blocklist = Blocklist

-- The settings page's list and the CLI read entries through these; the store is the global scope.
local function store()
    local g = NS.addon.db and NS.addon.db.global
    if not g then return nil end
    if type(g.blocklist) ~= "table" then g.blocklist = {} end
    return g.blocklist
end
Blocklist.Store = store

local function trim(s) return (s:gsub("^%s+", ""):gsub("%s+$", "")) end

--- The normalized key and the display name for a typed or listed `Name` / `Name-Realm`, or nil.
--- The character name is lowercased (byte-wise, as PremadeRegions and modules/Regions.lua do); the
--- realm goes through Regions.Normalize, which drops spaces, hyphens and apostrophes, so
--- "Bob-Azjol-Nerub", "bob-AzjolNerub" and "Bob-Azjol Nerub" are one leader. A name with no realm is
--- on the player's own realm. The display name keeps the name as given and the realm as given, or
--- the player's realm with its spaces dropped (the form Group Finder prints).
--- @return string|nil key
--- @return string|nil display
function Blocklist.Key(raw)
    if type(raw) ~= "string" or not NS.IsConcatSafe(raw) then return nil end
    raw = trim(raw)
    local name, realm = raw:match("^([^%-%s]+)%-(.+)$")
    if not name then
        name = raw:match("^([^%-%s]+)$")
        if not name then return nil end
        realm = NS.Regions.PlayerRealm()
        if not realm then return nil end
        realm = realm:gsub("%s", "")
    end
    local nrealm = NS.Regions.Normalize(realm)
    if nrealm == "" then return nil end
    return name:lower() .. "-" .. nrealm, name .. "-" .. realm
end

--- Is anyone on the list? The env hook's fast path: an empty list costs one next() per result.
function Blocklist.IsEmpty()
    local s = store()
    return s == nil or next(s) == nil
end

--- How many leaders are blocked.
function Blocklist.Count()
    local n = 0
    for _ in pairs(store() or {}) do n = n + 1 end
    return n
end

--- Is this leader name (a search result's `leaderName`, or a typed name) on the list? A nil, empty
--- or protected ("secret") name is never blocked: it cannot be read, so it cannot be matched.
function Blocklist.IsBlocked(leaderName)
    if Blocklist.IsEmpty() then return false end
    local key = Blocklist.Key(leaderName)
    return key ~= nil and store()[key] ~= nil
end

--- "Hide blocked leaders" (profile `hideBlockedLeaders`): the env reads it per result.
function Blocklist.HidesBlocked()
    local p = NS.addon.db and NS.addon.db.profile
    return not (p and p.hideBlockedLeaders == false)
end

--- `pgfe_blocked` for one result: blocked, and the switch on.
function Blocklist.EnvValue(leaderName)
    return Blocklist.HidesBlocked() and Blocklist.IsBlocked(leaderName)
end

-- The sorted list Entries() answers, kept until the list changes (PL-R-PremadeGroupsFilterExtension,
-- CACHE): every page redraw read a fresh copy and sort of the whole list. `kept.store` is the store
-- table it was built from, so a store replaced underneath (a reset of the global scope) is seen.
local kept = { store = nil, list = nil }
local function forget() kept.store, kept.list = nil, nil end

-- The line of a block or unblock, with the reason when the shown groups are not filtered again. The
-- gate is asked first, so the list is counted only while logging is on.
local function logChanged(what, display)
    if not (NS.State and NS.State.debug) then return end
    local why = NS.Bridge.RefilterBlocked()
    if why then
        NS.Debug("Blocklist", "%s %s (%d listed); shown groups not filtered again: %s", what, display,
            Blocklist.Count(), why)
    else
        NS.Debug("Blocklist", "%s %s (%d listed)", what, display, Blocklist.Count())
    end
end

-- After a change: PGF filters the shown results again, the settings page redraws.
local function changed(what, display)
    forget()
    logChanged(what, display)
    NS.Bridge.Refilter()
    local S = NS.addon.Settings
    if S and S.RefreshBlocklistPage then S.RefreshBlocklistPage() end
end

-- A refused add or remove: one line naming the reason, and the leader when the name could be read.
local function refused(act, why, name)
    if name then
        NS.Debug("Blocklist", "%s '%s' refused: %s", act, name, why)
    else
        NS.Debug("Blocklist", "%s refused: %s", act, why)
    end
    return false, why
end

--- Add a leader. Answers ok, then the display name, or false and "badName" / "already".
--- @param note string|nil  the reason, kept as typed (trimmed)
function Blocklist.Add(raw, note)
    local key, display = Blocklist.Key(raw)
    if not key then return refused("add", "badName") end
    local s = store()
    if not s then return refused("add", "badName") end
    if s[key] then
        refused("add", "already", s[key].name)
        return false, "already", s[key].name
    end
    s[key] = { name = display, note = type(note) == "string" and trim(note) or "", added = time() }
    changed("blocked", display)
    return true, display
end

--- Remove a leader. Answers ok, then the display name, or false and "badName" / "notListed".
function Blocklist.Remove(raw)
    local key, display = Blocklist.Key(raw)
    if not key then return refused("remove", "badName") end
    local s = store()
    local entry = s and s[key]
    if not entry then return refused("remove", "notListed", display) end
    s[key] = nil
    changed("unblocked", entry.name)
    return true, entry.name
end

--- Remove by stored key (the settings page's Remove button, which holds the key it drew).
function Blocklist.RemoveKey(key)
    local s = store()
    local entry = s and s[key]
    if not entry then return false end
    s[key] = nil
    changed("unblocked", entry.name)
    return true
end

--- Replace the note of a stored key. No refilter: a note filters nothing. The debug line names the
--- leader and never quotes the note.
function Blocklist.SetNote(key, note)
    local s = store()
    local entry = s and s[key]
    if not entry then return false end
    note = type(note) == "string" and trim(note) or ""
    if note == entry.note then return true end
    entry.note = note
    forget()
    NS.Debug("Blocklist", "note changed for %s", entry.name)
    return true
end

--- The stored note of a key, "" for a leader not on the list.
function Blocklist.Note(key)
    local s = store()
    local entry = s and s[key]
    return entry and tostring(entry.note or "") or ""
end

--- Every entry, sorted by display name (case-insensitive), as `{ key, name, note, added }` copies.
--- The list is kept and answered again until the list changes (every change through this module
--- forgets it), so a caller reads it and never writes it.
function Blocklist.Entries()
    local s = store()
    if kept.list and kept.store == s then return kept.list end
    local out = {}
    for key, e in pairs(s or {}) do
        if type(e) == "table" then
            out[#out + 1] = { key = key, name = tostring(e.name or key), note = tostring(e.note or ""),
                added = tonumber(e.added) }
        end
    end
    table.sort(out, function(a, b) return a.name:lower() < b.name:lower() end)
    kept.store, kept.list = s, out
    return out
end

--- The date an entry was added, as YYYY-MM-DD; "?" when unknown.
function Blocklist.DateText(added)
    if type(added) ~= "number" then return "?" end
    return date("%Y-%m-%d", added)
end

-- ── The acts with their chat line (the menu, the slash verbs and the settings page) ───────────────

--- Block, and say so in chat. Answers ok.
function Blocklist.Block(raw, note)
    local ok, a, b = Blocklist.Add(raw, note)
    if ok then
        NS.Print(NS.L.MSG_BLOCKED:format(a))
    elseif a == "already" then
        NS.Print(NS.L.MSG_BLOCK_ALREADY:format(b))
    else
        NS.Print(NS.L.MSG_BLOCK_BAD_NAME)
    end
    return ok
end

--- Unblock, and say so in chat. Answers ok.
function Blocklist.Unblock(raw)
    local ok, a = Blocklist.Remove(raw)
    if ok then
        NS.Print(NS.L.MSG_UNBLOCKED:format(a))
    elseif a == "notListed" then
        NS.Print(NS.L.MSG_BLOCK_NOT_LISTED:format(tostring(raw)))
    else
        NS.Print(NS.L.MSG_BLOCK_BAD_NAME)
    end
    return ok
end

-- ── The search entry's right-click menu ─────────────────────────────────────────────────────────

-- The leader of the result a menu or tooltip is for, when it can be read: a non-empty, concat-safe
-- string. A listing hides it for some groups, and a protected one must not reach :match.
local function leaderOf(resultID)
    if not resultID then return nil end
    local info = C_LFGList.GetSearchResultInfo(resultID)
    local name = info and info.leaderName
    if type(name) ~= "string" or not NS.IsConcatSafe(name) or name == "" then return nil end
    return name
end
Blocklist.LeaderOf = leaderOf

--- Menu.ModifyMenu's callback for "MENU_LFG_FRAME_SEARCH_ENTRY": one divider and one button, Block or
--- Unblock. The owner is the search entry (it carries resultID). The button only edits this addon's
--- list and asks PGF to filter again: nothing here touches sign-up (PGF's one-click sign-up hears
--- LFGListSearchEntry_OnClick and ignores the right button).
function Blocklist.OnSearchEntryMenu(owner, root)
    if NS.IsStoodDown() or type(root) ~= "table" or type(owner) ~= "table" then return end
    local leader = leaderOf(owner.resultID)
    if not leader then return end
    local blocked = Blocklist.IsBlocked(leader)
    if root.CreateDivider then root:CreateDivider() end
    root:CreateButton(blocked and NS.L.MENU_UNBLOCK_LEADER or NS.L.MENU_BLOCK_LEADER, function()
        if blocked then Blocklist.Unblock(leader) else Blocklist.Block(leader) end
    end)
end

--- The tooltip's "Blocked by PGFE" line as drawn: in the skin's "bad" color (a library token), or
--- plain when the skin leaves it alone. The hook below adds it and the settings page previews it.
function Blocklist.TooltipLine()
    local esc = NS.SkinEscape("sem.bad")
    return esc and (esc .. NS.L.TOOLTIP_BLOCKED .. "|r") or NS.L.TOOLTIP_BLOCKED
end

--- LFGListUtil_SetSearchEntryTooltip(tooltip, resultID, ...) post-hook: "Blocked by PGFE" for a
--- blocked leader. PGF's own hook (Modules/GroupTooltip.lua:149) runs first and Shows the tooltip;
--- this one adds its line and Shows it again so the tooltip resizes.
function Blocklist.OnSearchEntryTooltip(tooltip, resultID)
    if NS.IsStoodDown() or type(tooltip) ~= "table" then return end
    if not Blocklist.IsBlocked(leaderOf(resultID)) then return end
    tooltip:AddLine(Blocklist.TooltipLine())
    if tooltip.Show then tooltip:Show() end
end

-- Installed at FILE LOAD (never AceHook). Both seams are Retail's (12.x); a client without one
-- skips it, and /pgfe diagnostics says which went in.
Blocklist.hooked = { menu = false, tooltip = false }
if type(Menu) == "table" and type(Menu.ModifyMenu) == "function" then
    Menu.ModifyMenu("MENU_LFG_FRAME_SEARCH_ENTRY", function(owner, root) Blocklist.OnSearchEntryMenu(owner, root) end)
    Blocklist.hooked.menu = true
end
if type(LFGListUtil_SetSearchEntryTooltip) == "function" then
    hooksecurefunc("LFGListUtil_SetSearchEntryTooltip",
        function(tooltip, resultID) Blocklist.OnSearchEntryTooltip(tooltip, resultID) end)
    Blocklist.hooked.tooltip = true
end
