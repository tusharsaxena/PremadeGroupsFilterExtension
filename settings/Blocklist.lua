local addonName, NS = ...
-- settings/Blocklist.lua — the Blocked Leaders sub-page (PGFE-3): the leader blocklist's switch and
-- its list editor.
--
-- Two tabs (options-ui-§13): `General`, the "Hide blocked leaders" switch (profile
-- `hideBlockedLeaders`, a schema row, so `/pgfe get|set|reset hideBlockedLeaders` and the page's
-- Defaults reach it), a preview of the tooltip line a blocked leader's listing ends with
-- (Blocklist.TooltipLine, the hook's own string, repainted on a skin switch; TS-1 of
-- docs/test-sim/2026-12-14/) and a note saying where the filter works. General is a host tab keyed
-- by its own group, so the preview sits between the two schema rows, which the flow engine still
-- draws with their own gaps. `Blocked leaders` is a host tab (a
-- list editor, U-06a): an add line (name, note, Block), then one line per blocked leader with the
-- date it was added, its note in a save box (noteBox, below) and Remove, drawn through a virtual
-- list of at most ten lines that scrolls (VIRT, below). The list is the account's
-- `global.blocklist` (modules/Blocklist.lua), not a schema row: neither the page's Defaults nor
-- Reset all settings (a profile reset, options-ui-§12) clears it.
--
-- Every list change redraws the page through Settings.RefreshBlocklistPage, which
-- modules/Blocklist.lua calls after each add or remove, from the Group Finder menu and the slash
-- verbs too. Widgets come from the Options instance's AceGUI, so they wear this addon's skin, and
-- nothing is left on a pooled frame: callbacks only, and the list's holder leaves its group on the
-- group's release (options-ui-§19).

local PGFE     = NS.addon
local Settings = PGFE.Settings
local Helpers  = Settings.Helpers
local C        = NS.C
local L        = NS.L

local PAGE_KEY    = "blocklist"
local GENERAL_TAB = L["General"]
local LIST_TAB    = "list"

local ROWS = {
    { path = "hideBlockedLeaders", type = "bool", default = C.PROFILE.hideBlockedLeaders,
      page = PAGE_KEY, section = PAGE_KEY, group = GENERAL_TAB,
      label = L.HIDE_BLOCKED, tooltip = L.HIDE_BLOCKED_TOOLTIP,
      -- The env hook reads the switch per result, so PGF filtering the shown results again is all a
      -- change needs (no re-apply).
      onChange = function() NS.Bridge.Refilter() end },
    { type = "note", page = PAGE_KEY, section = PAGE_KEY, group = GENERAL_TAB,
      text = L["The blocklist is shared by every character on your account. Right-click a group in the Group Finder and choose Block leader (PGFE) to add its leader, or add one on the Blocked leaders tab. On a category other than Dungeons, add  not pgfe_blocked  to Premade Groups Filter's Advanced filter yourself to hide them there too."] },
}
NS.SchemaRuntime.AddRows(ROWS)

-- The add line's widths and the entry line's, as AceGUI relative widths (a Flow line).
local W_NAME   = 0.34
local W_NOTE   = 0.42
local W_BUTTON = 0.2

-- `label` is drawn above the box (nil draws none); `title` heads its tooltip.
local function editBox(AceGUI, label, text, width, title, tooltip)
    local box = AceGUI:Create("EditBox")
    box:SetLabel(label or "")
    box:SetText(text or "")
    box:SetRelativeWidth(width)
    if Helpers.AttachTooltip then Helpers.AttachTooltip(box, title, tooltip) end
    return box
end

local function button(AceGUI, text, width, tooltip, onClick)
    local b = AceGUI:Create("Button")
    b:SetText(text)
    b:SetRelativeWidth(width)
    b:SetCallback("OnClick", onClick)
    if Helpers.AttachTooltip then Helpers.AttachTooltip(b, text, tooltip) end
    return b
end

local function flowLine(AceGUI)
    local line = AceGUI:Create("SimpleGroup")
    line:SetLayout("Flow")
    line:SetFullWidth(true)
    return line
end

-- The add line: name, note and Block. A form, whose own Block button is the save for both boxes, so
-- neither is a save box (standalone-windows, *What is not a save box*). Enter in a box blocks too.
-- A refused name prints why and keeps what was typed; a block redraws the page, which clears both boxes.
local function renderAddLine(ctx, AceGUI, scroll)
    Helpers.Section(ctx, L["Block a leader"])
    local line = flowLine(AceGUI)
    local name = editBox(AceGUI, L["Name-Realm"], "", W_NAME, L["Name-Realm"],
        L["The leader's character name, as Name-Realm. A name with no realm is on your own realm."])
    local note = editBox(AceGUI, L["Note"], "", W_NOTE, L["Note"], L["Why you blocked them, for your own reference. Optional."])
    name:DisableButton(true)
    note:DisableButton(true)
    local function block() NS.Blocklist.Block(name:GetText(), note:GetText()) end
    name:SetCallback("OnEnterPressed", block)
    note:SetCallback("OnEnterPressed", block)
    line:AddChild(name)
    line:AddChild(note)
    line:AddChild(button(AceGUI, L["Block"], W_BUTTON, L["Add this leader to the blocklist."], block))
    scroll:AddChild(line)
end

-- One entry's text: the name, then the date it was added in the skin's disabled gray.
local function entryText(e)
    local added, gray = NS.Blocklist.DateText(e.added), NS.SkinEscape("text.disabled")
    return e.name .. "\n" .. (gray and (gray .. added .. "|r") or added)
end

-- An entry's note box, a save box (options-ui-§36, LibKa0s v1.151.0): stored on Enter or the Save
-- button inside it and by nothing else, and it shows whether its text is stored. Answers the widget
-- and `show(entry)`, which says whose note it is. Call `show` on every bind: a pooled row's box shows
-- one leader after another, and the library keeps unsaved text for the leader it was typed for. The
-- draft key carries the date added too, so a leader taken off and blocked again starts clean.
local function noteBox(AceGUI)
    local box = editBox(AceGUI, nil, "", W_NOTE, L["Note"],
        L["Your note for this leader. Press Enter or click Save to keep it."])
    local key
    local opts = {
        stored = function() return NS.Blocklist.Note(key) end,
        onSave = function(text) return NS.Blocklist.SetNote(key, text) end,
    }
    return box, function(e)
        key = e.key
        opts.draftKey = ("blocklist note:%s:%s"):format(e.key, tostring(e.added))
        Helpers.SaveBox(box, opts)
    end
end

-- One entry as a Flow line: the name and date, the note, Remove. The fallback for a
-- library copy with no virtual list (before LibKa0s v1.137.0).
local function renderEntry(AceGUI, scroll, e)
    local line = flowLine(AceGUI)
    local label = AceGUI:Create("Label")
    label:SetText(entryText(e))
    label:SetRelativeWidth(W_NAME)
    line:AddChild(label)
    local note, showNote = noteBox(AceGUI)
    showNote(e)
    line:AddChild(note)
    line:AddChild(button(AceGUI, L["Remove"], W_BUTTON,
        L["Take this leader off the blocklist. Their groups show again."],
        function() NS.Blocklist.RemoveKey(e.key) end))
    scroll:AddChild(line)
end

-- ── The entries as a virtual list (PL-R-PremadeGroupsFilterExtension, VIRT) ─────────────────────
--
-- The list used to build a Flow line of four AceGUI widgets per blocked leader on every draw, and
-- every add or remove redraws the page: 809 widgets a draw at 200 leaders. The entries now draw
-- through LibKa0s-Widgets-1.0's VirtualList (WidgetsVirtualList 1): a fixed pool of rows sized to
-- a window of at most LIST_ROWS lines, bound on scroll, so a draw costs the rows on screen whatever
-- the list's length. The library's settings-page recipe: an AceGUI SimpleGroup of a fixed height,
-- the list over its content frame.
--
-- ONE LIST A SESSION, built on the first draw with an entry, on a holder frame of this file's.
-- Each draw puts the holder in that draw's SimpleGroup; the group's release takes it out again
-- (NS.SkinOnRelease), so a pooled group another page acquires next carries nothing of ours
-- (options-ui-§19).
--
-- EACH ROW holds a Label, an EditBox and a Button acquired through the Options instance's AceGUI,
-- so they wear this addon's skin and follow the panel exception as every page row does. They are
-- held by the row, never added to a container. An AceGUI row is never repainted in place, so a
-- skin change (NS.Skin.OnLooksChanged, which the panel exception fires too) marks the rows stale
-- and the next draw releases their widgets and acquires new ones. The list's own scroll bar is
-- painted through the owner (VirtualList `owner`) and follows the skin, not the panel exception.
local W = LibStub and LibStub("LibKa0s-Widgets-1.0", true)

local LIST_ROWS = 10     -- the most lines the list's window shows; a longer list scrolls in it
local ROW_H     = 32     -- an entry line: two lines of text beside a box
local ROW_GAP   = 4

local list = { vl = nil, holder = nil, group = nil, entries = {}, height = 0, stale = false, hooked = false }

-- The widgets of one pooled row, acquired (again, after a skin change) and laid out in it.
local function layoutRow(row)
    local w = row.GetWidth and row:GetWidth() or 0
    if type(w) ~= "number" or w <= 0 then return end
    row.nameW:SetWidth(w * W_NAME)
    row.noteW:SetWidth(w * W_NOTE)
    row.removeW:SetWidth(w * W_BUTTON)
    row.noteW.frame:ClearAllPoints()
    row.noteW.frame:SetPoint("LEFT", row, "LEFT", w * W_NAME, 0)
end

local function dressRow(row)
    local AceGUI = Helpers.AceGUI
    for _, k in ipairs({ "nameW", "noteW", "removeW" }) do
        if row[k] then AceGUI:Release(row[k]); row[k] = nil end
    end
    local name = AceGUI:Create("Label")
    local note, showNote = noteBox(AceGUI)
    local remove = button(AceGUI, L["Remove"], W_BUTTON,
        L["Take this leader off the blocklist. Their groups show again."],
        function() if row.entryKey then NS.Blocklist.RemoveKey(row.entryKey) end end)
    for _, wdg in ipairs({ name, note, remove }) do
        wdg.frame:SetParent(row)
        wdg.frame:Show()
    end
    name.frame:SetPoint("LEFT", row, "LEFT", 0, 0)
    remove.frame:SetPoint("RIGHT", row, "RIGHT", 0, 0)
    row.nameW, row.noteW, row.removeW, row.showNote = name, note, remove, showNote
    layoutRow(row)
end

local function bindRow(row, index)
    local e = list.entries[index]
    row.entryKey = e and e.key or nil
    if not e then return end
    row.nameW:SetText(entryText(e))
    row.showNote(e)   -- the stored note, or the text still to be saved for this leader
end

-- The group's release: the holder leaves it, hidden, so the pooled group goes back empty.
local function detach(group)
    if list.group ~= group or not list.holder then return end
    list.group = nil
    list.holder:Hide()
    list.holder:ClearAllPoints()
    list.holder:SetParent(UIParent)
end

local function ensureList()
    if list.vl then return list.vl end
    list.holder = CreateFrame("Frame", nil, UIParent)
    list.holder:Hide()
    list.vl = W.VirtualList(list.holder, {
        rowHeight = ROW_H,
        gap       = ROW_GAP,
        owner     = addonName,
        rowType   = "Frame",
        count     = function() return #list.entries end,
        create    = function(row)
            dressRow(row)
            row:HookScript("OnSizeChanged", layoutRow)
        end,
        bind      = bindRow,
    })
    if not list.hooked and NS.Skin and NS.Skin.OnLooksChanged then
        list.hooked = true
        NS.Skin.OnLooksChanged(function() list.stale = true end)
    end
    return list.vl
end

-- The entries' window: a SimpleGroup as tall as min(#entries, LIST_ROWS) lines, the list in it.
local function renderList(AceGUI, scroll, entries)
    local vl = ensureList()
    if list.stale then
        list.stale = false
        for _, row in ipairs(vl.rows) do dressRow(row) end
    end
    list.entries = entries
    local shown = math.min(#entries, LIST_ROWS)
    local height = shown * ROW_H + (shown - 1) * ROW_GAP
    local group = AceGUI:Create("SimpleGroup")
    group:SetFullWidth(true)
    group:SetAutoAdjustHeight(false)   -- its own height, never the List layout's (no children)
    group:SetHeight(height)
    scroll:AddChild(group)
    local host = group.content or group.frame
    list.group = group
    NS.SkinOnRelease(group, function() detach(group) end)
    local holder = list.holder
    holder:SetParent(host)
    holder:ClearAllPoints()
    holder:SetPoint("TOPLEFT", host, "TOPLEFT", 0, 0)
    holder:SetPoint("TOPRIGHT", host, "TOPRIGHT", 0, 0)
    holder:SetHeight(height)
    holder:Show()
    -- A new window height grows the pool (Resize); then the new count is read and the rows on screen
    -- bound once (Refresh). Resize alone keeps the count it had (WidgetsVirtualList 1).
    if height ~= list.height then
        list.height = height
        vl:Resize()
    end
    vl:Refresh()
end

--- The Blocked leaders tab's body: the add line, then the list, sorted by name.
function Settings.RenderBlocklistTab(ctx)
    local AceGUI, scroll = Helpers.AceGUI, Helpers.EnsureScroll(ctx)
    if not (AceGUI and scroll) then return end
    renderAddLine(ctx, AceGUI, scroll)
    local entries = NS.Blocklist.Entries()
    Helpers.Section(ctx, L.BLOCKLIST_COUNT:format(#entries), { gapAbove = true })
    if #entries == 0 then
        Helpers.TextRow(ctx, L["No leaders are blocked yet. Right-click a group in the Group Finder and choose Block leader (PGFE), or type a name above."])
        return
    end
    if W and W.VirtualList then return renderList(AceGUI, scroll, entries) end
    for _, e in ipairs(entries) do renderEntry(AceGUI, scroll, e) end
end

--- The preview row's text: the lead-in, then the tooltip line as the hook adds it.
function Settings.BlockedTooltipPreviewText()
    return L.BLOCKED_TOOLTIP_PREVIEW .. "\n" .. NS.Blocklist.TooltipLine()
end

--- The General tab's body: the switch, the tooltip line's preview, then the note. A row is drawn by
--- the flow engine alone, so each keeps the gap a schema row takes.
local function renderGeneralTab(ctx, rows)
    local before, after, noteSeen = {}, {}, false
    for _, row in ipairs(rows or {}) do
        if row.type == "note" then noteSeen = true end
        local into = noteSeen and after or before
        into[#into + 1] = row
    end
    local flow = { noHeadings = true }
    Helpers.RenderRows(ctx, before, nil, nil, flow)
    local preview = Helpers.TextRow(ctx, Settings.BlockedTooltipPreviewText(), { gapBelow = true })
    if preview then
        ctx.refreshers[#ctx.refreshers + 1] = function() preview:SetText(Settings.BlockedTooltipPreviewText()) end
    end
    Helpers.RenderRows(ctx, after, nil, nil, flow)
end

local PAGE_OPTS = { tabs = {
    { key = GENERAL_TAB, label = GENERAL_TAB, render = function(ctx, rows) renderGeneralTab(ctx, rows) end },
    { key = LIST_TAB, label = L["Blocked leaders"], render = function(ctx) Settings.RenderBlocklistTab(ctx) end },
} }

local page

local function build(parentCategory)
    local ctx = Helpers.CreatePanel("PremadeGroupsFilterExtensionBlocklistPanel", L["Blocked Leaders"], {
        pageKey         = PAGE_KEY,
        defaultsButton  = true,
        defaultsTooltip = L["Restore every Blocked Leaders setting on this profile to its default: Hide blocked leaders. The blocklist itself is kept."],
    })
    ctx.panel.defaultsOnClick = function() Helpers.RestoreDefaults(PAGE_KEY, ctx) end
    Helpers.SetRenderer(ctx, function(c)
        Helpers.ClearScroll(c)
        Helpers.RenderTabbedSchema(c, PAGE_KEY, nil, nil, PAGE_OPTS)
    end)
    -- Each show is timed (MEASURE): the first against the open budget, a later one as a transition.
    local shown = false
    ctx.panel:HookScript("OnShow", function()
        local t = NS.DebugLog:OpenTimer("blocklist page", shown and "transition" or "open")
        shown = true
        Helpers.RefreshPanel(ctx, false)
        t:Done()
    end)
    page = ctx
    return _G.Settings.RegisterCanvasLayoutSubcategory(parentCategory, ctx.panel, L["Blocked Leaders"])
end

--- Redraw the page after the list changed (a hidden page repaints on its next show).
function Settings.RefreshBlocklistPage()
    if not (page and Helpers.RefreshPanel) then return end
    local onScreen = page.panel and page.panel:IsShown()
    local t = onScreen and NS.DebugLog:OpenTimer("blocklist redraw", "transition")
    Helpers.RefreshPanel(page, true)
    if t then t:Done() end
end

--- The page's ctx, for the tests; nil until the settings category is built.
function Settings.BlocklistPage() return page end

--- The entries' virtual list, for the tests and tests/perf.lua; nil until a draw had an entry.
function Settings.BlocklistList() return list.vl end

Helpers.RegisterOptionsPage(PAGE_KEY, L["Blocked Leaders"], build)
