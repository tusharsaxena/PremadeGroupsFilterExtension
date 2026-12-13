local _, NS = ...
-- core/Constants.lua — NS.Constants.LAYERS, the one layers table (frame-layering-§5).
--
-- Every strata and frame-level write in the addon reads this table; no SetFrameStrata takes a
-- literal and no SetFrameLevel takes an absolute number. The addon's whole stack, lowest first
-- ("host" is PGF's dialog, PremadeGroupsFilterDialog, FULLSCREEN in PGF's UI/Dialog.xml today):
--
--   minimap button          MEDIUM, LibDBIcon's own level                  (library, not ours)
--   Settings canvas pages   HIGH, the Blizzard SettingsPanel; levels inside are LibKa0s-Options'
--   StaticPopups            DIALOG (Blizzard), when no panel is visible
--   debug console           DIALOG, toplevel (LibKa0s-DebugLog-1.0); its copy window FULLSCREEN
--   the attached panel      the HOST's strata, read (host-matched surface, frame-layering-§1),
--                           at host level + LEVEL.ABOVE_HOST = L
--     body, collapse mark, settings mark, header click, template, test strip   L + 1 (child default)
--     body widgets (checks, edit boxes, dropdowns, buttons, hover frame)   L + 2
--       a check's accent ring (PGFE-28, beside PGF's EllesmereUI skin)   its check + LEVEL.ACCENT_RING
--   the attached panel ALONE (test mode)   STRATA.ALONE (HIGH), under the skin picker (DIALOG)
--   PGFE StaticPopups shown while the panel is visible   STRATA.POPUP, lifted and put back
--                           (core/Popup.lua; a borrowed confirmation, T8)
--   dropdown menus          FULLSCREEN_DIALOG (Blizzard_Menu)
--   tooltips                TOOLTIP (GameTooltip)
--
-- The panel covers the Settings panel when both are open (FULLSCREEN over HIGH): it layers with
-- its host, a ratified row in docs/ARCHITECTURE.md -> Documented deviations. The debug console can
-- sit under the panel for the same reason (developer-facing; the descriptor takes no strata yet).

NS.Constants = NS.Constants or {}

NS.Constants.LAYERS = {
    STRATA = {
        -- A PGFE StaticPopup shown while the FULLSCREEN panel is visible: one strata above it, so
        -- the Save as edit box is never drawn under PGF's dialog or the panel.
        POPUP = "FULLSCREEN_DIALOG",
        -- The panel ALONE, in the test mode (R7-PG): where other Ka0s windows sit, under the skin
        -- picker (DIALOG) that previews on it and under StaticPopups. Docked again, it reads the
        -- host's strata back.
        ALONE = "HIGH",
    },
    LEVEL = {
        -- Over the host's level. A child defaults to its parent + 1, which is where PGF's own
        -- border (its NineSlice) sits; PGF's bottom border overhangs the dialog's edge, and the
        -- client drew it over the panel's title strip in no fixed order (owner screenshot). Raised
        -- clear of it, the panel always draws on top.
        ABOVE_HOST  = 5,
        -- Over its check button (modules/PanelAccent.lua): above EllesmereUI's border host, which
        -- its Checkbox lays at the button + 1, as PremadeGroupsFilter_EllesmereUI lays its own ring.
        ACCENT_RING = 3,
    },
}
