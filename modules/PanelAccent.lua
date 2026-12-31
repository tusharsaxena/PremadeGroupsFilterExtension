local _, NS = ...
-- modules/PanelAccent.lua — the accent ring and square accent mark on the panel's checkboxes, worn
-- only beside Premade Groups Filter - EllesmereUI Skin (PGFE-28, GitHub #28, owner ruling 2026-12-13).
--
-- Under the `eui` source the library hands the panel's check buttons to EllesmereUI's own Checkbox
-- (`S.Checkbox(cb, { borderInset = 4 })`, modules/Panel.lua's paint; SkinEUI 5 passes borderInset
-- through). Stock EllesmereUI draws a flat box with its border on the box and tints the client's
-- check glyph with the accent. PGF's dialog above the panel is skinned by the third-party
-- `PremadeGroupsFilter_EllesmereUI`, which goes further: a 1px accent ring around a checked box and
-- a solid 10px accent square in place of the glyph. So that the panel's boxes match the dialog's,
-- this file draws the same two things, and only while BOTH hold:
--
--   * EllesmereUI painted this owner this session (NS.SkinEUIPainted(), core/SkinSetup.lua);
--   * `PremadeGroupsFilter_EllesmereUI` is loaded (NS.Compat.IsAddOnLoaded).
--
-- Both are one-way for the session (EllesmereUI's paint comes off only at a reload, and that addon
-- is not load-on-demand), so the first time both hold the answer is latched and never asked again;
-- a session where either is false asks again on the next Refresh (each read is cheap when false).
--
-- Accent.Sync(f) runs at the end of every Panel.Refresh, which already runs after every click (the
-- filter rows' and the Enable box's OnClick write through and refresh), after every SetChecked, on each
-- show, and after the library's OnLooksChanged (a live EllesmereUI accent change reaches it as the
-- library's own looks change). So no hook on the check buttons is needed. The accent is read from
-- the owner's facade (`S.GetAccentColor()`, `text.accent`, which the provider derives from
-- EllesmereUI's accent); the mark is re-colored only when the accent moved, and re-laid only when
-- the pixel size moved (a UI scale change shows at the next Refresh).
--
-- Geometry, as the third-party skin's (its Skin.lua constants): a 24px button, the box 4px inside it
-- (16px), a 1px ring on the box's edge, a 2px gap, and a 10px square centered, snapped to whole
-- physical pixels with the box's parity so it sits centered at any UI scale.

local Accent = {}
NS.PanelAccent = Accent

local PGF_SKIN_ADDON = "PremadeGroupsFilter_EllesmereUI"
local CHECK_SIZE  = 24   -- modules/PanelRows.lua's CHECK_SIZE
local CHECK_INSET = 4    -- modules/Panel.lua's CHECK_INSET: the box's inset in the button
local RING_PX     = 1    -- the ring's thickness, in physical pixels
local MARK_GAP    = 2    -- between the ring and the square
local BOX_SIZE    = CHECK_SIZE - 2 * CHECK_INSET          -- 16
local MARK_SIZE   = BOX_SIZE - 2 * (RING_PX + MARK_GAP)   -- 10
-- The ring's frame level over its check button, from the one layers table (core/Constants.lua).
local RING_LEVEL  = NS.Constants.LAYERS.LEVEL.ACCENT_RING

local EDGES = {
    { "TOPLEFT", "TOPRIGHT", true }, { "BOTTOMLEFT", "BOTTOMRIGHT", true },
    { "TOPLEFT", "BOTTOMLEFT", false }, { "TOPRIGHT", "BOTTOMRIGHT", false },
}

local latched = false

--- Does the panel wear the accent ring and square? Latched once true (see the header).
function Accent.Active()
    if latched then return true end
    if not NS.SkinEUIPainted() then return false end
    if not NS.Compat.IsAddOnLoaded(PGF_SKIN_ADDON) then return false end
    latched = true
    return true
end

-- `n` physical pixels in `frame`'s UI units: core/CoreSetup.lua's NS.PixelSize (the library's
-- Core.PixelSize), `n` itself without it or for an answer that is not a positive number.
local function pixel(frame, n)
    local px = NS.PixelSize(frame, n)
    if type(px) == "number" and px > 0 then return px end
    return n
end

--- The size nearest `want` covering whole physical pixels with the parity of a box of `box`, so the
--- square sits centered in it; `px` is one physical pixel in UI units.
function Accent.CenteredSize(px, box, want)
    if type(px) ~= "number" or px <= 0 then return want end
    local boxPx = math.floor(box / px + 0.5)
    local markPx = math.floor(want / px + 0.5)
    if markPx % 2 ~= boxPx % 2 then markPx = markPx - 1 end
    if markPx < 1 then markPx = 1 end
    return markPx * px
end

-- The ring: four strips on a frame over the box, above EllesmereUI's border host (its level + 1).
-- Built once per check button, hidden until the box is checked.
local function ring(cb)
    if cb.markRing then return cb.markRing end
    local border = CreateFrame("Frame", nil, cb)
    border:SetPoint("TOPLEFT", CHECK_INSET, -CHECK_INSET)
    border:SetPoint("BOTTOMRIGHT", -CHECK_INSET, CHECK_INSET)
    local level = cb:GetFrameLevel()
    if type(level) == "number" then border:SetFrameLevel(level + RING_LEVEL) end
    border:Hide()
    border.edges = {}
    for i, e in ipairs(EDGES) do
        local t = border:CreateTexture(nil, "OVERLAY")
        t:SetPoint(e[1])
        t:SetPoint(e[2])
        t.isHorizontal = e[3]
        border.edges[i] = t
    end
    cb.markRing = border
    return border
end

local function layout(cb, border, px)
    if cb.accentPx == px then return end
    cb.accentPx = px
    for _, t in ipairs(border.edges) do
        if t.isHorizontal then t:SetHeight(px * RING_PX) else t:SetWidth(px * RING_PX) end
    end
    local mark = cb:GetCheckedTexture()
    if mark then
        mark:ClearAllPoints()
        mark:SetPoint("CENTER")
        local size = Accent.CenteredSize(px, BOX_SIZE, MARK_SIZE)
        mark:SetSize(size, size)
    end
end

local function paint(cb, border, r, g, b)
    local c = cb.accentColor
    if c and c[1] == r and c[2] == g and c[3] == b then return end
    cb.accentColor = { r, g, b }
    local mark = cb:GetCheckedTexture()
    if mark then
        -- EllesmereUI tinted the glyph with the accent; the square is the accent itself.
        mark:SetVertexColor(1, 1, 1, 1)
        mark:SetColorTexture(r, g, b, 1)
    end
    for _, t in ipairs(border.edges) do t:SetColorTexture(r, g, b, 1) end
end

local function syncOne(cb, r, g, b)
    if not cb then return end
    local border = ring(cb)
    layout(cb, border, pixel(cb, 1))
    paint(cb, border, r, g, b)
    border:SetShown(cb:GetChecked() and true or false)
end

--- Panel.Refresh's tail: the ring and square on every check button of `f`, while Accent.Active().
function Accent.Sync(f)
    if not f or not Accent.Active() then return end
    local S = NS.Skin
    if type(S.GetAccentColor) ~= "function" then return end
    local r, g, b = S.GetAccentColor()
    if type(r) ~= "number" then return end
    syncOne(f.activeCheck, r, g, b)
    for _, cb in pairs(f.checks) do syncOne(cb, r, g, b) end
end
