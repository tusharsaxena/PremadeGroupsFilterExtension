local _, NS = ...
-- modules/Panel.lua — the filter panel attached under PGF's dialog.
--
-- TEST MODE (R7-PG): `/pgfe test`, the Master controls box, the launcher entry and the skin picker's
-- preview turn on a session-only mode (THE TEST MODE, below) that shows the panel ALONE, centered on
-- UIParent, while PGF's dialog does not show it, looking exactly as it does docked (R7-PG2).
--
-- Rows are stacked top-down by the builders below; each input sits a fixed gap to the right of its
-- own label, so a longer (or translated) label pushes its input along instead of under it, and the
-- expanded height is measured from the stack. The dropdowns share one right-aligned column.
--
-- Built like PGF's own dialog (PGF UI/Dialog.xml: PortraitFrameTemplateMinimizable, the
-- ButtonFrameTemplateNoPortraitMinimizable border, portrait hidden, the dialog's strata) and its
-- filter rows (PGF UI/Templates.xml PremadeGroupsFilterBasicTemplate: a check button and a
-- GameFontHighlight title at x+35) (ratified: docs/ARCHITECTURE.md -> Documented deviations), and
-- painted by the skin (below). Anchored across the dialog's bottom edge,
-- so its width follows PGF's. Shown while the dialog is shown on the Dungeons category, or alone in
-- the test mode, and never while the addon is stood down; built lazily the first time it is wanted. Collapsed, only the title
-- strip is left.
--
-- Every option has a hover tooltip, and so does every multi-select menu entry, through the library
-- menu's `tooltip` row option. A checkbox's hit rect is stretched over its label, so hovering or clicking the
-- label acts on the box.
--
-- No code here calls SetText on a Blizzard frame: every SetText below lands on a frame or font
-- string this file created. Searching goes through Apply.Run{ search = true }, called only from the
-- Apply button's OnClick (a hardware event).
--
-- ── THE SKIN: ONE FRAME, PAINTED ONCE (skinning-§1, §2; the rollout's PG-02, the follow-ups' PG-01) ─
--
-- Panel.frame, named FRAME_NAME, is painted once through NS.Skin at build (paint) and every call is
-- recorded, so the library replays each later switch onto it, Ka0s Default included: LibKa0s v1.81.0
-- retired the stock look under Ka0s Default (owner ruling R-2), and with it the never-painted metal
-- instance this panel kept beside a skinned twin (decision D-05). A player who wants the client's look
-- picks WoW Default. NS.Skin.OnLooksChanged, which the library fires after its repaint, refreshes the
-- panel, which re-writes the colors read from tokens: the locked boxes, the dimmed copy label, the
-- readout markup and the tooltip lines are read at write time, so no look value is typed here
-- (anti-pattern #107). The panel is a window, not the settings panel, so "Ignore settings panel"
-- leaves it skinned (D-01); "Ignore fonts" gives its strings their template faces, in the library.
-- Without the library the facade's primitives do nothing and the frame keeps the template's art.

local Panel = NS.Panel or {}
NS.Panel = Panel

local L = NS.L
local LEVEL = NS.Constants.LAYERS.LEVEL   -- the panel's level band: core/Constants.lua
local STRATA = NS.Constants.LAYERS.STRATA -- the panel alone (test mode): core/Constants.lua

local FRAME_NAME    = "PremadeGroupsFilterExtensionPanel"
local BORDER_LAYOUT = "ButtonFrameTemplateNoPortraitMinimizable"
-- One pitch for every row, checkbox, dropdown and button rows alike (owner requirement); only the
-- gap under the Toggle row, the gaps around the Presets row and the gap above Apply are wider
-- (ACTION_GAP).
local ROW_H         = 26
local SELECT_ROW_H  = ROW_H       -- a row holding a dropdown
local BUTTON_ROW_H  = ROW_H
local BODY_TOP      = -28
local BODY_BOTTOM   = 12
local LABEL_X       = 35
-- The check button: the skin's Checkbox draws its box `CHECK_INSET` inside the frame, so 24 gives a
-- 16px box (PGF's EllesmereUI skin's). It sits centered where UICheckButtonTemplate's 32px button sat
-- (4 above the row top, TEMPLATE_CHECK_SIZE), so rows keep their centers and labels; the hit rect
-- still reaches the label.
local CHECK_SIZE    = 24
local TEMPLATE_CHECK_SIZE = 32
local CHECK_INSET   = 4
local INPUT_GAP     = 10
-- The level box to the Smart box's frame. Both skins draw the box ~4px inside its frame (EllesmereUI's
-- borderInset; Blizzard's art margin) and keep its left edge, so the visible gap is SMART_GAP + 4:
-- 60 at the owner's request (20, doubled to 40, then 50% more).
local SMART_GAP     = 56
local BUTTON_GAP    = 4
local BUTTON_PAD    = 20          -- a button's width past its text
local READOUT_PULL  = 6           -- the dungeon readout sits this much closer under the key-level row
local ACTION_GAP    = 8           -- the extra space under the Toggle row, around the Presets row and above Apply
local DROPDOWN_H    = 26          -- every dropdown's height, WowStyle1DropdownTemplate's when the client does not say
local ACTION_W      = 88          -- Apply and Clear, at least
local SELECT_W      = 225         -- the regions, playstyle and composition dropdowns
local PRESET_BUTTON_MIN_W = 64     -- Save / Save as / Delete never narrower than this
-- A dropdown's arrow: the client's arrow art turned to point down, a fixed size, in from the right
-- end. Its color is the skin's. An icon's shape is not skin data (cause L10, on the Leave list), so
-- the art stays this one: the menu is what cause A2 moved onto the library.
local GLYPH_ART     = "Interface\\ChatFrame\\ChatFrameExpandArrow"
local GLYPH_SIZE    = 12
local GLYPH_PAD     = 8
local NO_PRESET     = ""          -- the value of the Presets menu's "no presets" row: picks nothing
-- The readout's two colors: a dungeon still to time in the accent, a timed one disabled. Read from
-- the skin at write time (ffd100 and 808080 on Ka0s Default, NS.SkinEscape's byte rounding).
local TARGETED_TOKEN, NOT_TARGETED_TOKEN = "text.accent", "text.disabled"
local POPUP_SAVE_AS = "PGFE_PRESET_SAVE_AS"
local POPUP_DELETE  = "PGFE_PRESET_DELETE"


local function stoodDown() return NS.IsStoodDown() end

local function trim(s) return type(s) == "string" and s:match("^%s*(.-)%s*$") or "" end

-- The copy box's N-N, or empty while "Untimed dungeons at key level" is off: there is no key level
-- to search for then (owner request), and the box is dimmed and disabled anyway.
local function rangeText()
    local f = NS.Filters.Get()
    if not f.keyTargeting then return "" end
    return NS.Targeting.RangeText(f.keyLevel)
end

-- ── tooltips ────────────────────────────────────────────────────────────────────────────────────

-- The option's name, then what it does, wrapped: white and gold under Ka0s Default, the Blizzard
-- settings convention. The lines take the skin's tooltip roles (skinning-§7; the frame stays
-- GameTooltip's): the name is the owner token `pg.tipName`, which keeps that white and follows
-- `gtip.title` elsewhere, and the body `gtip.line`, a tooltip's body line in every skin.
local function fillTooltip(tip, title, text)
    local tr, tg, tb = NS.SkinColor("pg.tipName")
    tip:SetText(title, tr, tg, tb)
    if text then
        local r, g, b = NS.SkinColor("gtip.line")
        tip:AddLine(text, r, g, b, true)
    end
end

-- WHERE A PANEL TOOLTIP OPENS (LibKa0s#92, AD-92-PGFE; standalone-windows, *Tooltip placement*).
-- Every option on the panel is a BODY element: the panel's content is its controls, and the chrome
-- row names only the title band and its marks (W.HeaderButtons places those, above the mark). So
-- the tooltip opens beside the window group, the panel alone (PGF's dialog it docks under is PGF's,
-- not this addon's), right of it when it fits and otherwise left, its top level with the hovered
-- control, TIP_GAP out, on a tooltip owned at ANCHOR_NONE. It was owned at the right-hand corner
-- anchor, the corner offset the rule retires. LibKa0s-Tooltip-1.0 minor 2's PlaceOr runs the whole
-- body chain (PlaceBeside, else PlaceAttached, which flips below at the screen top, else attached
-- above by a relative point) and remembers it for Replace (RV124A-PGFE, tipplaceor). With the
-- library absent it attaches centered above the control by the same relative point; never the
-- cursor.
local function placeTip(tip, widget)
    local Tip = LibStub and LibStub("LibKa0s-Tooltip-1.0", true)
    if Tip and type(Tip.PlaceOr) == "function" then
        Tip.PlaceOr(tip, widget, "body", Panel.frame)
        return
    end
    tip:ClearAllPoints()
    tip:SetPoint("BOTTOM", widget, "TOP", 0, 2)
end

-- A hover tooltip on a widget this file built: owned, filled, shown (so its size is known), then
-- placed. HookScript, not SetScript: UIPanelButtonTemplate has its own OnEnter/OnLeave, which keep
-- running. `text` may be a function, read at each hover (Apply and Clear say why they are disabled
-- while the panel shows alone). Leave hides it only while this widget still owns it: Tooltip minor
-- 2's HideFor (RV124A-PGFE, tiphidefor), so a tooltip another frame took is left alone.
local function tooltip(widget, title, text)
    widget:HookScript("OnEnter", function(self)
        if stoodDown() then return end
        GameTooltip:SetOwner(self, "ANCHOR_NONE")
        fillTooltip(GameTooltip, title, type(text) == "function" and text() or text)
        GameTooltip:Show()
        placeTip(GameTooltip, self)
    end)
    widget:HookScript("OnLeave", function(self)
        if stoodDown() then return end
        local Tip = LibStub and LibStub("LibKa0s-Tooltip-1.0", true)
        if Tip and type(Tip.HideFor) == "function" then
            Tip.HideFor(GameTooltip, self)
        else
            GameTooltip:Hide()
        end
    end)
end

-- The client's dropdown, with the library absent: a button or a menu entry (Blizzard_Menu
-- SetTooltip), where the menu owns, shows and hides the tooltip and this only fills it. A
-- WowStyle1DropdownTemplate's own OnEnter/OnLeave drive its hover art, so it never gets the script
-- hooks above.
local function menuTooltip(obj, title, text)
    obj:SetTooltip(function(tip)
        if stoodDown() then return end
        fillTooltip(tip, title, text)
    end)
end

-- The library's menu row (the row options of W.ContextMenu, LibKa0s-Widgets-1.0 minor 21, which a
-- dropdown's options share): a `tooltip` renderer, so the lines take the same two roles as every
-- other tooltip here. The library takes it off with the row and with the menu, and PLACES it: a
-- renderer's tooltip shown and owned by the row opens beside the menu, the entry's window (body rule
-- 6; Widgets' __rowTip, LibKa0s#92). So it is owned at ANCHOR_NONE and anchored nowhere here; it was
-- owned at the right-hand corner anchor, the corner offset the rule retires.
local function rowTooltip(title, text)
    return function(row)
        if stoodDown() then return end
        GameTooltip:SetOwner(row, "ANCHOR_NONE")
        fillTooltip(GameTooltip, title, text)
        GameTooltip:Show()
    end
end

-- ── small builders ──────────────────────────────────────────────────────────────────────────────

local function label(parent, text, x, y, font)
    local fs = parent:CreateFontString(nil, "ARTWORK", font or "GameFontHighlight")
    fs:SetPoint("TOPLEFT", x, y)
    fs:SetHeight(ROW_H)
    fs:SetJustifyH("LEFT")
    fs:SetText(text)
    return fs
end

local function button(parent, text, tip, onClick)
    local b = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    b:SetHeight(22)
    b:SetText(text)
    b:SetScript("OnClick", function()
        if stoodDown() then return end
        onClick()
    end)
    tooltip(b, text, tip)
    return b
end

local function textWidth(b)
    local w = b:GetTextWidth()
    return type(w) == "number" and w or 0
end

-- One width for a row of buttons: the widest text plus padding, never under `minW`.
local function sameWidth(buttons, minW)
    local w = minW
    for _, b in ipairs(buttons) do w = math.max(w, textWidth(b) + BUTTON_PAD) end
    for _, b in ipairs(buttons) do b:SetWidth(w) end
    return w
end

-- Lays `buttons` out right to left from the body's right edge, BUTTON_GAP apart.
local function rightAligned(buttons, y)
    local n = #buttons
    buttons[n]:SetPoint("TOPRIGHT", 0, y)
    for i = n - 1, 1, -1 do buttons[i]:SetPoint("RIGHT", buttons[i + 1], "LEFT", -BUTTON_GAP, 0) end
end

-- A checkbox's hit rect stretched right over its label (a negative inset grows it), so hovering or
-- clicking the label acts on the box. `gap` is the space from the box's right edge to the label.
local function stretchHitRect(cb, fs, gap)
    local w = fs:GetStringWidth()
    if type(w) ~= "number" then return end
    cb:SetHitRectInsets(0, -(gap + w), 0, 0)
end

-- ── readout and range ───────────────────────────────────────────────────────────────────────────

local function updateReadout(f)
    local dungeons = NS.Season.GetDungeons()
    if not dungeons then
        f.readout:SetText(L.READOUT_LOADING) -- Season.GetDungeons already asked the server
        return
    end
    local level, parts = NS.Filters.Get().keyLevel, {}
    local on, off = NS.SkinEscape(TARGETED_TOKEN) or "", NS.SkinEscape(NOT_TARGETED_TOKEN) or ""
    for i, d in ipairs(dungeons) do
        parts[i] = ("%s%s %d|r"):format((d.bestTimed < level) and on or off, d.short, d.bestTimed)
    end
    f.readout:SetText(table.concat(parts, "  "))
    -- One line, no wrap: when a season's names do not fit with two spaces, close them to one.
    local w = f.readout:GetWidth()
    if type(w) == "number" and w > 0 and f.readout:GetStringWidth() > w then
        f.readout:SetText(table.concat(parts, " "))
    end
end

local function updateRange(f) f.rangeBox:SetText(rangeText()) end

-- Smart key level: the addon sets the level itself (Filters.ApplySmartLevel). Nothing is written
-- while stood down.
local function applySmart()
    if not stoodDown() then NS.Filters.ApplySmartLevel() end
end

local function isSmart() return NS.Filters.Get().smartKeyLevel == true end

-- With Smart on the level box is locked: no focus, no typing, grayed text. The mouse stays on so
-- its tooltip still says why. Locked, the box takes `text.disabled` over S.EditBox's own text color;
-- unlocked it takes that color back, `input.text`, the same as the Age box beside it. `role` is the
-- string's own color while lit: `input.text` for a box and `text.body` for a label. A skin may
-- leave `input.text` unset. Written again on every Refresh, which a skin switch runs.
local function dimText(fs, dim, role)
    local r, g, b, a = NS.SkinColor(dim and "text.disabled" or role)
    if r == nil then r, g, b, a = NS.SkinColor("text.body") end
    fs:SetTextColor(r, g, b, a)
end

local function setLocked(box, on)
    if on then box:ClearFocus() end
    box:SetEnabled(not on)
    dimText(box, on, "input.text")
end

-- ── row builders (each returns the next row's y) ────────────────────────────────────────────────

local function checkButton(f, parent, key)
    local cb = CreateFrame("CheckButton", nil, parent, "UICheckButtonTemplate")
    cb:SetSize(CHECK_SIZE, CHECK_SIZE)
    cb:SetScript("OnClick", function(self)
        if stoodDown() then return end
        NS.Filters.Set(key, self:GetChecked() and true or false)
        Panel.Refresh()
    end)
    f.checks[key] = cb
    return cb
end

-- A row's check button: 4 above its row top at the template's 32px, moved down by half the
-- difference, so it is centered on the row.
local function checkTop(y) return y + 4 - (TEMPLATE_CHECK_SIZE - CHECK_SIZE) / 2 end

local function checkRow(f, parent, key, text, y, tip)
    local cb = checkButton(f, parent, key)
    cb:SetPoint("TOPLEFT", 0, checkTop(y))
    local fs = label(parent, text, LABEL_X, y)
    stretchHitRect(cb, fs, LABEL_X - CHECK_SIZE)
    tooltip(cb, text, tip)
    return cb, fs
end

-- A numeric box of `digits` digits over filter option `key`, INPUT_GAP right of `after` (its row's
-- label). A value is committed only whole: on Enter or when the box loses focus, never per
-- keystroke (typing `45` would otherwise store `4` first). `accept(n)` stores a valid number and
-- returns true; anything rejected puts the stored value back, so the box never shows a value that
-- is not stored. Escape reverts. Nothing is written while stood down, or while `locked()` answers
-- true (the level box under Smart).
local function numberBox(parent, after, digits, key, accept, tip, locked)
    local box = CreateFrame("EditBox", nil, parent, "InputBoxTemplate")
    box:SetSize(12 + 8 * digits, 20)
    box:SetPoint("LEFT", after, "RIGHT", INPUT_GAP, 0)
    box:SetAutoFocus(false)
    box:SetNumeric(true)
    box:SetMaxLetters(digits)
    local function resync(self) self:SetText(tostring(NS.Filters.Get()[key] or "")) end
    local function commit(self)
        if stoodDown() then return end
        if locked and locked() then return resync(self) end
        local n = tonumber(self:GetText())
        if not (n and accept(n)) then resync(self) end
    end
    box:SetScript("OnEnterPressed", function(self) commit(self); self:ClearFocus() end)
    box:SetScript("OnEditFocusLost", commit)
    box:SetScript("OnEscapePressed", function(self) resync(self); self:ClearFocus() end)
    tooltip(box, after:GetText(), tip)
    return box
end

-- The Smart checkbox, right of the level box, with its own label. The label starts the rows'
-- LABEL_X - CHECK_SIZE past the box's right edge, so the box-to-text gap matches every row's.
local function buildSmart(f, body, after)
    local cb = checkButton(f, body, "smartKeyLevel")
    cb:SetPoint("LEFT", after, "RIGHT", SMART_GAP, 0)
    local fs = body:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
    fs:SetPoint("LEFT", cb, "RIGHT", LABEL_X - CHECK_SIZE, 0)
    fs:SetText(L.SMART)
    stretchHitRect(cb, fs, LABEL_X - CHECK_SIZE)
    tooltip(cb, L.SMART, L.SMART_TOOLTIP)
    f.smartLabel = fs
end

-- The first row: "Use the extension's filters", the panel face of the `filtersActive` setting
-- (settings/Panel.lua; the same row is on the settings page). The click writes through the schema
-- seam, whose onChange (Apply.OnFiltersToggled) removes or rewrites the managed block and refreshes
-- this panel. Separate from the addon's master Enable, which hides the panel altogether.
local function buildActiveRow(f, body, y)
    local cb = CreateFrame("CheckButton", nil, body, "UICheckButtonTemplate")
    cb:SetSize(CHECK_SIZE, CHECK_SIZE)
    cb:SetPoint("TOPLEFT", 0, checkTop(y))
    cb:SetScript("OnClick", function(self)
        if stoodDown() then return end
        NS.Filters.SetActive(self:GetChecked() and true or false)
    end)
    local fs = label(body, L.FILTERS_ACTIVE, LABEL_X, y)
    stretchHitRect(cb, fs, LABEL_X - CHECK_SIZE)
    tooltip(cb, L.FILTERS_ACTIVE, L.FILTERS_ACTIVE_TOOLTIP)
    f.activeCheck = cb
    return y - ROW_H - ACTION_GAP
end

local function buildKeyRow(f, body, y)
    local _, text = checkRow(f, body, "keyTargeting", L.KEY_TARGETING, y, L.KEY_TARGETING_TOOLTIP)
    f.levelBox = numberBox(body, text, 2, "keyLevel", function(n)
        if not NS.Targeting.IsValidLevel(n) then return false end
        NS.Filters.Set("keyLevel", n)
        updateReadout(f)
        updateRange(f)
        return true
    end, L.LEVEL_TOOLTIP, isSmart)
    buildSmart(f, body, f.levelBox)
    -- The readout is one row like the others: one line, centered on it.
    local readout = body:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    readout:SetPoint("TOPLEFT", LABEL_X, y - ROW_H + READOUT_PULL)
    readout:SetPoint("TOPRIGHT", 0, y - ROW_H + READOUT_PULL)
    readout:SetHeight(ROW_H)
    readout:SetJustifyH("LEFT")
    readout:SetJustifyV("MIDDLE")
    readout:SetWordWrap(false)
    f.readout = readout
    return y - 2 * ROW_H + READOUT_PULL
end

-- ── dropdowns ───────────────────────────────────────────────────────────────────────────────────
--
-- The library's flat dropdown, its skinned menu and its tick (core/WidgetsSetup.lua), under the
-- panel's own arrow. DROPDOWN_H keeps the row pitch and the height the Presets buttons take. The
-- label stays on one line, as a client dropdown's does, and stops at the arrow: the Presets button
-- is the row's narrow slot and a preset's name may run to 32 letters. With the library absent each
-- dropdown is the client's template, its art and menu as Blizzard draws them.

local function flatDropdown(parent, width)
    local dd = NS.MakeDropdown(parent, width, GLYPH_ART)
    if not dd then return nil end
    dd:SetHeight(DROPDOWN_H)
    dd.text:SetWordWrap(false)
    dd.text:SetPoint("RIGHT", -(GLYPH_PAD + GLYPH_SIZE), 0)
    dd.arrow:ClearAllPoints()
    dd.arrow:SetPoint("RIGHT", dd, "RIGHT", -GLYPH_PAD, 0)
    dd.arrow:SetRotation(-math.pi / 2)
    return dd
end

local function stockDropdown(parent)
    return CreateFrame("DropdownButton", nil, parent, "WowStyle1DropdownTemplate")
end

-- EllesmereUI draws its own arrow on the dropdowns it paints, so the library's hides then.
local function syncArrows(f)
    local shown = not NS.SkinEUIPainted()
    for _, dd in ipairs(f.dropdowns) do
        if dd.arrow then dd.arrow:SetShown(shown) end
    end
end

-- ── multi-select dropdowns (server regions, playstyle) ──────────────────────────────────────────
--
-- A multi-select in the library's menu, right-aligned on its row so every dropdown shares one column.
-- An Any entry heads the list: ticked when the selection means Any (none ticked, or every one
-- ticked, Filters.IsAny), and a click on it clears the selection. The menu stays open and re-reads
-- every entry's tick. The stored filters are the selection, so each row answers through `isActive`
-- and writes through `dd.presets`, and the library's own `_selected` stays empty. The button shows our
-- own summary, not the library's: Any, the labels when they fit, else a count, written after its
-- UpdateMultiLabel (onMultiSelect runs last). Every entry has its tooltip and the Any entry sits above
-- a divider, in the library's menu and, with the library absent, in the client's (Blizzard_Menu
-- CreateCheckbox).

local SELECT_TEXT_MAX = 30

-- A multi-select whose options narrow together (regions, playstyles: any of them passes) reads
-- all-ticked as Any; one whose options stack (composition: each excludes more) does not, so its
-- `total` is huge and only an empty set is Any.
local function anyTotal(spec)
    return spec.allIsAny == false and math.huge or #spec.keys()
end

local function selectionSummary(selected, total, labels)
    if NS.Filters.IsAny(selected, total) then return L.SELECT_ANY end
    local names = {}
    for i, key in ipairs(selected) do names[i] = labels[key] or key end
    local text = table.concat(names, ", ")
    if #text > SELECT_TEXT_MAX then return L.SELECT_COUNT:format(#selected) end
    return text
end

local function flatMulti(dd, spec, h)
    dd:SetMulti(true)
    local options = {
        { value = "all", label = L.SELECT_ANY, isActive = h.isAny,
          tooltip = rowTooltip(L.SELECT_ANY, L.SELECT_ANY_TOOLTIP) },
        { divider = true },
    }
    local writes = { all = h.setAny }
    for _, key in ipairs(spec.keys()) do
        local text = spec.labels[key] or key
        options[#options + 1] = {
            value = key, label = text,
            isActive = function() return h.isOn(key) end,
            tooltip = rowTooltip(text, spec.tips[key]),
        }
        writes[key] = function() h.setOn(key) end
    end
    dd.presets = writes
    dd.onMultiSelect = h.refreshText
    dd:SetOptions(options)
    tooltip(dd, spec.title, spec.tip)
end

local function stockMulti(dd, spec, h)
    dd:SetupMenu(function(_, root)
        menuTooltip(root:CreateCheckbox(L.SELECT_ANY, h.isAny, h.setAny), L.SELECT_ANY, L.SELECT_ANY_TOOLTIP)
        root:CreateDivider()
        for _, key in ipairs(spec.keys()) do
            local text = spec.labels[key] or key
            menuTooltip(root:CreateCheckbox(text, h.isOn, h.setOn, key), text, spec.tips[key])
        end
    end)
    menuTooltip(dd, spec.title, spec.tip)
end

-- spec = { title = text, tip = text, keys = fn() -> ordered keys, labels = { [key] = text },
--          tips = { [key] = text }, isOn = fn(key), toggle = fn(key), clear = fn(),
--          selected = fn() -> ordered selected keys }
local function multiSelect(body, y, spec)
    local flat = flatDropdown(body, SELECT_W)
    local dd = flat or stockDropdown(body)
    if not flat then dd:SetWidth(SELECT_W) end
    dd:SetPoint("TOPRIGHT", 0, y)
    local function isAny() return NS.Filters.IsAny(spec.selected(), anyTotal(spec)) end
    -- An all-ticked set reads as Any, so its entries show unticked, as an empty one's do.
    local function isOn(key) return spec.isOn(key) and not isAny() end
    local function refreshText()
        local text = selectionSummary(spec.selected(), anyTotal(spec), spec.labels)
        if flat then dd.text:SetText(text) else dd:OverrideText(text) end
    end
    local function respond(write, key)
        if not stoodDown() then
            write(key)
            refreshText()
        end
        return MenuResponse and MenuResponse.Refresh
    end
    local handlers = {
        isAny = isAny, isOn = isOn, refreshText = refreshText,
        setOn = function(key) return respond(spec.toggle, key) end,
        setAny = function() return respond(spec.clear) end,
    }
    if flat then flatMulti(dd, spec, handlers) else stockMulti(dd, spec, handlers) end
    dd.RefreshSummary = refreshText
    return dd
end

local function keyedTips(keys, prefix)
    local out = {}
    for _, key in ipairs(keys) do out[key] = L[prefix .. key:upper()] end
    return out
end

local function buildRegionRow(f, body, y)
    checkRow(f, body, "regionsEnabled", L.REGIONS, y, L.REGIONS_TOOLTIP)
    local portal = NS.Regions.GetPortal()
    local keys = (portal and NS.Regions.KEYS[portal]) or {}
    f.regionSelect = multiSelect(body, y, {
        title = L.REGIONS, tip = L.REGIONS_SELECT_TOOLTIP,
        keys = function() return keys end,
        labels = NS.Regions.LABELS,
        tips = keyedTips(keys, "REGION_TIP_"),
        isOn = function(key) return NS.Filters.Get().regions[key] == true end,
        toggle = function(key) NS.Filters.ToggleRegion(key, portal) end,
        clear = function() NS.Filters.ClearRegions(portal) end,
        selected = function() return NS.Filters.SelectedRegions(portal) end,
    })
    f.regionSelect:SetShown(portal ~= nil)
    f.regionsUnsupported = body:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
    f.regionsUnsupported:SetPoint("TOPRIGHT", 0, y - 5)
    f.regionsUnsupported:SetText(L.REGIONS_UNSUPPORTED)
    f.regionsUnsupported:SetShown(portal == nil)
    return y - SELECT_ROW_H
end

-- The game's own localized playstyle names (GROUP_FINDER_GENERAL_PLAYSTYLE1..4, Blizzard
-- LFGList.lua), read at build time; enUS fallbacks if a global is absent.
local function playstyleLabels()
    local out = {}
    for i, key in ipairs(NS.Filters.PLAYSTYLES) do
        out[key] = _G["GROUP_FINDER_GENERAL_PLAYSTYLE" .. i] or L["PLAYSTYLE_" .. key:upper()]
    end
    return out
end

local function buildPlaystyleRow(f, body, y)
    checkRow(f, body, "playstyleEnabled", L.PLAYSTYLE, y, L.PLAYSTYLE_TOOLTIP)
    f.playstyleSelect = multiSelect(body, y, {
        title = L.PLAYSTYLE, tip = L.PLAYSTYLE_SELECT_TOOLTIP,
        keys = function() return NS.Filters.PLAYSTYLES end,
        labels = playstyleLabels(),
        tips = keyedTips(NS.Filters.PLAYSTYLES, "PLAYSTYLE_TIP_"),
        isOn = function(key) return NS.Filters.Get().playstyles[key] == true end,
        toggle = NS.Filters.TogglePlaystyle,
        clear = NS.Filters.ClearPlaystyles,
        selected = NS.Filters.SelectedPlaystyles,
    })
    return y - SELECT_ROW_H
end

-- Composition: the two exclusions as one multi-select (owner request). The options stack (each hides
-- more groups), so ticking both is a filter of its own, not Any.
local function buildCompositionRow(f, body, y)
    checkRow(f, body, "compositionEnabled", L.COMPOSITION, y, L.COMPOSITION_TOOLTIP)
    local keys = NS.Filters.COMPOSITION
    f.compositionSelect = multiSelect(body, y, {
        title = L.COMPOSITION, tip = L.COMPOSITION_SELECT_TOOLTIP,
        keys = function() return keys end,
        labels = { noSameSpec = L.NO_SAME_SPEC, noSameClassRole = L.NO_SAME_CLASSROLE },
        tips = { noSameSpec = L.NO_SAME_SPEC_TOOLTIP, noSameClassRole = L.NO_SAME_CLASSROLE_TOOLTIP },
        allIsAny = false,
        isOn = function(key) return NS.Filters.Get()[key] == true end,
        toggle = NS.Filters.ToggleComposition,
        clear = NS.Filters.ClearComposition,
        selected = NS.Filters.SelectedComposition,
    })
    return y - SELECT_ROW_H
end

local function buildLeaderRow(f, body, y)
    checkRow(f, body, "experiencedLeader", L.EXPERIENCED_LEADER, y, L.LEADER_TOOLTIP)
    return y - ROW_H
end

local function buildAgeRow(f, body, y)
    local _, text = checkRow(f, body, "maxAgeEnabled", L.MAX_AGE, y, L.MAX_AGE_TOOLTIP)
    f.ageBox = numberBox(body, text, 3, "maxAge", function(n)
        if not NS.Filters.IsWholeInRange(n, NS.Filters.MAX_AGE) then return false end
        NS.Filters.Set("maxAge", n)
        return true
    end, L.AGE_BOX_TOOLTIP)
    local minutes = body:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
    minutes:SetPoint("LEFT", f.ageBox, "RIGHT", 6, 0)
    minutes:SetText(L.MINUTES)
    return y - ROW_H
end

-- ── presets ─────────────────────────────────────────────────────────────────────────────────────

local function isSelectedPreset(name) return name == NS.Presets.GetSelected() end

local presetRows = {}

-- Row `i` of the menu, refilled: Refresh runs on every season event, so it allocates no row twice.
local function presetRow(i, value, text)
    local row = presetRows[i] or {}
    presetRows[i] = row
    row.value, row.label = value, text
end

-- The library's single-select menu, its rows refilled on every Refresh: a preset saved or deleted on
-- another character shows here. An empty list reads as one row that picks nothing.
local function syncPresets(dd)
    local names = NS.Presets.List()
    for i, name in ipairs(names) do presetRow(i, name, name) end
    if #names == 0 then presetRow(1, NO_PRESET, L.PRESET_EMPTY) end
    for i = math.max(#names, 1) + 1, #presetRows do presetRows[i] = nil end
    dd:SetOptions(presetRows)
    local selected = NS.Presets.GetSelected()
    dd:SetValue(selected, selected or L.PRESET_NONE)
end

local function flatPresets(dd)
    dd.onSelect = function(name)
        if name ~= NO_PRESET then Panel.SelectPreset(name) end
        syncPresets(dd)
    end
    dd.RefreshPresets = syncPresets
    syncPresets(dd)
    tooltip(dd, L.PRESETS, L.PRESETS_TOOLTIP)
end

local function presetMenu(_, root)
    local names = NS.Presets.List()
    if #names == 0 then
        root:CreateTitle(L.PRESET_EMPTY)
        return
    end
    for _, name in ipairs(names) do
        root:CreateRadio(name, isSelectedPreset, Panel.SelectPreset, name)
    end
end

local function stockPresets(dd)
    dd:SetDefaultText(L.PRESET_NONE)
    dd:SetupMenu(presetMenu)
    dd.RefreshPresets = dd.GenerateMenu
    menuTooltip(dd, L.PRESETS, L.PRESETS_TOOLTIP)
end

local function saveAs(name)
    name = trim(name)
    if not NS.Presets.Save(name) then
        NS.Print(L.PRESET_BAD_NAME)
        return
    end
    NS.Print(L.PRESET_SAVED:format(name))
    Panel.Refresh()
end

local function deletePreset(name)
    NS.Presets.Delete(name)
    NS.Print(L.PRESET_DELETED:format(name))
    Panel.Refresh()
end

local function popupBox(popup) return popup and (popup.EditBox or popup.editBox) end

local function definePopups()
    StaticPopupDialogs[POPUP_SAVE_AS] = {
        text = L.PRESET_SAVE_AS_PROMPT, button1 = L.SAVE, button2 = L.CANCEL,
        hasEditBox = true, maxLetters = 32, timeout = 0, whileDead = true, hideOnEscape = true,
        preferredIndex = 3,
        OnAccept = function(popup)
            local box = popupBox(popup)
            if box and not stoodDown() then saveAs(box:GetText()) end
        end,
        EditBoxOnEnterPressed = function(box)
            if not stoodDown() then saveAs(box:GetText()) end
            StaticPopup_Hide(POPUP_SAVE_AS)
        end,
        EditBoxOnEscapePressed = function() StaticPopup_Hide(POPUP_SAVE_AS) end,
        OnHide = NS.RestorePopupStrata,   -- puts back a lift over the panel (core/Popup.lua)
    }
    StaticPopupDialogs[POPUP_DELETE] = {
        text = L.PRESET_DELETE_CONFIRM, button1 = YES, button2 = NO,
        timeout = 0, whileDead = true, hideOnEscape = true, preferredIndex = 3,
        OnAccept = function(_, name)
            if name and not stoodDown() then deletePreset(name) end
        end,
        OnHide = NS.RestorePopupStrata,
    }
end

-- One row (owner requirement): Save / Save as / Delete at one width that fits their text,
-- right-aligned; the dropdown takes the rest of the row, from the body's left edge to Save.
-- One row, set apart by ACTION_GAP above as below (owner request); the three buttons are as tall as
-- the dropdown beside them.
local function buildPresetRow(f, body, y)
    y = y - ACTION_GAP
    f.saveButton = button(body, L.SAVE, L.SAVE_TOOLTIP, function()
        local name = NS.Presets.GetSelected()
        if name then saveAs(name) end
    end)
    f.saveAsButton = button(body, L.SAVE_AS, L.SAVE_AS_TOOLTIP, function() NS.ShowPopup(POPUP_SAVE_AS) end)
    f.deleteButton = button(body, L.DELETE, L.DELETE_TOOLTIP, function()
        local name = NS.Presets.GetSelected()
        if name then NS.ShowPopup(POPUP_DELETE, name, nil, name) end
    end)
    local row = { f.saveButton, f.saveAsButton, f.deleteButton }
    sameWidth(row, PRESET_BUTTON_MIN_W)
    rightAligned(row, y)
    local flat = flatDropdown(body, SELECT_W)
    local dd = flat or stockDropdown(body)
    dd:SetPoint("TOPLEFT", 4, y)
    dd:SetPoint("RIGHT", f.saveButton, "LEFT", -BUTTON_GAP, 0)
    if flat then flatPresets(dd) else stockPresets(dd) end
    f.presetDropdown = dd
    local h = dd:GetHeight()
    h = (type(h) == "number" and h > 0) and h or DROPDOWN_H
    for _, b in ipairs(row) do b:SetHeight(h) end
    return y - BUTTON_ROW_H
end

-- ── apply / clear / copy box ────────────────────────────────────────────────────────────────────

-- Blizzard's Group Finder search box refuses SetText from addon code (securityDisableSetText), so
-- the range can never be written into it. Only keyboard focus is moved there, from the copy box's
-- Enter, so the player's own Ctrl+V and Enter fill it and search. Guarded: a client that refuses
-- the focus change leaves focus where it was.
local function focusSearchBox()
    local panel = LFGListFrame and LFGListFrame.SearchPanel
    local box = panel and panel.SearchBox
    if box and box.SetFocus and box:IsVisible() then pcall(box.SetFocus, box) end
end

local function reportResult(...)
    NS.Apply.Report(...)
    return (...)
end

-- The copy box (N-N) and its label, right-aligned at the end of the action row. A font string takes
-- no mouse, so a frame over the label carries the label's tooltip.
local function buildCopyBox(f, body, y)
    local box = CreateFrame("EditBox", nil, body, "InputBoxTemplate")
    box:SetSize(56, 20)
    box:SetJustifyH("CENTER")
    box:SetPoint("TOPRIGHT", 0, y - 1)
    box:SetAutoFocus(false)
    box:SetScript("OnEditFocusGained", function(self) self:HighlightText() end)
    box:SetScript("OnTextChanged", function(self, userInput)
        if not userInput then return end
        self:SetText(rangeText())
        self:HighlightText()
    end)
    box:SetScript("OnEnterPressed", function(self)
        self:ClearFocus()
        if not stoodDown() then focusSearchBox() end
    end)
    box:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    tooltip(box, L.COPY_SEARCH, L.COPY_SEARCH_TOOLTIP)
    f.rangeBox = box
    local fs = body:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
    fs:SetPoint("RIGHT", box, "LEFT", -INPUT_GAP, 0)
    fs:SetText(L.COPY_SEARCH)
    f.copyLabel = fs
    local hover = CreateFrame("Frame", nil, body)
    hover:SetAllPoints(fs)
    hover:EnableMouse(true)
    tooltip(hover, L.COPY_SEARCH, L.COPY_SEARCH_TOOLTIP)
    f.copyLabelHover = hover
end

-- The copy box only means something while dungeons are targeted by key level: with "Untimed
-- dungeons at key level" off, the box and its label are dimmed and the box disabled (owner request).
-- Their tooltips still show.
local function setCopyEnabled(f, on)
    setLocked(f.rangeBox, not on)
    dimText(f.copyLabel, not on, "text.body")
end

-- Apply leaves keyboard focus alone: taking it into the copy box held the keyboard (movement, chat)
-- until the player clicked away (owner request). Clicking the copy box selects its text; then
-- Ctrl+C, Enter (focus jumps to the search box), Ctrl+V, Enter. While the panel shows alone (test
-- mode) both are disabled, since both act on PGF's dialog, and their tooltips, which a disabled button
-- still draws (SetMotionScriptsWhileDisabled), say so.
local function buildActionRow(f, body, y)
    y = y - ACTION_GAP
    f.applyButton = button(body, L.APPLY, function()
        return f.alone and L.TEST_MODE_APPLY_TOOLTIP or L.APPLY_TOOLTIP
    end, function()
        reportResult(NS.Apply.Run{ search = true })
        Panel.Refresh()
    end)
    f.clearButton = button(body, L.CLEAR, function()
        return f.alone and L.TEST_MODE_CLEAR_TOOLTIP or L.CLEAR_TOOLTIP
    end, function()
        NS.Apply.Report(NS.Apply.Clear())
        Panel.Refresh()
    end)
    f.applyButton:SetMotionScriptsWhileDisabled(true)
    f.clearButton:SetMotionScriptsWhileDisabled(true)
    sameWidth({ f.applyButton, f.clearButton }, ACTION_W)
    f.applyButton:SetPoint("TOPLEFT", 4, y)
    f.clearButton:SetPoint("LEFT", f.applyButton, "RIGHT", BUTTON_GAP, 0)
    buildCopyBox(f, body, y)
    return y - BUTTON_ROW_H
end

-- ── layout and collapse ─────────────────────────────────────────────────────────────────────────

-- Collapsed, the panel shows only its title strip: the skin's title band and its marks.
-- Ka0s Default's title band, for a facade that names none (the degraded one, without the library).
local HEADER_H    = 30
-- The title-bar marks (LibKa0s#86; standalone-windows, *Title-bar controls*, v2.113.0): the strip
-- W.HeaderButtons builds (core/WidgetsSetup.lua's NS.HeaderButtons), right-aligned, left to right
-- the collapse toggle (the panel's one extra) · settings, and no close. One size, pitch and paint
-- path, NS.HEADER's: an 18px slot holding 12px art, PAD (6) in from the band's right end and GAP (6)
-- apart. The degraded strip (no library) is the toggle alone, wearing its glyph.
local MARK           = NS.HEADER
local GLYPH_COLLAPSE = "-"
local GLYPH_EXPAND   = "+"
-- The title's room past the marks: S.Header's gap between a control and the title.
local TITLE_GAP      = 4

-- The collapse toggle follows the stored state on every layout, because a profile switch changes
-- the state without a click: expanded it shows the collapse chevron (up) and says *Collapse*,
-- collapsed the expand chevron (down) and *Expand* (PGF's convention, UI/Dialog.lua
-- MaximizeMinimize). Written on a change only: every Refresh lands here.
local function syncCollapseMark(f, collapsed)
    local b = f.collapseMark
    if not b or b.collapsed == collapsed then return end
    b.collapsed = collapsed
    b.__words = collapsed and L.PANEL_EXPAND_TIP or L.PANEL_COLLAPSE_TIP
    b.__tip = b.__words
    local setArt = rawget(b, "SetArt")   -- a member WidgetsHeader 3 sets on its own marks only
    if type(setArt) == "function" then
        -- The library owns a mark's art: SetArt records it (GetArt) and keeps the crop and fit.
        setArt(b, collapsed and "chevron-down" or "chevron-up")   -- RV124A-PGFE, headersetart
    elseif b.icon then
        b.icon:SetTexture(NS.Icon(collapsed and "chevron-down" or "chevron-up"))
    elseif b.label then
        b.label:SetText(collapsed and GLYPH_EXPAND or GLYPH_COLLAPSE)
    end
end

-- The title band's inset and height, read off the band frame itself, S.Band(f) (LibKa0s
-- SkinPaintExtras 17, R5-PG1): Shell lays it on every paint `win.borderSize` in from a flat edge,
-- else 1, `title.height` high, and flush and 25px high while EllesmereUI paints this owner. The
-- library is the one place that geometry is worked out. Read live, so a switch moves what sits on
-- it. Without the library there is no band frame, and the band is Ka0s Default's: 1 in, HEADER_H.
local function bandRect(f)
    local band = f.band
    if band then
        local _, _, _, x = band:GetPoint(1)
        local h = band:GetHeight()
        if type(x) == "number" and type(h) == "number" and h > 0 then return x, h end
    end
    return 1, HEADER_H
end

-- The collapsed height: the band plus the edge above and below it, inset + h + inset (a switch to a
-- skin with another band refolds). Shell lays the band `inset` down and draws the edge inside the
-- frame, so the band's height alone ran the band `inset` px past the bottom edge (R5-PG2, images 59
-- to 61: a strip below the border in every skin). EllesmereUI's bar is flush: 0 + 25 + 0.
local function collapsedHeight(f)
    local inset, h = bandRect(f)
    return inset + h + inset
end

-- The header's click band: the title band's depth, capped at the body's top so a click in the
-- body's top gap never collapses the panel (a band deeper than BODY_TOP would reach into it).
local function headerClickHeight(inset, h)
    return math.min(inset + h, -BODY_TOP)
end

-- The header's click band covers the band up to the marks. With the library the marks and the title
-- are S.Header's (paint), which places them again on every switch; without it there is no band
-- frame, so each mark is put on Ka0s Default's band middle here, RIGHT at y = the band's middle, at
-- the offset the strip recorded, as S.Header would. Anchored only when the band moved: every
-- Refresh lands here.
local function placeHeader(f)
    local hb = f.headerButtons
    if not hb then return end
    local inset, h = bandRect(f)
    if f.placedInset == inset and f.placedBand == h then return end
    f.placedInset, f.placedBand = inset, h
    if not f.band then
        for _, e in ipairs(hb.right) do
            e.frame:ClearAllPoints()
            e.frame:SetPoint("RIGHT", f, "TOPRIGHT", -(inset + e.x), -(inset + h / 2))
        end
    end
    local hc = f.headerClick
    if not hc then return end
    hc:ClearAllPoints()
    hc:SetPoint("TOPLEFT", f, "TOPLEFT", 0, 0)
    hc:SetPoint("TOPRIGHT", f, "TOPRIGHT", -(inset + f.marksReach), 0)
    hc:SetHeight(headerClickHeight(inset, h))
end

local function applyLayout(f)
    local collapsed = NS.addon.db.profile.panelCollapsed == true
    local ok, missing = NS.Bridge.Check()
    f:SetHeight(collapsed and collapsedHeight(f) or f.expandedHeight)
    placeHeader(f)
    syncArrows(f)
    syncCollapseMark(f, collapsed)
    f.body:SetShown(ok and not collapsed)
    f.unsupported:SetShown(not ok and not collapsed)
    if not ok then f.unsupported:SetText(L.PGF_UNSUPPORTED:format(missing)) end
    f.applyButton:SetEnabled(ok and NS.Filters.IsActive() and not f.alone)
    f.clearButton:SetEnabled(not f.alone)
end

local function setCollapsed(on)
    if not Panel.frame then return end
    if not stoodDown() then NS.addon.db.profile.panelCollapsed = on and true or false end
    if on then NS.CloseMenu() end   -- the menu is a shared popup: hiding its row does not reach it
    applyLayout(Panel.frame)
end

-- The collapse toggle's click, and the header strip's: nothing while stood down.
local function toggleCollapsed()
    if stoodDown() then return end
    setCollapsed(NS.addon.db.profile.panelCollapsed ~= true)
    if PlaySound and SOUNDKIT then PlaySound(SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON) end
end

-- The toggle's tooltip says nothing while the addon is stood down, as every other panel tooltip:
-- its words are put back on `__tip`, which the strip reads on each hover, only while standing up.
local function guardTip(b)
    local enter = b:GetScript("OnEnter")
    b:SetScript("OnEnter", function(self, ...)
        self.__tip = (not stoodDown()) and self.__words or nil
        if enter then return enter(self, ...) end
    end)
end

-- The title-bar marks through the strip (LibKa0s#86): the collapse toggle, then settings, and no
-- close. The template's close would hide the panel under a dialog that stays open, so it is hidden
-- and the strip builds none (`close = false`). The settings mark opens this addon's settings through
-- the opener the launcher registered (`settings` nil); PGF's dialog is FULLSCREEN, over the HIGH
-- settings window, so it is hidden first (`hideOnSettings`), and the docked panel, its child, with
-- it. `place = false`: S.Header (paint) places the marks on the band from the recorded offsets, and
-- placeHeader without the library. Each mark's color is the strip's: `icon.tint` at rest, `text.link`
-- under the pointer, through the owner's facade, recorded, so a switch repaints it.
local function buildMarks(f, dialog)
    if f.CloseButton then f.CloseButton:Hide() end
    local hb = NS.HeaderButtons(f, {
        frame = f, place = false, close = false, hideOnSettings = dialog,
        settingsTip = L.PANEL_SETTINGS_TIP,
        extras = { { key = "collapse", icon = "chevron-up", glyph = GLYPH_COLLAPSE,
            tip = L.PANEL_COLLAPSE_TIP, onClick = toggleCollapsed } },
    })
    f.collapseMark, f.settingsMark = hb.extras.collapse, hb.settings
    if f.collapseMark then guardTip(f.collapseMark) end
    local reach = 0
    for _, e in ipairs(hb.right) do reach = math.max(reach, e.x + MARK.SIZE) end
    f.marksReach = reach
end

-- The header strip toggles too (owner request): a click anywhere on the title band does what the
-- collapse toggle does. It spans the band from the left edge to just short of the marks
-- (placeHeader), so each mark keeps its own click; the title text above it takes no mouse, so clicks
-- reach this button.
local function buildHeaderClick(f)
    local b = CreateFrame("Button", nil, f)
    b:SetPoint("TOPLEFT", f, "TOPLEFT", 0, 0)
    b:SetPoint("TOPRIGHT", f, "TOPRIGHT", -(1 + f.marksReach), 0)
    b:SetHeight(headerClickHeight(1, HEADER_H))
    b:RegisterForClicks("LeftButtonUp")
    b:SetScript("OnClick", toggleCollapsed)
    f.headerClick = b
end

local BUILDERS = { buildActiveRow, buildKeyRow, buildRegionRow, buildPlaystyleRow, buildCompositionRow, buildLeaderRow,
    buildAgeRow, buildPresetRow, buildActionRow }

-- PortraitFrameTemplateMinimizable starts its TitleContainer 58px in from the left (room for the
-- portrait, hidden here) but only 24px in from the right (Blizzard SharedUIPanelTemplates.xml), so
-- the title sat ~17px right of center. Re-anchored the same distance in on both sides (titleInset):
-- TITLE_INSET, or the marks' reach plus TITLE_GAP where that is more, even on the whole header and
-- clear of the marks.
--
-- The template also anchors TitleText TOP 5px down that 20px container, which left the text about
-- 4px above the arrow on the 30px band (R5-PG1, images 42 and 43). So the container takes Ka0s
-- Default's band (1px down, HEADER_H high) and the text LEFT and RIGHT on it, which is its vertical
-- middle: the degraded install's header. With the library, S.Header (paint) then anchors the text to
-- the band frame itself by `title.align`, in every skin, a LEFT title TITLE_INSET in.
local TITLE_INSET = 24

local function titleInset(f) return math.max(TITLE_INSET, f.marksReach + TITLE_GAP) end

local function centerTitle(f)
    local tc = f.TitleContainer
    if type(tc) ~= "table" or not tc.ClearAllPoints then return end
    local inset = titleInset(f)
    tc:ClearAllPoints()
    tc:SetPoint("TOPLEFT", f, "TOPLEFT", inset, -1)
    tc:SetPoint("TOPRIGHT", f, "TOPRIGHT", -inset, -1)
    tc:SetHeight(HEADER_H)
    local title = tc.TitleText
    if type(title) ~= "table" or not title.ClearAllPoints then return end
    title:ClearAllPoints()
    title:SetPoint("LEFT", tc, "LEFT", 0, 0)
    title:SetPoint("RIGHT", tc, "RIGHT", 0, 0)
end

-- A host-matched surface (frame-layering-§1): the panel takes PGF's dialog strata by reading it,
-- so a PGF release that moves its dialog takes the panel along; a dialog that cannot say leaves it
-- inheriting, as a child does. Its level is the dialog's + LEVEL.ABOVE_HOST, set before any of the
-- panel's own frames are built, so they are born in the band core/Constants.lua names.
local function layerWithDialog(f, dialog)
    local strata = type(dialog.GetFrameStrata) == "function" and dialog:GetFrameStrata()
    if type(strata) == "string" then f:SetFrameStrata(strata) end
    local dialogLevel = type(dialog.GetFrameLevel) == "function" and dialog:GetFrameLevel()
    if type(dialogLevel) == "number" then f:SetFrameLevel(dialogLevel + LEVEL.ABOVE_HOST) end
end

-- ── the paint ───────────────────────────────────────────────────────────────────────────────────

-- Every font string of `frame`, the role each takes: the dimmed notes `disabled`, the copy label its
-- face only (`body` or dimmed, dimText's), every other label and the readout `body`. Bare S.Text, never
-- `{ panel = true }`: the panel is a window, so it keeps the skin under Ignore settings panel (D-01).
local function paintTexts(S, f, frame)
    for _, r in ipairs({ frame:GetRegions() }) do
        if type(r) == "table" and r.IsObjectType and r:IsObjectType("FontString") then
            if r == f.copyLabel then S.Font(r)
            elseif r == f.unsupported or r == f.regionsUnsupported then S.Text(r, "disabled")
            else S.Text(r, "body") end
        end
    end
end

-- The panel through the owner's facade, once, at build: each call is recorded, so the library replays
-- it on every later switch (and hands it to EllesmereUI's facade under the eui source). The template's
-- border, its Bg and the title streaks fade under the skin's window (`stock` is the list of template
-- art to fade, under every skin); the template's title takes the title role. The title-bar marks are
-- the strip's (buildMarks), which painted them as it built them: no box under them, one paint path
-- with every Ka0s window's marks (LibKa0s#86). The panel's own SetScript calls all ran in the
-- builders, before any primitive hooked a script.
local function paint(f)
    local S = NS.Skin
    S.Shell(f, { stock = { f.Bg, f.TopTileStreaks } })
    local title = type(f.TitleContainer) == "table" and f.TitleContainer.TitleText
    if title then S.Text(title, "title") end
    -- The header on the band (R5-PG1): S.Band is the band Shell lays, as a frame (nil without the
    -- library); S.Header anchors the title by `title.align` and the marks RIGHT at the offsets the
    -- strip recorded, both at y 0 on the band, so both sit on its middle. Recorded, so every switch
    -- lays and places them again.
    f.band = S.Band(f)
    S.Header(f, { title = title or nil, inset = TITLE_INSET, right = f.headerButtons.right })
    S.Checkbox(f.activeCheck, { borderInset = CHECK_INSET })
    for _, cb in pairs(f.checks) do S.Checkbox(cb, { borderInset = CHECK_INSET }) end
    for _, box in ipairs({ f.levelBox, f.ageBox, f.rangeBox }) do S.EditBox(box) end
    for _, b in ipairs({ f.saveButton, f.saveAsButton, f.deleteButton, f.applyButton, f.clearButton }) do
        S.Button(b)
    end
    paintTexts(S, f, f)
    paintTexts(S, f, f.body)
end

-- DOCKED: flush under the dialog, its child, so it shows and hides with it, at the dialog's width
-- and effective scale; a flat window sits on its rect, in the dialog's strata and level band.
-- ALONE (test mode): UIParent's child, centered, at STRATA.ALONE so the skin picker (DIALOG)
-- previewing on it stays in front, and otherwise exactly the docked panel (R7-PG2, smoke round 7
-- images 71 to 74): the same title, header, paint and rows, at the docked width and scale. The width
-- is the one it last showed docked at, else the dungeon panel's (Bridge.DockedWidth), else
-- DOCKED_W; never the hidden dialog's GetWidth, which is PGF's template 300 until the dialog shows
-- the dungeon panel, and the rows, built for 420, overlapped at it. The scale is the dialog's
-- effective scale over UIParent's (the dialog is a PVEFrame child), read live: a hidden frame still
-- answers it. The skin's paint is all anchored to the frame (S.Shell's bands, S.Band, S.Header), so it
-- moves with it; Panel.UpdateVisibility refreshes the layout after every switch.
local DOCKED_W = 420   -- PGF UI/DungeonPanel.lua:110, when the bridge cannot say
local function dock(f, dialog)
    f:SetParent(dialog)
    layerWithDialog(f, dialog)
    f:SetScale(1)
    f:ClearAllPoints()
    f:SetPoint("TOPLEFT", dialog, "BOTTOMLEFT", 0, 0)
    f:SetPoint("TOPRIGHT", dialog, "BOTTOMRIGHT", 0, 0)
    f.alone = false
end

local function positive(n) return type(n) == "number" and n > 0 and n or nil end

local function effectiveScale(frame)
    return frame and type(frame.GetEffectiveScale) == "function" and positive(frame:GetEffectiveScale())
end

-- The dialog's effective scale over UIParent's: the scale the docked panel drew at.
local function dockedScale(dialog)
    local d, ui = effectiveScale(dialog), effectiveScale(UIParent)
    return (d and ui) and d / ui or 1
end

local function standAlone(f, dialog)
    f:SetParent(UIParent)
    f:SetFrameStrata(STRATA.ALONE)
    f:SetScale(dockedScale(dialog))
    f:ClearAllPoints()
    f:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
    f:SetWidth(f.dockedWidth or NS.Bridge.DockedWidth() or DOCKED_W)
    f.alone = true
end

local function buildFrame(dialog)
    local f = CreateFrame("Frame", FRAME_NAME, dialog, "PortraitFrameTemplateMinimizable")
    layerWithDialog(f, dialog)
    f:SetBorder(BORDER_LAYOUT)
    f:SetPortraitShown(false)
    f:SetTitle(L.PANEL_TITLE)
    f:EnableMouse(true)
    dock(f, dialog)
    f.checks = {}
    local body = CreateFrame("Frame", nil, f)
    body:SetPoint("TOPLEFT", 12, BODY_TOP)
    body:SetPoint("BOTTOMRIGHT", -10, 8)
    f.body = body
    local y = 0
    for _, build in ipairs(BUILDERS) do y = build(f, body, y) end
    f.expandedHeight = -BODY_TOP - y + BODY_BOTTOM
    f.dropdowns = { f.regionSelect, f.playstyleSelect, f.compositionSelect, f.presetDropdown }
    f.unsupported = label(f, "", 14, BODY_TOP, "GameFontDisable")
    f:HookScript("OnHide", function() NS.CloseMenu() end)
    buildMarks(f, dialog)
    centerTitle(f)
    buildHeaderClick(f)
    paint(f)
    return f
end

-- A skin change (the library fires it after the repaint): the panel is refreshed, which re-writes the
-- colors read from tokens and refolds a collapsed panel to the new title band. Nothing while stood
-- down; the stand-up's UpdateVisibility refreshes.
local function onLooksChanged()
    if not Panel.frame or stoodDown() then return end
    Panel.Refresh()
end

-- ── public surface ──────────────────────────────────────────────────────────────────────────────

--- Build the panel under PGF's dialog. Idempotent.
--- @return table|nil frame  nil when PGF's dialog is absent
function Panel.Create()
    if Panel.frame then return Panel.frame end
    local dialog = NS.Bridge.GetDialog()
    if not dialog then return nil end
    definePopups()
    -- The skin's listener goes in with the panel (no panel, nothing to follow before it).
    NS.Skin.OnLooksChanged(onLooksChanged)
    Panel.frame = buildFrame(dialog)
    Panel.frame:Hide()   -- UpdateVisibility shows it
    Panel.Refresh()
    return Panel.frame
end

--- Re-read the filter options into every widget and rebuild the readout. With Smart on, the key
--- level is recomputed first.
function Panel.Refresh()
    local f = Panel.frame
    if not f then return end
    applySmart()
    local filters = NS.Filters.Get()
    for key, cb in pairs(f.checks) do cb:SetChecked(filters[key] and true or false) end
    f.activeCheck:SetChecked(NS.Filters.IsActive())
    f.levelBox:SetText(tostring(filters.keyLevel or ""))
    setLocked(f.levelBox, filters.smartKeyLevel == true)
    f.ageBox:SetText(tostring(filters.maxAge or ""))
    f.regionSelect.RefreshSummary()
    f.playstyleSelect.RefreshSummary()
    f.compositionSelect.RefreshSummary()
    setCopyEnabled(f, filters.keyTargeting == true)
    local selected = NS.Presets.GetSelected() ~= nil
    f.saveButton:SetEnabled(selected)
    f.deleteButton:SetEnabled(selected)
    f.presetDropdown:RefreshPresets()
    updateReadout(f)
    updateRange(f)
    applyLayout(f)
end

-- ── THE TEST MODE (R7-PG; preview-mode, skinning-§10) ──────────────────────────────────────────
--
-- Session-only: the flag lives here and never in SavedVariables. Every surface writes the schema's
-- session row `state.testMode` (settings/Schema.lua), whose set is Panel.SetTestMode, so the verb,
-- the Master controls box, the launcher entry and the skin picker's preview stay one switch. While it
-- is on and the dialog does not show the panel, the panel shows alone (standAlone) with the current
-- filters; the dialog showing it docks it as before, and the mode stays on. Refused in combat and
-- ended when combat starts: PLAYER_REGEN_DISABLED is heard on NS.addon (OnTestModeCombat,
-- events-frames-taint-§1: no private frame in an addon that embeds AceEvent), registered only while
-- the mode is on, so nothing listens in combat at rest (the performance-§12 exemption). Reset all
-- settings ends it (the row's default), and so does the stand-down.
local testMode = false

local function endOnCombat()
    if not testMode then return end
    NS.SchemaRuntime.Set("state.testMode", false)
    NS.Print(L.TEST_MODE_COMBAT_END)
end

--- PLAYER_REGEN_DISABLED on NS.addon, while the test mode is on. Reached with the mode off (after
--- the stand-down), endOnCombat returns at once.
function NS.addon.OnTestModeCombat() endOnCombat() end

local function watchCombat(on)
    if on then
        NS.SafeRegisterEvent(NS.addon, "PLAYER_REGEN_DISABLED", "OnTestModeCombat", NS.rejectedEvents)
    else
        NS.addon:UnregisterEvent("PLAYER_REGEN_DISABLED")
    end
end

--- Is the test mode on? The Test mode box, the launcher and the picker's isActive read this.
function Panel.IsTestMode() return testMode end

--- Does PGF's dialog show the panel: shown, maximized, on the Dungeons category (its active panel
--- is the dungeon panel), the addon standing up?
local function dialogShowsPanel()
    return not stoodDown() and NS.Bridge.IsDialogShown() and NS.Bridge.IsDungeonCategory()
        and NS.Bridge.IsDungeonPanelActive()
end

--- Is the panel on screen, or is the dialog showing it (built on its next visibility pass)? The
--- picker's isShown: a panel the dialog shows needs no test mode under the picker.
function Panel.IsShown()
    if dialogShowsPanel() then return true end
    return Panel.frame ~= nil and Panel.frame:IsShown() == true
end

--- Turn the test mode on or off. Answers true, or false and the line saying why it is refused
--- (stood down, in combat, or no PGF dialog to build the panel from). Reached through the schema
--- seam's `state.testMode` row, never called by a surface directly.
function Panel.SetTestMode(on)
    on = on and true or false
    if on == testMode then return true end
    if on then
        if stoodDown() then return false, nil end
        if InCombatLockdown() then return false, L.TEST_MODE_COMBAT end
        if not Panel.Create() then return false, L.TEST_MODE_NO_DIALOG end
    end
    testMode = on
    watchCombat(on)
    NS.Debug("Panel", "test mode %s", on and "on" or "off")
    Panel.UpdateVisibility()
    return true
end

--- Shown docked iff the dialog shows it (dialogShowsPanel); else shown alone while the test mode is
--- on; else hidden, and docked again. The Bridge.HookDialog callback; also runs on
--- PLAYER_ENTERING_WORLD and on every test-mode change.
-- The placement decision: docked (the dialog shows the panel), alone (the test mode, the dialog not
-- showing it), or neither (hidden).
local function placement()
    local docked = dialogShowsPanel()
    local alone = not docked and testMode and not stoodDown()
    return docked, alone and true or false
end

-- Move the frame between docked and alone when the decision changed.
local function transition(f, dialog, alone)
    if alone and not f.alone then standAlone(f, dialog)
    elseif not alone and f.alone then dock(f, dialog) end
end

-- Docked and shown, the dialog's width is the panel's: kept for the panel alone (standAlone).
local function keepDockedWidth(f, dialog)
    local w = type(dialog.GetWidth) == "function" and dialog:GetWidth()
    f.dockedWidth = positive(w) or f.dockedWidth
end

local function visibilityLine(alone, want)
    if alone then return "shown alone (test mode)" end
    return want and "shown" or "hidden"
end

function Panel.UpdateVisibility()
    local docked, alone = placement()
    local want = docked or alone
    if want and not Panel.frame then Panel.Create() end
    if not Panel.frame then return end
    local f = Panel.frame
    local dialog = NS.Bridge.GetDialog()
    transition(f, dialog, alone)
    if docked then keepDockedWidth(f, dialog) end
    f:SetShown(want and true or false)
    -- Written on a change only: the dialog hook and PLAYER_ENTERING_WORLD re-run this often.
    NS.DebugChanged("panel.vis", "Panel", visibilityLine(alone, want))
    if want then Panel.Refresh() end
end

--- Load a preset into the filter options and show it as selected (the dropdown's setSelected).
function Panel.SelectPreset(name)
    if stoodDown() then return end
    if NS.Presets.Load(name) then Panel.Refresh() end
end

-- ── events, stand-down, hooks ───────────────────────────────────────────────────────────────────

local addon = NS.addon

-- Season data arrived or changed: Smart recomputes the level (the panel need not exist), then the
-- readout is rebuilt. The level box and copy box are rewritten only under Smart, so a level the
-- player is typing is not overwritten.
function addon.OnPanelSeasonData()
    if stoodDown() then return end
    NS.Filters.ApplySmartLevel()
    local f = Panel.frame
    if not f then return end
    if isSmart() then
        f.levelBox:SetText(tostring(NS.Filters.Get().keyLevel or ""))
        updateRange(f)
    end
    updateReadout(f)
end

-- A loading screen re-arms the season-data request, so one lost on the way recovers here.
function addon.OnPanelEnteringWorld()
    NS.Season.ResetRequest()
    Panel.UpdateVisibility()
end

NS.FEATURE_EVENTS[#NS.FEATURE_EVENTS + 1] = { "CHALLENGE_MODE_MAPS_UPDATE", "OnPanelSeasonData" }
NS.FEATURE_EVENTS[#NS.FEATURE_EVENTS + 1] = { "CHALLENGE_MODE_COMPLETED", "OnPanelSeasonData" }
NS.FEATURE_EVENTS[#NS.FEATURE_EVENTS + 1] = { "MYTHIC_PLUS_CURRENT_AFFIX_UPDATE", "OnPanelSeasonData" }
NS.FEATURE_EVENTS[#NS.FEATURE_EVENTS + 1] = { "PLAYER_ENTERING_WORLD", "OnPanelEnteringWorld" }
NS.STAND_DOWN[#NS.STAND_DOWN + 1] = function()
    -- The tooltip handlers gate on the stand-down, so OnLeave can no longer hide a tooltip the
    -- panel showed: hide it here, when its owner is the panel or a frame inside it. The walk stops
    -- at a frame whose GetParent answers itself.
    if Panel.frame and GameTooltip and GameTooltip.GetOwner then
        local o = GameTooltip:GetOwner()
        while o and o ~= Panel.frame do
            local p = o:GetParent()
            if p == o then o = nil else o = p end
        end
        if o then GameTooltip:Hide() end
    end
    -- The test mode ends with the addon (its watch let go of), and the panel docks again.
    testMode = false
    watchCombat(false)
    if Panel.frame then
        if Panel.frame.alone then dock(Panel.frame, NS.Bridge.GetDialog()) end
        Panel.frame:Hide()
    end
    -- Re-arm the visibility line, so the stand-up's "shown" is written rather than held as a
    -- repeat. DebugForget is on the instance only (core/DebugLogSetup.lua publishes no bare name).
    NS.DebugLog.DebugForget("panel.vis")
end
NS.STAND_UP[#NS.STAND_UP + 1] = Panel.UpdateVisibility

-- Installed at FILE LOAD (hooks at load; never AceHook). The callback returns at once while stood
-- down (the stand-down already hid the panel; the stand-up re-runs UpdateVisibility). Whether the
-- hook went in is kept on Panel.dialogHooked, for Diagnostics.
Panel.dialogHooked = NS.Bridge.HookDialog(function()
    if stoodDown() then return end
    Panel.UpdateVisibility()
end)
