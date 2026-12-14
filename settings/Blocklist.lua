local _, NS = ...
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
-- date it was added, its note in an edit box (kept on Enter) and Remove. The list is the account's
-- `global.blocklist` (modules/Blocklist.lua), not a schema row: neither the page's Defaults nor
-- Reset all settings (a profile reset, options-ui-§12) clears it.
--
-- Every list change redraws the page through Settings.RefreshBlocklistPage, which
-- modules/Blocklist.lua calls after each add or remove, from the Group Finder menu and the slash
-- verbs too. Widgets come from the Options instance's AceGUI, so they wear this addon's skin, and
-- nothing is left on a pooled frame: callbacks only (options-ui-§19).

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

-- The add line: name, note and Block. Enter in the name box blocks too. A refused name prints why
-- and keeps what was typed; a block redraws the page, which clears both boxes.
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

-- One entry: the name and the date it was added, the note (kept on Enter), Remove.
local function renderEntry(AceGUI, scroll, e)
    local line = flowLine(AceGUI)
    local label = AceGUI:Create("Label")
    local added, gray = NS.Blocklist.DateText(e.added), NS.SkinEscape("text.disabled")
    label:SetText(e.name .. "\n" .. (gray and (gray .. added .. "|r") or added))
    label:SetRelativeWidth(W_NAME)
    line:AddChild(label)
    local note = editBox(AceGUI, nil, e.note, W_NOTE, L["Note"], L["Your note for this leader. Press Enter to keep it."])
    note:SetCallback("OnEnterPressed", function(_, _, text) NS.Blocklist.SetNote(e.key, text) end)
    line:AddChild(note)
    line:AddChild(button(AceGUI, L["Remove"], W_BUTTON,
        L["Take this leader off the blocklist. Their groups show again."],
        function() NS.Blocklist.RemoveKey(e.key) end))
    scroll:AddChild(line)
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
        defaultsTooltip = L["Restore Hide blocked leaders to its default (on). The blocklist itself is kept."],
    })
    ctx.panel.defaultsOnClick = function() Helpers.RestoreDefaults(PAGE_KEY, ctx) end
    Helpers.SetRenderer(ctx, function(c)
        Helpers.ClearScroll(c)
        Helpers.RenderTabbedSchema(c, PAGE_KEY, nil, nil, PAGE_OPTS)
    end)
    ctx.panel:HookScript("OnShow", function() Helpers.RefreshPanel(ctx, false) end)
    page = ctx
    return _G.Settings.RegisterCanvasLayoutSubcategory(parentCategory, ctx.panel, L["Blocked Leaders"])
end

--- Redraw the page after the list changed (a hidden page repaints on its next show).
function Settings.RefreshBlocklistPage()
    if page and Helpers.RefreshPanel then Helpers.RefreshPanel(page, true) end
end

--- The page's ctx, for the tests; nil until the settings category is built.
function Settings.BlocklistPage() return page end

Helpers.RegisterOptionsPage(PAGE_KEY, L["Blocked Leaders"], build)
