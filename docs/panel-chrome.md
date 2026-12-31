# Panel chrome — Ka0s Premade Groups Filter Extension

Spilled from [`ARCHITECTURE.md`](ARCHITECTURE.md) under its ~400-line hub rule (documentation-§3, PGE-36);
registered there in `## Documentation map` -> `### Addon-specific`.

The attached panel's title band, where its tooltips go, and how it layers with PGF's dialog.

## The title-bar marks

The panel is the one window this addon draws itself: its own frame (`PremadeGroupsFilterExtensionPanel`,
`PortraitFrameTemplateMinimizable`), docked under PGF's dialog or alone in the test mode, with its own
skinned title band. Its marks are built with `LibKa0s-Widgets-1.0`'s `W.HeaderButtons` (LibKa0s#86,
standalone-windows *Title-bar controls*, v2.113.0, adopted as AD-86-PGFE of Ka0sAddonsCommonTasks
`docs/2026-11-17-LIBKA0S_V1_105_ADOPTION/`), through the seam `NS.HeaderButtons` (`core/WidgetsSetup.lua`),
which names this addon's folder as the owner. Left to right, extras · settings · close:

- **The collapse toggle**, the panel's one extra: the `chevron-up` icon and *Collapse* while expanded,
  `chevron-down` and *Expand* while collapsed, written from the stored `profile.panelCollapsed` on every
  layout (`syncCollapseMark`, on a change only). The chevron is swapped through the mark's own `SetArt`
  (WidgetsHeader minor 3, LibKa0s v1.124.0, RV124A-PGFE), so the library's `GetArt` names the art drawn;
  an older mark without `SetArt` takes `SetTexture`, and the degraded toggle its glyph label. A click, like a click on the rest of the title band
  (`headerClick`), toggles the stored state; neither does anything while stood down, and the toggle's
  tooltip says nothing then. It replaced PGF's `MaximizeMinimizeButtonFrameTemplate` pair, whose two
  buttons on the skin's `Button` box (the skin fonts and feedback run's PG-02, ruling D-20) the strip's
  one size, pitch and paint path retire.
- **The settings mark** opens this addon's settings through the opener `core/LauncherSetup.lua`
  registered under the same name (`settings` nil). PGF's dialog is FULLSCREEN and would cover the HIGH
  settings window, so it is hidden first (`hideOnSettings`), and the docked panel, its child, with it.
  Alone in the test mode the panel is HIGH, and the settings window, toplevel, opens over it.
- **No close** (`close = false`): the template's close is hidden, because it would hide the panel under
  a dialog that stays open.

The marks are 18px with 12px art, settings 6px in from the band's right end and the toggle 6px past it
(`NS.HEADER`, the library's `W.HEADER`); `place = false`, so `S.Header` places them on the band from the
offsets the strip recorded (`placeHeader` does it on Ka0s Default's band without the library), and the
click band stops at the marks' reach. Each mark's art rests in `icon.tint` and takes `text.link` under the
pointer through the owner's `Mark` (SR-PGFE, smoke round 1 of the LibKa0s #75+ run), and shows a
one-line tooltip above it in the owner's `gtip.title`. Without the library the strip is the toggle alone,
wearing `-` or `+`, its tooltip above it by a relative point, and no settings mark (the settings panel is
the library's too). The addon builds no `DragHandle`, so the drag strip's settings mark has nothing to
turn on.

**No stock minimize mark: the chevron stays (standard v2.132.0, ruling D1, B).** standalone-windows' *The
minimize mark* puts `W.HeaderButtons`' `spec.minimize` and one `W.Fold` on every titled window, and names this
panel as the case that keeps its own collapse instead: the chevron mirrors Premade Groups Filter's own dialog,
which the panel is docked under and matches (the host-matched surface, as its strata is, *Frame layering*
below). The collapse already folds the panel to its title band and stores the state in the profile
(`profile.panelCollapsed`), and the panel stores no size or position for a fold to disturb, since it is
anchored to the dialog (or centered, session-only, in the test mode). So the M6 minimize rollout
(Ka0sAddonsCommonTasks `docs/2026-12-13-ISSUE_BATCH/M6_MINIMIZE_ROLLOUT.md`, `MIN-PGFE`) adopts nothing
here; the ruling is recorded in `ARCHITECTURE.md`'s `## Documented deviations`. The addon has no other titled
window: the LibKa0s debug console carries the stock mark from the library itself (DebugLogWindow minor 6,
LibKa0s v1.133.0, smoke DIAG-5), and its copy window is a carved-out companion.

## Tooltip placement

Every tooltip this addon places itself follows standalone-windows *Tooltip placement* through
`LibKa0s-Tooltip-1.0` (LibKa0s#92, adopted as AD-92-PGFE of Ka0sAddonsCommonTasks
`docs/2026-11-17-LIBKA0S_V1_105_ADOPTION/`). No tooltip here is anchored at the cursor or offset from a
corner of its control, and the addon's own Lua carries no `ANCHOR_*` owner but `ANCHOR_NONE` (pinned by
`tests/test_tooltips.lua`). Each element is classified once:

| Element | Class | Placement |
|---|---|---|
| Every option on the panel: a checkbox and its label, the two number boxes (key level and maximum age), the four dropdown buttons, Save, Save as..., Delete, Apply, Clear, the copy box and its label (`modules/PanelRows.lua`'s `tooltip`) | body (the panel's content is its controls; the chrome row names only the title band) | `PlaceOr(GameTooltip, control, "body", Panel.frame)` (Tooltip minor 2, LibKa0s v1.124.0, RV124A-PGFE): the library's whole body chain, `PlaceBeside` (beside the panel, right when it fits and otherwise left, top level with the control, `TIP_GAP` out), else `PlaceAttached` (above the control, flipping below at the screen top), else attached above by a relative point, remembered for `Replace`. The window group is the panel alone, docked or alone in the test mode: PGF's dialog above it is PGF's, not this addon's. Owned at `ANCHOR_NONE`, filled, shown, then placed. Leaving the control hides it through `HideFor(GameTooltip, control)`, so a tooltip another frame has taken since is left alone. The library absent: centered above the control by a relative point (`BOTTOM` on its `TOP`, 2px), never the cursor, and a plain `Hide` on leave |
| An entry of a panel dropdown's menu (the library's `W.Dropdown`, `rowTooltip`) | body, with the menu frame as its window (body rule 6) | The renderer owns the tooltip by the row at `ANCHOR_NONE` and fills it; the library's `__rowTip` places it beside the menu, once the renderer showed it owned by the row. `tests/test_tooltips.lua` drives that path end to end on the kit's fake screen, right of the menu and, with no room, left |
| The title band's marks, the collapse toggle and the settings mark (`W.HeaderButtons`) | chrome | The library's `PlaceAttached`, centered above the mark (*The title-bar marks*, above). Degraded (the library absent), the collapse toggle's tooltip is centered above it by a relative point (`core/WidgetsSetup.lua`'s `fallbackTip`), the chrome rule's shape |
| The minimap button | launcher (launcher-§7) | The library's `PlaceLauncher` (Launcher minor 11), with no addon code |

**Left as they are, out of the rule's scope** (standalone-windows, *What it does not bind*):

- **The degraded dropdowns** (the library absent): the client's `WowStyle1DropdownTemplate` buttons and
  the menu entries `Blizzard_Menu` draws. Their tooltips are placed by the client's menu code through
  `SetTooltip` (`modules/PanelRows.lua`'s `menuTooltip` only fills them): a menu the client's menu system
  draws.
- **The settings pages** (`settings/`, `LibKa0s-Options-1.0` widgets on Blizzard's Settings canvas):
  options-ui governs them.
- **The launcher's right-click menu** (`MenuUtil.CreateContextMenu`, launcher-§2) and a LibDataBroker
  display's bar: the client's menu and the display place those.
- **PGF's dialog and Blizzard's Group Finder frames**, the listings' leader and group tooltips among
  them: the client and PGF place them. This addon only adds one line, *Blocked by PGFE*, to a blocked
  leader's listing tooltip (`Blocklist.OnSearchEntryTooltip`, `modules/Blocklist.lua`, PGFE-3), and
  leaves the tooltip where it is.

## Frame layering

The strata and levels the addon chooses are named once, in `NS.Constants.LAYERS`
(`core/Constants.lua`), whose header comment is the whole stack; every `SetFrameStrata` and
`SetFrameLevel` reads it (frame-layering-§5, pinned by the `layers:` cases). The addon's tiers, lowest
first:

- **Library- and Blizzard-owned:** minimap button (LibDBIcon, MEDIUM), the Settings canvas pages
  (HIGH), StaticPopups (DIALOG), the debug console (DIALOG, toplevel) and its copy window, dropdown
  menus (FULLSCREEN_DIALOG), tooltips (TOOLTIP).
- **The attached panel, a host-matched surface:** PGF's dialog strata, read from the dialog
  (FULLSCREEN today), at the dialog's level + `LEVEL.ABOVE_HOST` = L. Inside it: body, the title-bar
  marks and header click at L+1, widgets at L+2. Alone, in the session-only test mode (R7-PG), it is
  UIParent's child at `STRATA.ALONE` (HIGH), under the skin picker (DIALOG) that previews on it;
  docked again it reads the host's strata and level back. Alone it is otherwise the docked panel
  (R7-PG2): the same header and paint, plus its marker, the library's amber test strip docked under
  the title band at L+1 with the body moved down clear of it, or the mode word leading the collapsed
  title (TS-1 of `docs/test-sim/2026-12-09/`; the panel collapses by its own chevron, not the
  library's `W.Fold`, so this word stays its own and the fold's marker of LibKa0s v1.134.0 does not
  apply, FF-3), at the docked width (the one it last showed
  docked at, else `Bridge.DockedWidth`, the dungeon panel's `GetDesiredDialogWidth`, 420) and the
  dialog's effective scale over UIParent's. Never the hidden dialog's own width: PGF's template
  `Size x=300` (`UI/Dialog.xml:7`) until the dialog shows the dungeon panel, at which the rows built
  for 420 overlapped (smoke round 7, images 71 to 74).
- **PGFE popups while the panel is visible:** every PGFE `StaticPopup_Show` goes through
  `NS.ShowPopup` (`core/Popup.lua`), which lifts the shared popup frame to `STRATA.POPUP` while the
  panel is visible, and each PGFE popup spec's `OnHide` (`NS.RestorePopupStrata`) puts back the strata
  it found.

The panel drawing over the Settings panel and the debug console is a ratified row in
[`ARCHITECTURE.md` → Documented deviations](ARCHITECTURE.md#documented-deviations).
