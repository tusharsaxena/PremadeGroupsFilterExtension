-- tests/test_blocklist.lua — the leader blocklist (PGFE-3, issue #3): modules/Blocklist.lua, the
-- `pgfe_blocked` env value, the managed block's clause, the search entry's menu and tooltip, the
-- three slash verbs and the Blocked Leaders settings page.
--
-- Every person here follows the sample-character convention (preview-mode, *Sample characters*,
-- rules 1 and 2; TS-7 of docs/test-sim/2026-12-14/): a rule-1 name on one of the two fictional
-- realms. Only the normalization case keeps a real punctuated realm, whose spellings are what it
-- pins. The sort case keeps one lowercase-led name to pin the case-insensitive order.

local T = _G.PGFE_TEST
local test, assertEqual, assertTrue, assertFalse, assertNil =
    T.test, T.assertEqual, T.assertTrue, T.assertFalse, T.assertNil

local TAG = "MENU_LFG_FRAME_SEARCH_ENTRY"

local function runHook(m, leader)
    local env = {}
    m.pgf.PGF.PutPremadeRegionInfo(env, leader)
    return env
end

local function printed(m, s)
    for _, line in ipairs(m.prints) do
        if line:find(s, 1, true) then return true end
    end
    return false
end

-- A value that is not concat-safe, standing in for a protected ("secret") string.
local SECRET = setmetatable({}, { __tostring = function() return "secret" end })

test("blocklist: names normalize like the Regions module, with the player's realm by default", function()
    local NS = T.enableAddon{ realmName = "Azjol-Nerub" }
    local B = NS.Blocklist
    local k1, d1 = B.Key("Samplebob-Azjol-Nerub")
    assertEqual(k1, "samplebob-azjolnerub")
    assertEqual(d1, "Samplebob-Azjol-Nerub")
    assertEqual(B.Key("samplebob-AzjolNerub"), k1)
    assertEqual(B.Key("  Samplebob-Azjol Nerub "), k1)
    assertEqual(B.Key("SAMPLEBOB-Azjol'Nerub"), k1)
    -- red under: a bare name left without the player's realm
    local k2, d2 = B.Key("Samplebob")
    assertEqual(k2, k1)
    assertEqual(d2, "Samplebob-Azjol-Nerub")
    for _, bad in ipairs({ "", "   ", "-Samplerealm", "Samplebob Samplerealm", 42, SECRET }) do
        assertNil(B.Key(bad), "refused: " .. tostring(bad))
    end
end)

test("blocklist: add, refuse a duplicate, remove; the list is account-wide with note and date", function()
    local NS, _, m = T.enableAddon{}
    local B = NS.Blocklist
    assertTrue(B.IsEmpty())
    local ok, name = B.Add("Samplebob-Samplerealm", "  left the key ")
    assertTrue(ok); assertEqual(name, "Samplebob-Samplerealm")
    -- red under: the list stored per character or per profile
    local stored = NS.addon.db.global.blocklist["samplebob-samplerealm"]
    assertEqual(stored.name, "Samplebob-Samplerealm")
    assertEqual(stored.note, "left the key")
    assertEqual(type(stored.added), "number")
    assertEqual(B.DateText(stored.added), m.date("%Y-%m-%d", stored.added))
    local again, why = B.Add("samplebob-samplerealm")
    assertFalse(again); assertEqual(why, "already")
    assertTrue(B.IsBlocked("Samplebob-Samplerealm")); assertTrue(B.IsBlocked("SAMPLEBOB-Samplerealm"))
    assertFalse(B.IsBlocked("Samplebob-Mockrealm"))
    assertTrue(B.SetNote("samplebob-samplerealm", "toxic"))
    assertEqual(B.Entries()[1].note, "toxic")
    local gone = B.Remove("Samplebob-Samplerealm")
    assertTrue(gone)
    local again2, why2 = B.Remove("Samplebob-Samplerealm")
    assertFalse(again2); assertEqual(why2, "notListed")
    assertTrue(B.IsEmpty())
end)

test("blocklist: IsBlocked takes IsEmpty's fast path, and answers the same either way", function()
    local NS = T.enableAddon{}
    local B = NS.Blocklist
    local realIsEmpty, realKey = B.IsEmpty, B.Key
    local emptyCalls, keyCalls = 0, 0
    B.IsEmpty = function() emptyCalls = emptyCalls + 1; return realIsEmpty() end
    B.Key = function(...) keyCalls = keyCalls + 1; return realKey(...) end
    local ok, err = pcall(function()
        -- red under: IsBlocked testing the store inline, so IsEmpty's fast-path comment is untrue
        assertFalse(B.IsBlocked("Samplebob-Samplerealm"))
        assertEqual(emptyCalls, 1, "an empty list is answered through IsEmpty")
        assertEqual(keyCalls, 0, "an empty list never normalizes the name")
        B.Add("Samplebob-Samplerealm")
        keyCalls = 0
        assertTrue(B.IsBlocked("Samplebob-Samplerealm"))
        assertFalse(B.IsBlocked("Samplebob-Mockrealm"))
        assertFalse(B.IsBlocked(SECRET), "a protected name is never matched")
        assertTrue(keyCalls > 0, "a listed leader is matched through Key")
    end)
    B.IsEmpty, B.Key = realIsEmpty, realKey
    assert(ok, err)
end)

test("blocklist: entries sort by name, case-insensitive", function()
    local NS = T.enableAddon{}
    local B = NS.Blocklist
    B.Add("Samplezed-Mockrealm"); B.Add("Mockamy-Mockrealm"); B.Add("samplebob-Mockrealm")
    local names = {}
    for i, e in ipairs(B.Entries()) do names[i] = e.name end
    assertEqual(table.concat(names, ","), "Mockamy-Mockrealm,samplebob-Mockrealm,Samplezed-Mockrealm")
end)

-- PL-R-PremadeGroupsFilterExtension (CACHE, 01_AUDIT.md section 5 item 1): every page redraw used to
-- copy and sort the whole list again. The sorted list is kept until the store changes.
test("blocklist: Entries() is kept sorted until the list changes, then built again", function()
    -- red under: a fresh copy and sort on every call (a second call answering a new table).
    local NS = T.enableAddon{}
    local B = NS.Blocklist
    B.Add("Samplezed-Mockrealm", "first"); B.Add("Mockamy-Mockrealm")
    local a = B.Entries()
    assertTrue(B.Entries() == a, "no change: the same sorted list")
    local function names(list)
        local out = {}
        for i, e in ipairs(list) do out[i] = e.name .. ":" .. e.note end
        return table.concat(out, ",")
    end
    B.Add("Samplebob-Mockrealm")
    local b = B.Entries()
    assertTrue(b ~= a, "an add builds it again")
    assertEqual(names(b), "Mockamy-Mockrealm:,Samplebob-Mockrealm:,Samplezed-Mockrealm:first")
    B.SetNote(b[3].key, "second")
    assertEqual(names(B.Entries()), "Mockamy-Mockrealm:,Samplebob-Mockrealm:,Samplezed-Mockrealm:second", "a note edit")
    B.RemoveKey(b[1].key)
    assertEqual(names(B.Entries()), "Samplebob-Mockrealm:,Samplezed-Mockrealm:second", "a remove by key")
    B.Remove("Samplebob-Mockrealm")
    assertEqual(names(B.Entries()), "Samplezed-Mockrealm:second", "a remove by name")
    -- A store replaced underneath (a reset of the global scope) is seen, not the kept list.
    NS.addon.db.global.blocklist = {}
    assertEqual(#B.Entries(), 0, "a new store table")
end)

test("blocklist: pgfe_blocked is set per result, with no re-apply, and only while hiding is on", function()
    local NS, _, m = T.enableAddon{ realmName = "Samplerealm" }
    assertFalse(runHook(m, "Samplebob-Samplerealm").pgfe_blocked, "an empty list blocks nobody")
    NS.Blocklist.Add("Samplebob-Samplerealm")
    -- red under: EnvInject.Apply without the pgfe_blocked line
    assertTrue(runHook(m, "Samplebob-Samplerealm").pgfe_blocked)
    assertTrue(runHook(m, "Samplebob").pgfe_blocked, "a leader on the player's realm has no suffix")
    assertFalse(runHook(m, "Mockamy-Samplerealm").pgfe_blocked)
    assertFalse(runHook(m, nil).pgfe_blocked, "an unreadable leader")
    assertFalse(runHook(m, SECRET).pgfe_blocked, "a protected leader name")
    -- red under: EnvValue ignoring hideBlockedLeaders
    NS.addon.Settings.Helpers.Set("hideBlockedLeaders", false)
    assertFalse(runHook(m, "Samplebob-Samplerealm").pgfe_blocked)
end)

test("blocklist: the managed block carries `not pgfe_blocked`, last", function()
    local NS = T.enableAddon{}
    local c = NS.Expression.BuildClauses{ maxAge = 15, blocked = true }
    assertEqual(table.concat(c, " and "), "age <= 15 and not pgfe_blocked")
    -- red under: ToClauseOpts without blocked = true
    assertTrue(NS.Filters.ToClauseOpts("US").blocked)
    assertEqual(#NS.Expression.BuildClauses{}, 0, "no clause unless asked")
end)

test("blocklist: a change asks PGF to filter the shown results again, never in combat", function()
    local NS, _, m = T.enableAddon{}
    local calls = m.pgf.calls
    NS.Blocklist.Add("Samplebob-Samplerealm")
    assertEqual(calls.refilter, 1)
    NS.Blocklist.Remove("Samplebob-Samplerealm")
    assertEqual(calls.refilter, 2)
    m.inCombat = true
    NS.Blocklist.Add("Samplebob-Samplerealm")
    assertEqual(calls.refilter, 2, "skipped in combat")
end)

test("blocklist: the search entry menu offers Block, then Unblock, for the listing's leader", function()
    local NS, _, m = T.enableAddon{}
    m.searchResults[7] = { leaderName = "Samplebob-Samplerealm" }
    local root = m.openMenu(TAG, { resultID = 7 })
    -- red under: no Menu.ModifyMenu on the search entry tag
    assertEqual(#root.items, 2)
    assertEqual(root.items[1].kind, "divider")
    assertEqual(root.items[2].text, "Block leader (PGFE)")
    m.prints = {}
    root.items[2].fn()
    assertTrue(NS.Blocklist.IsBlocked("Samplebob-Samplerealm"))
    assertTrue(printed(m, "Blocked Samplebob-Samplerealm"))
    root = m.openMenu(TAG, { resultID = 7 })
    assertEqual(root.items[2].text, "Unblock leader (PGFE)")
    root.items[2].fn()
    assertFalse(NS.Blocklist.IsBlocked("Samplebob-Samplerealm"))
    assertTrue(printed(m, "Unblocked Samplebob-Samplerealm"))
end)

test("blocklist: no menu entry without a readable leader, or while stood down", function()
    local NS, _, m = T.enableAddon{}
    m.searchResults[1] = { leaderName = nil }
    m.searchResults[2] = { leaderName = SECRET }
    m.searchResults[3] = { leaderName = "Samplebob-Samplerealm" }
    assertEqual(#m.openMenu(TAG, { resultID = 1 }).items, 0)
    assertEqual(#m.openMenu(TAG, { resultID = 2 }).items, 0)
    assertEqual(#m.openMenu(TAG, {}).items, 0)
    NS.addon:OnSlashCommand("disable")
    assertEqual(#m.openMenu(TAG, { resultID = 3 }).items, 0)
end)

-- TS-3 of docs/test-sim/2026-12-14/: the cases above feed a SECRET table, which only the type guard
-- meets. A client secret string answers type() == "string", so NS.IsConcatSafe is what must stop it
-- before :match, :lower or `..`; this is the faithful shape tests/test_regiontags.lua uses.
test("blocklist: a protected leader string (concat-unsafe) is never matched, menued or tooltipped", function()
    -- red under: a Blocklist.Key or leaderOf that drops the NS.IsConcatSafe check.
    local NS, _, m = T.enableAddon{}
    local B = NS.Blocklist
    local P = "Mockveiled-Samplerealm"
    assertTrue(B.Add(P), "the same name is on the list, so only the guard can refuse it")
    local realSafe = NS.IsConcatSafe
    NS.IsConcatSafe = function(v)
        if v == P then return false end
        return realSafe(v)
    end
    local ok, err = pcall(function()
        assertNil(B.Key(P), "never keyed")
        assertFalse(B.IsBlocked(P), "never matched")
        assertFalse(runHook(m, P).pgfe_blocked, "the env hook answers false")
        m.searchResults[9] = { leaderName = P }
        assertEqual(#m.openMenu(TAG, { resultID = 9 }).items, 0, "no menu entry")
        local tip = { lines = {} }
        function tip:AddLine(text) self.lines[#self.lines + 1] = text end
        function tip.Show() end
        m.LFGListUtil_SetSearchEntryTooltip(tip, 9)
        assertEqual(#tip.lines, 0, "no tooltip line")
        m.prints = {}
        NS.addon:OnSlashCommand("block " .. P)
        assertTrue(printed(m, "Type a character name as Name or Name-Realm."), "/pgfe block refuses it")
        assertEqual(B.Count(), 1, "nothing added")
    end)
    NS.IsConcatSafe = realSafe
    if not ok then error(err, 0) end
end)

-- TS-1 of docs/test-sim/2026-12-30/: the same surfaces with the kit's secret, its type() answering
-- "string" as the client's does, and the library's own probe left in place.
test("blocklist: a secret leader name is never keyed, matched, menued or tooltipped, and nothing raises", function()
    -- red under: a Blocklist.Key or leaderOf that drops the NS.IsConcatSafe check.
    local NS, _, m = T.enableAddon{}
    local B = NS.Blocklist
    assertTrue(B.Add("Mockveiled-Samplerealm"), "the same name is on the list")
    local restore = T.installSecretType(m)
    local ok, err = pcall(function()
        local hidden = T.secret("Mockveiled-Samplerealm")
        assertNil(B.Key(hidden)); assertFalse(B.IsBlocked(hidden))
        m.searchResults[9] = { leaderName = hidden }
        assertNil(B.LeaderOf(9))
        assertEqual(#m.openMenu(TAG, { resultID = 9 }).items, 0, "no menu entry")
        local tip = { lines = {} }
        function tip:AddLine(text) self.lines[#self.lines + 1] = text end
        function tip.Show() end
        m.LFGListUtil_SetSearchEntryTooltip(tip, 9)
        assertEqual(#tip.lines, 0, "no tooltip line")
        assertEqual(B.Count(), 1, "the list is as it was")
    end)
    restore()
    if not ok then error(err, 0) end
end)

local function tooltip()
    local tip = { lines = {}, shown = 0 }
    function tip:AddLine(text) self.lines[#self.lines + 1] = text end
    function tip:Show() self.shown = self.shown + 1 end
    return tip
end

test("blocklist: a blocked leader's tooltip says Blocked by PGFE, whether hiding is on or off", function()
    local NS, _, m = T.enableAddon{}
    m.searchResults[4] = { leaderName = "Samplebob-Samplerealm" }
    local tip = tooltip()
    m.LFGListUtil_SetSearchEntryTooltip(tip, 4)
    assertEqual(#tip.lines, 0, "not blocked yet")
    NS.Blocklist.Add("Samplebob-Samplerealm")
    NS.addon.Settings.Helpers.Set("hideBlockedLeaders", false)
    tip = tooltip()
    -- red under: no LFGListUtil_SetSearchEntryTooltip post-hook
    m.LFGListUtil_SetSearchEntryTooltip(tip, 4)
    assertEqual(#tip.lines, 1)
    assertTrue(tip.lines[1]:find("Blocked by PGFE", 1, true) ~= nil, tip.lines[1])
    assertEqual(tip.shown, 1, "re-shown so it resizes")
end)

-- TS-4 of docs/test-sim/2026-12-14/: a listing's leaderName arrives exactly as the client spells it,
-- accents included, and Blocklist.Key lowercases byte-wise, so a block from the menu and the later
-- match agree on the same bytes. The long name is the client's 12-letter maximum.
test("blocklist: a non-ASCII leader blocked from the menu is matched on every listing they lead and listed under their own spelling", function()
    -- red under: a Key that strips or folds non-ASCII bytes, or a display name rebuilt from the key.
    local NS, _, m = T.enableAddon{}
    local B = NS.Blocklist
    local leaders = {
        "\195\137samplelead-Samplerealm",     -- an accented capital first (U+00C9)
        "\195\137samplewarde-Samplerealm",    -- 12 letters, the accented one included
    }
    for i, leader in ipairs(leaders) do
        local id = 20 + i
        m.searchResults[id] = { leaderName = leader }
        local root = m.openMenu(TAG, { resultID = id })
        assertEqual(root.items[2].text, "Block leader (PGFE)", leader)
        root.items[2].fn()
        assertTrue(B.IsBlocked(leader), "matched on the exact leaderName: " .. leader)
        assertTrue(runHook(m, leader).pgfe_blocked, "the env hook hides it: " .. leader)
        local tip = { lines = {} }
        function tip:AddLine(text) self.lines[#self.lines + 1] = text end
        function tip.Show() end
        m.LFGListUtil_SetSearchEntryTooltip(tip, id)
        assertEqual(tip.lines[1], B.TooltipLine(), "the tooltip line shows: " .. leader)
        assertEqual(m.openMenu(TAG, { resultID = id }).items[2].text, "Unblock leader (PGFE)")
    end
    local names = {}
    for i, e in ipairs(B.Entries()) do names[i] = e.name end
    assertEqual(table.concat(names, ","), table.concat(leaders, ","), "listed under their own spelling")
    assertFalse(B.IsBlocked("Samplelead-Samplerealm"), "the accent is part of the name")
end)

test("blocklist: /pgfe block takes a name and a note; /pgfe unblock takes it off", function()
    local NS, _, m = T.enableAddon{}
    m.prints = {}
    NS.addon:OnSlashCommand("block Samplebob-Samplerealm left the key at 2 minutes")
    assertEqual(NS.Blocklist.Entries()[1].note, "left the key at 2 minutes")
    assertTrue(printed(m, "Blocked Samplebob-Samplerealm"))
    m.prints = {}
    NS.addon:OnSlashCommand("block samplebob-samplerealm")
    assertTrue(printed(m, "Samplebob-Samplerealm is already blocked."))
    m.prints = {}
    NS.addon:OnSlashCommand("block")
    assertEqual(#m.prints, 1, "one usage line")
    assertTrue(printed(m, "/pgfe block Name-Realm [note]"))
    NS.addon:OnSlashCommand("unblock Samplebob-Samplerealm")
    assertTrue(NS.Blocklist.IsEmpty())
    m.prints = {}
    NS.addon:OnSlashCommand("unblock Samplebob-Samplerealm")
    assertTrue(printed(m, "is not on your blocklist"))
end)

test("blocklist: /pgfe blocklist answers in chat when empty, else reports to the console", function()
    local NS, _, m = T.enableAddon{}
    m.prints = {}
    NS.addon:OnSlashCommand("blocklist")
    assertEqual(#m.prints, 1)
    assertTrue(printed(m, "No leaders are blocked."))
    NS.Blocklist.Add("Samplebob-Samplerealm", "toxic")
    NS.Blocklist.Add("Mockamy-Mockrealm")
    m.prints = {}
    NS.addon:OnSlashCommand("blocklist")
    -- red under: the list printed line by line to chat (debug-logging-§15)
    assertEqual(#m.prints, 1, "one pointer line")
    assertTrue(printed(m, "lines written to the debug console"), m.prints[1])
end)

-- PL-R-PremadeGroupsFilterExtension (STEP, performance-§13 report verbs; LibKa0s X-9): a long
-- /pgfe blocklist report fills the console a step at a time instead of in the verb's frame.
test("blocklist: a long /pgfe blocklist report fills the console in steps, every line in the end", function()
    -- red under: no `stepReports` on the console, so all 151 lines land in the slash's frame.
    local NS, _, m = T.enableAddon{}
    for i = 1, 150 do NS.Blocklist.Add(("Samplelead%03d-Samplerealm"):format(i)) end
    local D = NS.DebugLog
    D:Clear()
    m.prints = {}
    NS.addon:OnSlashCommand("blocklist")
    local inFrame = D:BufferSize()
    assertTrue(inFrame < 151, "the verb's frame writes the header, not the list: " .. inFrame)
    assertTrue(printed(m, "still to write"), "the pointer line says what is still to come")
    for _ = 1, 20 do if m.__fireTimers() == 0 then break end end
    assertTrue(D:FindLine("Samplelead150-Samplerealm") ~= nil, "the last leader is written")
    assertTrue(D:BufferSize() >= 151, "every line in the end: " .. D:BufferSize())
end)

test("blocklist: the stand-down stops a report still filling", function()
    -- red under: no CancelReport in the stand-down, so a disabled addon keeps writing.
    local NS, _, m = T.enableAddon{}
    for i = 1, 150 do NS.Blocklist.Add(("Samplelead%03d-Samplerealm"):format(i)) end
    local D = NS.DebugLog
    D:Clear()
    NS.addon:OnSlashCommand("blocklist")
    NS.addon:OnSlashCommand("disable")
    assertTrue(D:FindLine("not written: stopped") ~= nil, "the cancel is said once")
    for _ = 1, 20 do if m.__fireTimers() == 0 then break end end
    assertTrue(D:FindLine("Samplelead150-Samplerealm") == nil, "nothing written after the stand-down")
end)

-- The settings page, rendered as the client does, on the tab `key`.
local function openPage(NS, m, key)
    local H = NS.addon.Settings.Helpers
    local p = m.__subcategories["Blocked Leaders"]
    assertTrue(p ~= nil, "the Blocked Leaders page is registered")
    p:Show(); p:__fire("OnShow")
    if key then H.SelectTab("blocklist", key) end
    return H.__panelFor("blocklist")
end

local function flatten(ctx)
    local out = {}
    local function walk(w)
        out[#out + 1] = w
        for _, c in ipairs(w.children or {}) do walk(c) end
    end
    for _, w in ipairs(ctx.scroll.children) do walk(w) end
    return out
end

test("blocklist page: a General tab with the switch, then the Blocked leaders list tab", function()
    local NS, _, m = T.enableAddon{}
    local ctx = openPage(NS, m)
    local labels = {}
    for i, b in ipairs(ctx.__tabLayout.buttons) do labels[i] = b.__ka0sTabTipLabel end
    assertEqual(table.concat(labels, " | "), "General | Blocked leaders")
    local box
    for _, w in ipairs(flatten(ctx)) do if w.type == "CheckBox" then box = w end end
    assertEqual(box and box.labelText, "Hide blocked leaders")
    -- The page's rows are its own: General's strip is unchanged.
    local row = NS.addon.Settings.Helpers.FindSchema("hideBlockedLeaders")
    assertEqual(row.page, "blocklist")
end)

-- TS-1 of docs/test-sim/2026-12-14/: the player first met the "Blocked by PGFE" line live, on a
-- blocked leader's listing. The General tab now previews it, through the hook's own string.
test("blocklist page: the General tab previews the tooltip line in the skin's bad color, the hook's own string", function()
    -- red under: no preview row on the General tab, or a preview built from its own string rather
    -- than Blocklist.TooltipLine(), which the tooltip hook adds and which could then drift from it.
    local NS, _, m = T.enableAddon{}
    local B, H = NS.Blocklist, NS.addon.Settings.Helpers
    assertTrue(type(B.TooltipLine) == "function", "the hook's line is published")
    local line = B.TooltipLine()
    assertEqual(line, NS.SkinEscape("sem.bad") .. "Blocked by PGFE|r", "Ka0s Default's bad color")
    local ctx = openPage(NS, m)
    local function find()
        local boxAt, previewAt, noteAt, preview
        for i, w in ipairs(flatten(ctx)) do
            if w.type == "CheckBox" and w.labelText == "Hide blocked leaders" then boxAt = i end
            if w.type == "Label" and type(w.text) == "string" then
                if w.text:find(NS.L.BLOCKED_TOOLTIP_PREVIEW, 1, true) then previewAt, preview = i, w end
                if w.text:find("The blocklist is shared", 1, true) then noteAt = i end
            end
        end
        assertTrue(preview ~= nil, "the General tab draws the preview row")
        assertTrue(boxAt and noteAt and boxAt < previewAt and previewAt < noteAt, "under the switch, before the note")
        return preview
    end
    assertEqual(find().text, NS.L.BLOCKED_TOOLTIP_PREVIEW .. "\n" .. line, "the lead-in, then the line")
    -- The hook adds exactly the previewed string.
    m.searchResults[4] = { leaderName = "Samplebob-Samplerealm" }
    B.Add("Samplebob-Samplerealm")
    local tip = tooltip()
    m.LFGListUtil_SetSearchEntryTooltip(tip, 4)
    assertEqual(tip.lines[1], line, "the hook's line is TooltipLine()")
    -- A skin pick (a schema write) redraws the page in the new skin's color. Every Ka0s skin keeps
    -- Ka0s Default's sem.bad, so the new skin's escape is stubbed to one the case can tell apart.
    local realEscape = NS.SkinEscape
    NS.SkinEscape = function(name)
        if name == "sem.bad" then return "|cff123456" end
        return realEscape(name)
    end
    H.Set("skin.skin", "obsidian")
    local after = B.TooltipLine()
    assertEqual(after, "|cff123456Blocked by PGFE|r")
    assertEqual(find().text, NS.L.BLOCKED_TOOLTIP_PREVIEW .. "\n" .. after, "drawn again after the switch")
    -- An in-place refresh (the refresher) re-reads it too; a skin that leaves the token alone draws
    -- the line plain, in the preview as on the tooltip.
    NS.SkinEscape = function(name)
        if name == "sem.bad" then return nil end
        return realEscape(name)
    end
    local row = find()
    H.RefreshScalars()
    assertEqual(B.TooltipLine(), "Blocked by PGFE")
    assertEqual(row.text, NS.L.BLOCKED_TOOLTIP_PREVIEW .. "\nBlocked by PGFE", "the refresher re-read it")
    NS.SkinEscape = realEscape
end)

-- The entries draw through a virtual list (PL-R-PremadeGroupsFilterExtension, VIRT): the shown
-- rows, top to bottom, each with its data row's index, name label, note box and Remove button.
-- The mock answers no geometry unless a test arms it (tests/_kit/mock_base.lua, `__setGeom`), so
-- the list's frame is armed with the window the page gives it (ten 32 px lines, 4 px apart) and
-- told to read it again, as its OnSizeChanged does in the client.
local function listRows(NS)
    local vl = NS.addon.Settings.BlocklistList()
    local out = {}
    if not vl then return out, nil end
    if not vl.frame.__geomLive then
        vl.frame:__setGeom(600, 10 * 32 + 9 * 4)
        vl:Resize()
    end
    for _, row in ipairs(vl.rows) do
        if row.index then
            out[#out + 1] = { index = row.index, name = row.nameW, note = row.noteW, remove = row.removeW }
        end
    end
    return out, vl
end

test("blocklist page: the list tab adds, lists and removes leaders", function()
    local NS, _, m = T.enableAddon{}
    NS.Blocklist.Add("Samplebob-Samplerealm", "toxic")
    local all = flatten(openPage(NS, m, "list"))
    local nameBox, blockBtn
    for _, w in ipairs(all) do
        if w.type == "EditBox" and w.labelText == "Name-Realm" then nameBox = w end
        if w.type == "Button" and w.text == "Block" then blockBtn = w end
    end
    assertTrue(nameBox ~= nil and blockBtn ~= nil, "the add line is drawn")
    local rows = listRows(NS)
    assertEqual(#rows, 1, "one entry line")
    local r = rows[1]
    assertEqual(r.remove.type, "Button"); assertEqual(r.remove.text, "Remove", "the entry has Remove")
    assertEqual(r.note.type, "EditBox"); assertEqual(r.note.text, "toxic", "the entry's note is drawn")
    assertTrue(r.name.text:find("^Samplebob%-Samplerealm\n") ~= nil, "the name, then the date")
    r.note:__fire("OnEnterPressed", "left the key")
    assertEqual(NS.Blocklist.Entries()[1].note, "left the key")
    nameBox:SetText("Mockamy-Mockrealm")
    blockBtn:__fire("OnClick")
    assertTrue(NS.Blocklist.IsBlocked("Mockamy-Mockrealm"))
    -- The page redrew: the rows now hold Mockamy, then Samplebob (sorted); remove Samplebob.
    rows = listRows(NS)
    assertEqual(#rows, 2)
    assertTrue(rows[2].name.text:find("^Samplebob") ~= nil, "sorted after the add")
    rows[2].remove:__fire("OnClick")
    assertFalse(NS.Blocklist.IsBlocked("Samplebob-Samplerealm"))
    assertTrue(NS.Blocklist.IsBlocked("Mockamy-Mockrealm"), "the other row's leader stays")
end)

-- PL-R-PremadeGroupsFilterExtension (VIRT): the list is built once and lent to each draw's group.
test("blocklist page: the list costs its window, not its length, and leaves a released group empty", function()
    -- red under: a Flow line of four widgets per leader on every draw (809 widgets at 200), a
    -- holder left on a released (pooled) group, or rows that keep a skin's widgets after a switch.
    local NS, _, m = T.enableAddon{}
    for i = 1, 40 do NS.Blocklist.Add(("Samplelead%02d-Samplerealm"):format(i)) end
    local AceGUI = m.LibStub("AceGUI-3.0")
    openPage(NS, m, "list")
    local _, vl = listRows(NS)
    local before = #AceGUI.__created
    NS.Blocklist.Add("Samplelead99-Samplerealm")          -- an add redraws the page
    local made = #AceGUI.__created - before
    assertTrue(made <= 10, "an add at 41 leaders acquires the page's few widgets, not one line a leader: " .. made)
    assertEqual(vl:Stats().count, 41)
    assertTrue(#vl.rows <= 10, "the pool stays one window")
    -- The group the list sits in (the one SimpleGroup of a fixed height): released, it gives the
    -- list back, hidden and off the group. The mock keeps no parent, so SetParent is recorded.
    local group
    for _, w in ipairs(flatten(NS.addon.Settings.BlocklistPage())) do
        if w.type == "SimpleGroup" and w.autoAdjustHeight == false then group = w end
    end
    assertTrue(group ~= nil, "the list is in the tab's group")
    assertEqual(group.height, 10 * 32 + 9 * 4, "ten lines tall")
    local holder, parents = vl.parent, {}
    rawset(holder, "SetParent", function(_, p) parents[#parents + 1] = p end)
    group:Release()
    rawset(holder, "SetParent", nil)
    assertTrue(parents[#parents] == m.UIParent, "the holder left the released group")
    assertFalse(holder:IsShown(), "and is hidden")
    -- A skin switch: the rows' AceGUI widgets are released and acquired again on the next draw.
    local oldName = vl.rows[1].nameW
    NS.addon.Settings.Helpers.Set("skin.skin", "obsidian")
    NS.addon.Settings.RefreshBlocklistPage()
    assertTrue(oldName.__released == true, "the old skin's widget went back to AceGUI")
    assertTrue(vl.rows[1].nameW ~= oldName and not vl.rows[1].nameW.__released, "a new one in its place")
    assertTrue(vl.parent:IsShown(), "the redraw lent the list to the new group")
end)

-- PL-R-PremadeGroupsFilterExtension (review fix): a note kept with Enter survives the row being
-- bound again (a scroll away and back, or a resize), as BLOCK-10 of docs/smoke-tests.md checks.
test("blocklist page: a kept note stays on its row after a scroll away and back", function()
    -- red under: bindRow reading the sorted copy of the last draw, which still holds the old note.
    local NS, _, m = T.enableAddon{}
    for i = 1, 25 do NS.Blocklist.Add("Samplelead" .. string.char(96 + i) .. "-Samplerealm", "old") end
    openPage(NS, m, "list")
    local rows, vl = listRows(NS)
    assertEqual(rows[1].index, 1)
    rows[1].note:__fire("OnEnterPressed", "griefer")
    assertEqual(NS.Blocklist.Entries()[1].note, "griefer", "the store holds the new note")
    vl:SetOffset(10)
    vl:SetOffset(0)
    rows = listRows(NS)
    assertEqual(rows[1].index, 1)
    assertEqual(rows[1].note.text, "griefer", "the row is bound again with the kept note")
    vl:Resize()
    assertEqual((listRows(NS))[1].note.text, "griefer", "and after a resize")
end)

-- TS-2 of docs/test-sim/2026-12-14/: the list tab's empty state and a list long enough to scroll,
-- neither drawn by any case before (B10, B12). Additive: it pins what the tab already draws.
test("blocklist page: the list tab says when it is empty, and lists a long list sorted under its count", function()
    -- red under: the empty branch drawing no line, or an entry cap on a long list.
    local NS, _, m = T.enableAddon{}
    local function texts(ctx)
        local out = {}
        for _, w in ipairs(flatten(ctx)) do
            local t = w.text or w.labelText
            if type(t) == "string" then out[#out + 1] = { w = w, text = t } end
        end
        return out
    end
    local function has(list, prefix)
        for _, e in ipairs(list) do if e.text:sub(1, #prefix) == prefix then return true end end
        return false
    end
    local empty = texts(openPage(NS, m, "list"))
    assertTrue(has(empty, "0 blocked leader(s):"), "the count heading reads 0")
    assertTrue(has(empty, "No leaders are blocked yet."), "the empty-state line")
    -- 25 leaders, added in reverse name order from a fixed loop (no math.random).
    for i = 25, 1, -1 do NS.Blocklist.Add("Samplelead" .. string.char(96 + i) .. "-Samplerealm") end
    local ctx = openPage(NS, m, "list")
    local full = texts(ctx)
    assertTrue(has(full, "25 blocked leader(s):"), "the count heading reads 25")
    assertTrue(not has(full, "No leaders are blocked yet."), "no empty line over a list")
    -- The list scrolls in a window of ten lines: walk it a window at a time and read every name,
    -- each line with its own Remove.
    local _, vl = listRows(NS)
    assertTrue(vl ~= nil, "the entries draw through the virtual list")
    assertEqual(vl:Stats().count, 25, "every leader is a data row")
    assertTrue(#vl.rows <= 10, "a pool of at most ten lines, not one a leader")
    local names = {}
    local offset = 0
    repeat
        vl:SetOffset(offset)
        for _, r in ipairs((listRows(NS))) do
            assertEqual(r.remove.text, "Remove", "a Remove on line " .. r.index)
            names[r.index] = r.name.text:match("^(Samplelead%a%-Samplerealm)\n")
        end
        offset = offset + 10
    until offset > vl:Stats().maxOffset + 10
    for i = 1, 25 do
        assertEqual(names[i], "Samplelead" .. string.char(96 + i) .. "-Samplerealm", "sorted at " .. i)
    end
end)

test("blocklist page: Defaults restores the switch and keeps the list", function()
    local NS, _, m = T.enableAddon{}
    local H = NS.addon.Settings.Helpers
    NS.Blocklist.Add("Samplebob-Samplerealm")
    H.Set("hideBlockedLeaders", false)
    local ctx = openPage(NS, m)
    ctx.panel.defaultsOnClick()
    assertTrue(H.Get("hideBlockedLeaders"))
    assertTrue(NS.Blocklist.IsBlocked("Samplebob-Samplerealm"))
    -- Reset all settings is a profile reset: the account-wide list survives it too.
    H.RestoreAllDefaults()
    assertTrue(NS.Blocklist.IsBlocked("Samplebob-Samplerealm"))
end)

test("blocklist: diagnostics reports the list and both hooks", function()
    local NS = T.enableAddon{}
    NS.Blocklist.Add("Samplebob-Samplerealm")
    local lines = {}
    local out = {}
    function out.add(_, _, fmt, ...)
        local args = { ... }
        for i = 1, select("#", ...) do args[i] = tostring(args[i]) end
        lines[#lines + 1] = (fmt:gsub("%%s", function() return table.remove(args, 1) end))
    end
    function out.joined() end
    function out.list() end
    for _, sec in ipairs(NS.Diagnostics.Sections()) do
        if sec[1] == "dependencies" then sec[2](out) end
    end
    local text = table.concat(lines, "\n")
    assertTrue(text:find("blocklist: entries=1 hide=true menu=true tooltip=true", 1, true) ~= nil, text)
end)

-- ── debug lines (PGE-57) ────────────────────────────────────────────────────────────────────────

test("blocklist: a changed note and each refused add or remove write one debug line", function()
    -- red under: a note edit or a refusal that leaves nothing, or a line that quotes the note.
    local NS = T.enableAddon{}
    local B = NS.Blocklist
    B.Add("Samplebob-Samplerealm", "first")
    local KEY = "samplebob-samplerealm"
    NS.State.debug = true
    local function expect(want, act)
        NS.DebugLog:Clear()
        act()
        local buffer = NS.DebugLog.buffer
        assertEqual(#buffer, want and 1 or 0, want or "no line")
        if want then assertTrue(buffer[1]:find("[Blocklist] " .. want, 1, true) ~= nil, buffer[1]) end
        return buffer[1]
    end
    local line = expect("note changed for Samplebob-Samplerealm", function() B.SetNote(KEY, "my secret reason") end)
    assertNil(line:find("reason", 1, true), "the note's text stays out of the log")
    expect(nil, function() B.SetNote(KEY, "my secret reason") end)
    expect("add refused: badName", function() B.Add("") end)
    expect("add 'Samplebob-Samplerealm' refused: already", function() B.Add("samplebob-Samplerealm") end)
    expect("remove refused: badName", function() B.Remove("") end)
    expect("remove 'Mockamy-Samplerealm' refused: notListed", function() B.Remove("Mockamy-Samplerealm") end)
    NS.State.debug = false
    expect(nil, function() B.SetNote(KEY, "x"); B.Add(""); B.Remove("") end)
end)

-- DC-7 of docs/debug-coverage/2026-12-30/ (debug-logging-§8).
test("debug: a block says when the shown groups were not filtered again, and why", function()
    -- red under: a refused refilter that leaves no reason, so a group still on the list is unexplained.
    local NS, _, m = T.enableAddon{}
    local B = NS.Blocklist
    NS.State.debug = true
    local function line(act)
        NS.DebugLog:Clear()
        act()
        assertEqual(#NS.DebugLog.buffer, 1, "one line")
        return NS.DebugLog.buffer[1]:match("%[Blocklist%] .*$")
    end
    assertEqual(line(function() B.Add("Samplebob-Samplerealm") end),
        "[Blocklist] blocked Samplebob-Samplerealm (1 listed)")
    m.inCombat = true
    assertEqual(line(function() B.Remove("Samplebob-Samplerealm") end),
        "[Blocklist] unblocked Samplebob-Samplerealm (0 listed); shown groups not filtered again: in combat")
    m.inCombat = false
    m.pgf.PGF.FilterSearchResults = nil
    assertEqual(line(function() B.Add("Samplebob-Samplerealm") end),
        "[Blocklist] blocked Samplebob-Samplerealm (1 listed); shown groups not filtered again: "
            .. "Premade Groups Filter's filter is missing")
end)
