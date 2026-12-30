-- tests/test_save_boxes.lua — a blocked leader's note is a save box (options-ui-§36, standalone-windows
-- "Typed text is saved on Enter or Save, and the box shows whether it is"; Ka0sAddonsCommonTasks
-- docs/2026-12-31-SAVE_BOXES): stored on Enter or the Save button inside the box and by nothing else,
-- with its unsaved text kept for the leader it was typed for.
--
-- Every case drives the real Blocked Leaders page through tests/save_box_bench.lua, whose edit boxes
-- behave as the client's. The people are rule-1 names on a fictional realm (preview-mode, *Sample
-- characters*).

local T = _G.PGFE_TEST
local test, assertEqual, assertTrue, assertFalse, assertNil =
    T.test, T.assertEqual, T.assertTrue, T.assertFalse, T.assertNil
local newBench = dofile("tests/save_box_bench.lua")

local ONE, TWO = "Samplebob-Samplerealm", "Samplecat-Samplerealm"
local WINDOW = 10 * 32 + 9 * 4     -- the list's ten lines, as the page sizes them

-- One enabled addon with ONE and TWO blocked (notes "old" and "other") and the Blocked leaders tab on
-- screen. `body(p, B)`: p has the addon, the page and the readers below; B is the bench.
local function onPage(body, opts)
    local NS, _, m = T.enableAddon(opts)
    local B, H = newBench(m), NS.addon.Settings.Helpers
    B.run(function()
        NS.Blocklist.Add(ONE, "old")
        NS.Blocklist.Add(TWO, "other")
        local panel = m.__subcategories["Blocked Leaders"]
        panel:Show(); panel:__fire("OnShow")
        H.SelectTab("blocklist", "list")
        local p = { NS = NS, m = m, H = H, panel = panel }
        function p.list() return NS.addon.Settings.BlocklistList() end
        function p.redraw() NS.addon.Settings.RefreshBlocklistPage() end
        function p.stored(who) return NS.Blocklist.Store()[NS.Blocklist.Key(who)].note end
        --- The note box on `who`'s line now, or nil when that line is not in view.
        function p.box(who)
            local vl = p.list()
            if not vl.frame.__geomLive then vl.frame:__setGeom(600, WINDOW); vl:Resize() end
            for _, row in ipairs(vl.rows) do
                if row.index and row.nameW.text:sub(1, #who + 1) == who .. "\n" then return row.noteW end
            end
        end
        function p.state(who) return H.SaveBoxState(p.box(who)) end
        body(p, B)
    end)
end

test("leader note: typing, leaving, a redraw and the page closing store nothing and keep the text", function()
    -- red under: a box that stores on leaving, or a bind that reads the store over unsaved text.
    onPage(function(p, B)
        local w = p.box(ONE)
        assertEqual(w:GetText(), "old"); assertEqual(p.state(ONE), "saved"); assertFalse(B.edge(w))
        B.type(w, "left the key")
        assertEqual(p.state(ONE), "unsaved"); assertTrue(B.edge(w)); assertEqual(B.word(w), "Save")
        B.leave(w)
        assertEqual(p.state(ONE), "unsaved"); assertEqual(p.stored(ONE), "old")
        p.redraw()
        assertEqual(p.box(ONE):GetText(), "left the key"); assertEqual(p.state(ONE), "unsaved")
        p.panel:Hide(); p.panel:Show(); p.panel:__fire("OnShow")
        assertEqual(p.box(ONE):GetText(), "left the key"); assertEqual(p.state(ONE), "unsaved")
        p.H.SelectTab("blocklist", "General"); p.H.SelectTab("blocklist", "list")
        assertEqual(p.box(ONE):GetText(), "left the key"); assertEqual(p.stored(ONE), "old")
    end)
end)

test("leader note: Enter stores the text, and so does the Save button", function()
    onPage(function(p, B)
        local w = p.box(ONE)
        B.type(w, "  left the key ")
        B.press(w, "Enter")
        assertEqual(p.stored(ONE), "left the key"); assertEqual(w:GetText(), "left the key")
        assertEqual(p.state(ONE), "justSaved"); assertEqual(B.word(w), "Saved"); assertTrue(B.edge(w))
        B.wait()
        assertEqual(p.state(ONE), "saved"); assertEqual(B.word(w), "Saved"); assertFalse(B.edge(w))
        B.type(w, "griefer")
        B.click(w)
        assertEqual(p.stored(ONE), "griefer"); assertEqual(p.state(ONE), "justSaved")
        assertEqual(p.stored(TWO), "other", "the other leader's note is untouched")
    end)
end)

test("leader note: Escape puts the stored note back and lets go of the keys", function()
    onPage(function(p, B)
        local w = p.box(ONE)
        B.type(w, "left the key")
        B.press(w, "Escape")
        assertEqual(w:GetText(), "old"); assertEqual(p.state(ONE), "saved")
        assertFalse(w.editbox:HasFocus()); assertEqual(p.stored(ONE), "old")
    end)
end)

test("leader note: emptied and saved, the note is gone", function()
    onPage(function(p, B)
        local w = p.box(ONE)
        B.type(w, "")
        assertEqual(p.state(ONE), "unsaved")
        B.press(w, "Enter")
        assertEqual(p.stored(ONE), "")
        B.wait()
        assertEqual(p.state(ONE), "empty")
    end)
end)

test("leader note: unsaved text stays with its leader through a scroll and through lines moving", function()
    -- red under: no draftKey, or one that does not name the leader. The rows are pooled, so one box
    -- shows many leaders.
    onPage(function(p, B)
        for i = 1, 20 do p.NS.Blocklist.Add(("Samplelead%02d-Samplerealm"):format(i), "n") end
        local w = p.box(ONE)
        B.type(w, "left the key")
        p.list():SetOffset(10)
        assertNil(p.box(ONE), "scrolled out of view")
        assertFalse(w:GetText() == "left the key", "the pooled box shows another leader's note")
        assertFalse(w.editbox:HasFocus(), "and let go of the keys")
        p.list():SetOffset(0)
        assertEqual(p.box(ONE):GetText(), "left the key"); assertEqual(p.state(ONE), "unsaved")
        p.NS.Blocklist.Add("Mockamy-Samplerealm")     -- sorts first: every line moves down one
        assertEqual(p.box(ONE):GetText(), "left the key"); assertEqual(p.state(ONE), "unsaved")
        assertEqual(p.box("Mockamy-Samplerealm"):GetText(), "")
        assertEqual(p.box(TWO):GetText(), "other"); assertEqual(p.state(TWO), "saved")
        B.press(p.box(ONE), "Enter")
        assertEqual(p.stored(ONE), "left the key"); assertEqual(p.stored(TWO), "other")
    end)
end)

test("leader note: a skin change, which makes the boxes anew, keeps the unsaved text", function()
    onPage(function(p, B)
        local w = p.box(ONE)
        B.type(w, "left the key")
        p.H.Set("skin.skin", "obsidian")
        p.redraw()
        assertTrue(p.box(ONE) ~= w, "the box was kept, so the case proves nothing")
        assertEqual(p.box(ONE):GetText(), "left the key"); assertEqual(p.state(ONE), "unsaved")
    end)
end)

test("leader note: a note written elsewhere shows at the next redraw, or waits under unsaved text", function()
    onPage(function(p, B)
        local key = p.NS.Blocklist.Key(ONE)
        p.NS.Blocklist.SetNote(key, "elsewhere"); p.redraw()
        assertEqual(p.box(ONE):GetText(), "elsewhere"); assertEqual(p.state(ONE), "saved")
        B.type(p.box(ONE), "typed")
        p.NS.Blocklist.SetNote(key, "again"); p.redraw()
        assertEqual(p.box(ONE):GetText(), "typed"); assertEqual(p.state(ONE), "unsaved")
        B.press(p.box(ONE), "Escape")
        assertEqual(p.box(ONE):GetText(), "again")
    end)
end)

test("leader note: a profile change drops the unsaved text", function()
    -- red under: no DropSaveDrafts in reloadProfile (core/PGFE.lua).
    onPage(function(p, B)
        B.type(p.box(ONE), "left the key")
        p.NS.addon.db:SetProfile("Other")
        p.redraw()
        assertEqual(p.box(ONE):GetText(), "old"); assertEqual(p.state(ONE), "saved")
        assertEqual(p.stored(ONE), "old")
    end)
end)

test("leader note: a leader taken off and blocked again starts with no leftover text", function()
    -- red under: a draftKey of the leader alone, which brings the old entry's text back.
    onPage(function(p, B)
        local now = p.m.time()
        B.type(p.box(ONE), "left the key")
        p.NS.Blocklist.Remove(ONE)
        p.m.time = function() return now + 60 end
        p.NS.Blocklist.Add(ONE, "new")
        assertEqual(p.box(ONE):GetText(), "new"); assertEqual(p.state(ONE), "saved")
    end)
end)

test("leader note: a save that cannot be made leaves the text there, unsaved", function()
    onPage(function(p, B)
        local w = p.box(ONE)
        B.type(w, "left the key")
        -- red under: `panel = false`, which saves under the settings' combat lock (options-ui-§2)
        p.m.inCombat = true
        B.press(w, "Enter")
        assertEqual(p.stored(ONE), "old"); assertEqual(w:GetText(), "left the key")
        assertEqual(p.state(ONE), "unsaved")
        p.m.inCombat = false
        -- red under: an onSave that answers true for a leader no longer on the list
        p.NS.Blocklist.Store()[p.NS.Blocklist.Key(ONE)] = nil
        B.press(w, "Enter")
        assertEqual(w:GetText(), "left the key"); assertEqual(p.H.SaveBoxState(w), "unsaved")
    end)
end)

-- The EditBoxes on screen, by caption.
local function onScreen(m)
    local out = {}
    for _, w in ipairs(m.LibStub("AceGUI-3.0").__created) do
        if w.type == "EditBox" and not w.__released then out[#out + 1] = w end
    end
    return out
end

test("save boxes: every box on the tab is one but the add line's two, whose Block button is the save", function()
    onPage(function(p, B)
        p.box(ONE)
        for i = 1, 10 do p.NS.Blocklist.Add(("Samplelead%02d-Samplerealm"):format(i)) end   -- every pooled line in use
        local plain = {}
        for _, w in ipairs(onScreen(p.m)) do
            if p.H.SaveBoxState(w) == nil then plain[#plain + 1] = w.labelText end
        end
        table.sort(plain)
        assertEqual(table.concat(plain, ","), "Name-Realm,Note", "a form with its own button is exempt")
        for _, w in ipairs(onScreen(p.m)) do
            if w.labelText == "Name-Realm" then B.type(w, "Mockamy-Samplerealm"); B.leave(w) end
        end
        assertFalse(p.NS.Blocklist.IsBlocked("Mockamy-Samplerealm"), "typing and leaving block no one")
    end)
end)

test("save boxes: with no virtual list the note on each plain line is one too", function()
    onPage(function(p, B)
        assertNil(p.list(), "the fallback lines are drawn")
        local function note()
            for _, w in ipairs(onScreen(p.m)) do
                if w.labelText == "" and (w:GetText() == "old" or w:GetText() == "typed") then return w end
            end
        end
        B.type(note(), "typed")
        p.redraw()
        assertEqual(p.H.SaveBoxState(note()), "unsaved"); assertEqual(p.stored(ONE), "old")
        B.press(note(), "Enter")
        assertEqual(p.stored(ONE), "typed")
    end, { skip = { "libs/LibKa0s/WidgetsVirtualList.lua" } })
end)
