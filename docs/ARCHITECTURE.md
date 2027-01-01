# Architecture — Ka0s Premade Groups Filter Extension

The engineer brief and the hub of the doc set (documentation-§3). Each section summarizes and links
to its topic doc; the full register is [Documentation map](#documentation-map).

## Overview

A companion addon to **Premade Groups Filter** (PGF) that adds Mythic+ conveniences PGF does not
have: target every dungeon the player has not timed at a chosen key level (or let Smart pick the
level), filter by the leader's server region and the listing's playstyle, exclude groups that already
hold the player's spec or class-and-role, ask for an experienced leader,
cap the listing age, hide groups led by a blocked leader, and keep named presets; an *Enable the extension's filters* switch takes it all out
of PGF again. It also replaces PremadeRegions: the leader's server region is tagged on every Group
Finder row and applicant. It does **not** filter on its own: it writes PGF's dungeon checkboxes and
PGF's Advanced Filter Expression, and injects its `pgfe_*` variables (and, without PremadeRegions,
the region variables) into PGF's per-result filter environment through one `hooksecurefunc`. Apply
then clicks PGF's search button inside the hardware event.

The attached panel, the debug console and (with *Ignore settings panel* off) the settings pages wear
the LibKa0s-Skin-1.0 skin the player picks per profile on the General page's Skin tab or in the
first-run picker (`core/SkinSetup.lua`). The panel is one frame the skin paints under all nine
skins, Ka0s Default included: LibKa0s v1.81.0 retired the stock look under Ka0s Default, and with it
the panel's never-painted metal instance (the skin library follow-ups' PG-01; the deviation row in
[Documented deviations](#documented-deviations) records it). A player who wants the client's look
picks WoW Default. The panel is a window, not the settings panel, so *Ignore settings panel* leaves
it skinned. Optionally (`## OptionalDeps: EllesmereUI`), EllesmereUI is the skin source:
the library's `eui` provider paints the panel in the user's EllesmereUI theme, the way
`PremadeGroupsFilter_EllesmereUI` paints PGF's own dialog, once EllesmereUI (with its Blizzard Skin
child), its third-party skinning and this addon's Third-Party Addons entry are on: see
[`ellesmereui-seams.md`](ellesmereui-seams.md). The addon's own EllesmereUI bridge
([`superpowers/plans/2026-10-09-eui-skin.md`](superpowers/plans/2026-10-09-eui-skin.md)) was
retired by the skinning rollout (2026-10-29).

Built to the Ka0s WoW Addon Standard: Ace3, vendored `LibKa0s` (its version is the
provenance line in `CLAUDE.md`; one setup file per adopted major), schema-driven master settings, the launcher, one stand-down latch, headless tests and
luacheck. Retail only (`## Interface: 120107`). The design is
[`superpowers/specs/2026-10-09-m-plus-v0.1-design.md`](superpowers/specs/2026-10-09-m-plus-v0.1-design.md)
and the build plan
[`superpowers/plans/2026-10-09-m-plus-v0.1.md`](superpowers/plans/2026-10-09-m-plus-v0.1.md).

**State at v2.3.0.** Every module the plan names is built and covered by the headless suite: the
realm map and region lookup, season data and targeting, the expression compiler, the per-character
filter options and presets, the PGF bridge and env hook, Apply/Clear with the `apply` and `clear`
verbs, the attached panel, and the region tags on Group Finder rows (`modules/RegionTags.lua`). What
the suite cannot see (real frames, PGF's real dialog, the
Group Finder) is the in-game list in [`smoke-tests.md`](smoke-tests.md). Added in 2.1.0: the leader
blocklist (`modules/Blocklist.lua`, `settings/Blocklist.lua`, PGFE-3), presets that
also keep PGF's own Dungeons settings (PGFE-27), the checkbox accent beside PGF's EllesmereUI skin
(`modules/PanelAccent.lua`, PGFE-28) and the window fade (General > Window, LibKa0s#98).

## Contracts later tasks build on

The exact names later work must use (the stand-down accessor `NS.IsStoodDown()`, the test factories, mock fields, the slash registry, `NS.FEATURE_EVENTS` and `NS.STAND_DOWN` / `NS.STAND_UP`) are in [`testing.md` → Contracts later tasks build on](testing.md#contracts-later-tasks-build-on).

## Module Map

Single modular layout (`core/ defaults/ locales/ modules/ settings/`). Load order is the TOC's:
libraries → `locales/enUS.lua` → the `core/` setup files (the skin seam `core/SkinSetup.lua` right under `core/CoreSetup.lua`) → `core/PGFBridge.lua` → `defaults/` →
`modules/` → `settings/`, with every addon file's TOC line annotated. Full per-file
table and the load-order reasoning: [`module-map.md`](module-map.md).

All features serve Retail; the addon is Retail-only by owner decision. Its core does not exist on
WoW Forever: Premade Groups Filter, the addon it extends, and the Mythic+ Group Finder it filters
are Retail-only, so no feature carries a per-client declaration (clients-§2, clients-§4).

`LibKa0s` majors wired, one setup file each: Core (`core/CoreSetup.lua`), Skin (`core/SkinSetup.lua`), Media
(`core/MediaSetup.lua`), Compat (`core/Compat.lua`), Env (`core/EnvSetup.lua`), DebugLog
(`core/DebugLogSetup.lua`), Launcher (`core/LauncherSetup.lua`), Lifecycle
(`core/LifecycleSetup.lua`), Schema (`settings/SchemaSetup.lua`), Options
(`settings/OptionsSetup.lua`), Slash (`settings/Slash.lua`), Widgets (`core/WidgetsSetup.lua`). Tooltip has
no setup file: `modules/PanelRows.lua` resolves it at call time for the panel's tooltips. Vendored and
not wired: Bus, Callout, Charts, Export, Feed, Glow, IconBrowser, Item, Perf (the
performance-§12 exemption), Pool, Role, Sim, Stepper (no setup file; DebugLog's stepped report fill,
`stepReports = true`, reaches it), Toast, TooltipBlock, Verdict, WaypointArrow. ForeverDB and Recipes
are not in the payload: `LibKa0s forever: no.` leaves out the files `LibKa0sForever.xml` lists. Ace3, LibSharedMedia, LibDataBroker and LibDBIcon are vendored under `libs/` too
(`DEPENDENCIES.md`).

Icon art (skinning-§11, LibKa0s v1.138.0, IR-R-PremadeGroupsFilterExtension): the addon draws no game
icon art, so it has no icon crop site and no zoom setting. What it draws is exempt: the Media catalog
glyphs (the panel's chevrons, `NS.Icon`, and the library-absent `S.MarkText` stub), the addon's own
logo (launcher and landing page) and WHITE8X8 swatches (the panel accent).

The feature modules, one purpose each:

| Unit | File | Purpose |
|---|---|---|
| PGF bridge | `core/PGFBridge.lua` | The only file that touches PGF internals (see [`pgf-seams.md`](pgf-seams.md)) |
| Skin seam | `core/SkinSetup.lua` | The LibKa0s-Skin-1.0 owner (the folder), `NS.DEFAULT_SKIN` (`Skin:DefaultSkin()` read once at file load, skinning-§2: the skin `skin.skin` defaults to and the read before AceDB answers, Ka0s Default on Retail and without the library; `defaults/Profile.lua` names it, never the literal), the `skin.*` write seam, the first-run skin picker, and EllesmereUI as the library's `eui` provider reports it (see [`ellesmereui-seams.md`](ellesmereui-seams.md)). The picker's `spec.preview` is the test mode (mode `test`, R7-PG): `enter` and `exit` write `state.testMode` through the schema seam, `isActive` is `NS.Panel.IsTestMode`, `isShown` is `NS.Panel.IsShown` (on screen, or shown by PGF's dialog). So `/pgfe skin` with the panel hidden turns test mode on, the eye toggles it, and every close puts it back; with PGF's dialog open nothing changes. No `onPreview`. Until R7-PG this was the standard's documented no-preview addon (R6-PV) |
| Realm data | `defaults/Realms.lua` | `NS.RealmLists`: realm display names per portal and region bucket ([`realm-map-maintenance.md`](realm-map-maintenance.md)) |
| Regions | `modules/Regions.lua` | Portal detection, realm normalization, leader name → region key |
| Season | `modules/Season.lua` | Current-season dungeons: cmID, name, short keyword, best timed level |
| Targeting | `modules/Targeting.lua` | Pure: dungeons whose best timed level is below N; the Smart level (lowest best timed + 1); the `N-N` range text |
| Expression | `modules/Expression.lua` | Pure: options → clauses → the marked block; merge and strip |
| Filters | `modules/Filters.lua` | The live `char.filters` table, the multi-select toggles (all ticked = Any), validation, the clause options, the Smart level write |
| Presets | `modules/Presets.lua` | Named snapshots in `global.presets` |
| Blocklist | `modules/Blocklist.lua`, `settings/Blocklist.lua` | The leader blocklist (PGFE-3): the account's `global.blocklist`, `pgfe_blocked`'s per-result value, the *Block leader (PGFE)* entry on the search entry's right-click menu, the *Blocked by PGFE* tooltip line, the three slash verbs and the Blocked Leaders settings page, whose entries draw through LibKa0s-Widgets-1.0's `VirtualList` in a window of at most ten lines (PL-R-PremadeGroupsFilterExtension, 2026-12-20; `docs/performance.md` -> *Fix items*) |
| Env injector | `modules/EnvInject.lua` | The env post-hook body: `pgfe_*` and, without PremadeRegions, the region variables |
| Apply | `modules/Apply.lua` | Apply and Clear: refusals first, then the bridge writes, then the search |
| Region tags | `modules/RegionTags.lua` | The leader's / applicant's colored server region on Group Finder rows (replaces PremadeRegions' display) |
| Panel | `modules/Panel.lua`, `modules/PanelRows.lua`, `modules/PanelAccent.lua` | The frame attached under PGF's dialog, its header, paint and events, and the session-only test mode that shows it alone (`Panel.IsTestMode`, `Panel.SetTestMode`, `Panel.IsShown`; R7-PG), marked alone by the library's amber test strip docked under the title band (`NS.TestStrip`, `core/WidgetsSetup.lua`; the body moves down clear of it) and, collapsed alone, by the mode word leading the title (preview-mode, *Where the strip sits*; TS-1 of `docs/test-sim/2026-12-09/`); its rows (widgets, tooltips, dropdowns, presets, the action row, the copy box) are `modules/PanelRows.lua`'s, published on `NS.PanelRows` and loaded first (split out under layout-§1's on-notice band, PGE-43); the checkboxes' accent ring and square beside `PremadeGroupsFilter_EllesmereUI` are `modules/PanelAccent.lua`'s (PGFE-28, [`ellesmereui-seams.md`](ellesmereui-seams.md)) |
| Diagnostics | `modules/Diagnostics.lua` | The addon's sections of `/pgfe diagnostics` (identity, settings, filters, dependencies with the seam check and hook installs, pgf with the window, the filter and the season, skin with the library's EllesmereUI gate, registration, launcher, and the library's timing section); reads only, safe while stood down and in combat |

## Settings Schema

Three AceDB scopes on `PremadeGroupsFilterExtensionDB`; full shape and defaults in
[`schema.md`](schema.md).

- **Schema rows (the write seam).** The Master controls block (`enabled`, `state.debugConsole`,
  `global.minimap.shown`, `state.testMode`, composed by `LibKa0s-Options-1.0`; the two `state.*`
  rows are session-only) and the General page's two feature
  switches (`filtersActive` on the Filters tab, `FILTER_ROWS`; `showRegionTags` leading the Region
  tags tab, `TAG_SWITCH_ROWS`), both in `settings/Panel.lua`, and the Blocked Leaders page's
  `hideBlockedLeaders` (`settings/Blocklist.lua`, PGFE-3), all written only
  through `NS.SchemaRuntime.Set` (panel, CLI, resets and launcher alike).
- **`regionColors.<key>`** (profile, one `type = "color"` row per region bucket, `REGION_ROWS` in
  `settings/Panel.lua`; defaults from `REGION_HEX` in `defaults/Profile.lua`): the General page's
  *Region tags* tab, a host tab drawing the `showRegionTags` switch first, then per portal a heading,
  a preview line of every tag in its current color, ending in the unknown realm's `?` (`RegionTags.UnknownTag`, TS-2), and the portal's pickers, then *Reset region tag
  colors* (the twelve colors only). No alpha. `RegionTags.Hex`
  turns the stored color into the tag's hex, cached per stored table (every write stores a new one).
- **`window.*`** (profile, `fade`, `fadeIn`, `fadeOut`, `toolScale`; LibKa0s#98, #167): the General
  page's *Window* tab, the library's `O.FadeRows` rows (three for the fade, then Tool
  window scale, the size of the library's own windows), written through the seam and read live
  by the library's fader through `NS.RegisterFade` (`core/PGFE.lua`). The filter panel routes every
  show and hide through it (`modules/Panel.lua`); its collapse is the host's own, so its folded mode
  word stays its own (standard v2.133.0: a window that folds by host logic, no `W.Fold`, keeps it).
- **`skin.*`** (profile, `source`, `skin`, `ignorePanel`, `ignoreFonts`, `font`, `texture`,
  `outline`, `pickerSeen`): the skin this addon wears, skip-render rows the library's Skin tab draws (the
  General page's last tab), written through the same seam (`core/SkinSetup.lua`). The Font and
  Texture rows are the library's preview pickers, fed by the Options descriptor's `getLSM`
  (`settings/OptionsSetup.lua`), which also runs the panel's font preload. The old `euiSkin`
  switch (the retired EllesmereUI bridge) was carried to `skin.source = "eui"` by schema step 2
  (`core/Database.lua`) and deleted.
- **Registries outside the seam** (architecture-§5), each written by one owner:
  - `global.presets` — a **structural registry** of named filter snapshots shared by every
    character. One registry writer, `modules/Presets.lua` (`Presets.Save`, `Presets.Delete`); no
    load pass. Its **current-member pointer** is `char.selectedPreset` (per character, saved), owned
    by the same writer: `Save` and `Load` set it, `Delete` clears it, and `PruneSelection` (login)
    drops a name gone from `global.presets`; `GetSelected` is pure.
  - `global.minimap` — LibDBIcon's own table (`hide`, position), handed to the launcher.
  - `char.dungeonSnapshot` — the dungeon ticks Apply replaced (PGE-50). Two writers: `modules/Apply.lua`
    (`Apply.Run` stores them, `Apply.Clear` restores and clears them) and `modules/Presets.lua`
    (`Presets.Load` clears them, after ticking the preset's own dungeons).
  - `global.blocklist` — the account's blocked leaders, keyed by normalized `name-realm`; one writer,
    `modules/Blocklist.lua` (`Add`, `Remove`, `RemoveKey`, `SetNote`; PGFE-3). No profile reset clears it.
- **The attached panel's own state** (`char.filters`, the per-character filter options, and
  `profile.panelCollapsed`) is written by the panel's controls outside the seam: a ratified
  architecture-§5 deviation, with every writer named, in
  [Documented deviations](#documented-deviations).

## Message Bus

None, by a ratified deviation from architecture-§4
([Documented deviations](#documented-deviations)). The two-feature-module threshold is crossed:
`modules/Apply.lua`, `Panel.lua`, `Filters.lua`, `Presets.lua`, `RegionTags.lua`,
`Targeting.lua`, `EnvInject.lua` and `Blocklist.lua`. The addon still defines no AceEvent messages, and modules call
each other directly through `NS`, because each cross-module reaction has one sender and a required
order that CallbackHandler's fan-out does not promise. There are three reaction sites:

- **`reloadProfile`** (`core/PGFE.lua`, on the three AceDB profile callbacks) runs, in order,
  `HideSkinPicker`, `RunMigrations`, `ApplySkinChoice` (the incoming profile's skin, which the
  library repaints and announces itself), `Settings.Helpers.RefreshAll` / `RefreshProfilesPage`,
  `Panel.Refresh`, the `enabled` latch re-read (`Lifecycle:Set` + `Reevaluate`) and
  `MaybeShowSkinPicker`. The picker goes down before the incoming skin is applied (a pending preview
  is put back first) and is offered again only after the latch re-read, so a disabled incoming
  profile shows nothing (`tests/test_skin_picker.lua`).
- **`Apply.OnFiltersToggled`** (`modules/Apply.lua`, the `filtersActive` onChange) returns at once
  while stood down; otherwise it runs `Apply.Run` / `Apply.Clear` when the dungeon panel is the
  active one, and then `Panel.Refresh`, so the PGF block is written or cleared before the panel
  readout refreshes.
- **`NS.Skin.OnLooksChanged`** (`modules/Panel.lua`, registered when the panel is built): the
  library fires it after a skin change repainted the recorded frames, and the panel refreshes, which
  re-writes the colors it reads from tokens and refolds a collapsed panel to the new title band.
  Collapsed, the panel is the band plus its edge above and below, `inset + title.height + inset`
  (`collapsedHeight`, R5-PG2): Shell lays the band `inset` down and draws the edge inside the frame,
  so the band's height alone left a strip of the band below the bottom edge.

## Slash Commands

`/pgfe` and `/premadegroupsfilterextension`, dispatched by `LibKa0s-Slash-1.0` from `NS.COMMANDS`
(`settings/Slash.lua`), in table order. Bare `/pgfe` opens the settings panel. Details:
[`slash-dispatch.md`](slash-dispatch.md).

| Verb | Does |
|---|---|
| `help` | Prints the command list |
| `config` | Opens the settings panel |
| `skin` | Opens the skin picker (`NS.RunSkinVerb`, LibKa0s v1.82.0's `O.SkinVerb`); refused while disabled |
| `test` | Toggles the test mode (`test on\|off` sets it) through `state.testMode`: the attached panel alone, centered, Apply and Clear disabled while PGF's dialog does not show it; refused while disabled and in combat |
| `enable` / `disable` | Writes `enabled` through the write seam; the latch follows |
| `version` | Prints the version |
| `list` / `get` / `set` / `reset` / `resetall` | The schema CLI |
| `profile` | Lists profiles, or switches to one |
| `debug` | The console window; `debug on\|off` the logging flag; `debug diagnostics` the report |
| `diagnostics` | Writes the diagnostics report to the console |
| `apply` | `NS.Apply.Run{ search = true }` (a typed command is a hardware event, so it may search) |
| `clear` | `NS.Apply.Clear()` |
| `block` | `block Name-Realm [note]`: adds the leader to the account's blocklist (`NS.Blocklist.Block`, PGFE-3) |
| `unblock` | `unblock Name-Realm`: takes the leader off (`NS.Blocklist.Unblock`) |
| `blocklist` | Writes the blocked leaders to the debug console (a report, debug-logging-§15) |

`skin`, `test`, `apply`, `clear`, `block`, `unblock` and `blocklist` are refused with the library's disabled line while the addon is stood down.
`perf` is reserved and unregistered (performance-§12 exemption): the library answers it with the
unknown-command line and the index.

## Event Subscriptions

Registered in `OnEnable` and on stand-up from `NS.FEATURE_EVENTS`, through `NS.SafeRegisterEvent`
(events-frames-taint-§1), and actually unregistered on stand-down. AceDB's three profile callbacks
are setup and stay up while disabled.

| Event | Handler | Declared in | Does |
|---|---|---|---|
| `ACTIVE_PLAYER_SPECIALIZATION_CHANGED` | `OnActiveSpecChanged` | `modules/EnvInject.lua` | Re-reads the player's spec and class-role keywords |
| `PLAYER_SPECIALIZATION_CHANGED` | `OnPlayerSpecChanged` | `modules/EnvInject.lua` | Same, for `unit == "player"` |
| `CHALLENGE_MODE_MAPS_UPDATE` | `OnPanelSeasonData` | `modules/Panel.lua` | Recomputes the Smart key level (when on) and, while the panel is shown, rebuilds the best-timed readout once season data arrives, from one season read (a hidden panel's next show rebuilds it; PGE-47) |
| `CHALLENGE_MODE_COMPLETED` | `OnPanelSeasonData` | `modules/Panel.lua` | Same, after a key finishes |
| `MYTHIC_PLUS_CURRENT_AFFIX_UPDATE` | `OnPanelSeasonData` | `modules/Panel.lua` | Same, when the season's affix data arrives (it can land after the map table) |
| `PLAYER_ENTERING_WORLD` | `OnPanelEnteringWorld` | `modules/Panel.lua` | Re-arms the season-data request (`Season.ResetRequest()`), then `Panel.UpdateVisibility()` |

The test mode's combat watch is not a feature event: while `/pgfe test` (or its box, launcher entry or
the skin picker's preview) has the mode on, `modules/Panel.lua` registers `PLAYER_REGEN_DISABLED` on
`NS.addon` (`OnTestModeCombat`; no private frame, events-frames-taint-§1), whose one act is to end the mode through `state.testMode` (preview-mode: a test mode
ends when combat starts). It is unregistered whenever the mode ends, by its own switch, that event,
*Reset all settings* or the stand-down, so at rest and while stood down nothing listens in combat.

The first-run skin picker's combat retry is not a feature event either: when `NS.MaybeShowSkinPicker`
(`core/SkinSetup.lua`) is asked to show in combat, it registers `PLAYER_REGEN_ENABLED` on `NS.addon`
(`OnSkinCombatEnd`), unregistered when it fires and by the stand-down (`NS.HideSkinPicker`), so a
stood-down addon is registered for nothing; the next held start registers it again. The picker itself shows from `OnEnable` and after every profile
event, on a profile whose `skin.pickerSeen` is false, never while stood down. Before it, `NS.MaybeShowSkinPicker`
asks the library's one-time skin notice (`NS.MaybeShowSkinNotice`, SG-L3; its record is
`global.skinNotice`). A notice refused for combat waits for the same `PLAYER_REGEN_ENABLED` registration (one shared
by both holds, let go of once neither waits), and the stand-down drops it too, so nothing armed
outlives the stand-down to write `global.skinNotice` (PGE-30; it was an uncancelable `C_Timer.After`).

The settings color picker's 50 ms drag throttle is the one timer (`Settings.ScheduleTimer`,
`settings/OptionsSetup.lua`, the descriptor's `scheduleTimer`): a cancelable `C_Timer.NewTimer`,
tracked until it fires. The stand-down runs a pending commit at once, so the player's last drag step
is kept, and cancels its timer, so nothing wakes after the stand-down (PGE-31; it was an uncancelable
`C_Timer.After`).

EllesmereUI's skin callback is not this addon's: LibKa0s-Skin-1.0 registers the owner with
`EllesmereUI.RegisterSkin` when `core/SkinSetup.lua` calls `RegisterOwner` at file load, and takes
the facade when EllesmereUI calls back (see [`ellesmereui-seams.md`](ellesmereui-seams.md)).

Besides events, five `hooksecurefunc` hooks and one menu modifier run (see [Taint Notes](#taint-notes)): the env post-hook;
the dialog hook (`SwitchToPanel`, plus `OnShow`/`OnHide` script hooks), which calls
`Panel.UpdateVisibility()`; and the two Group Finder row hooks of `modules/RegionTags.lua`
(`LFGListSearchEntry_Update`, `LFGListApplicationViewer_UpdateApplicantMember`); and
`modules/Blocklist.lua`'s tooltip post-hook (`LFGListUtil_SetSearchEntryTooltip`) and its
`Menu.ModifyMenu` callback on the search entry menu (PGFE-3). Stand-up re-runs `EnvInject.RefreshPlayer` and
`Panel.UpdateVisibility`; stand-down hides the panel, and `GameTooltip` first when the panel or a
frame inside it owns it (the tooltip handlers' own `OnLeave` gates on the stand-down). Whether each
hook went in is kept on the module that installed it (`EnvInject.hooked`, `Panel.dialogHooked`,
`RegionTags.hooked[<painter>]`, `Blocklist.hooked.menu` / `.tooltip`); `/pgfe diagnostics` prints them all, and `core/PGFE.lua`
`logInstalls` writes all but the blocklist's two with the seam check as an `Init` line at enable.

## Taint Notes

- Hooks into PGF are `hooksecurefunc` post-hooks installed **at file load**, never AceHook, and each
  hook body returns at once when `NS.IsStoodDown()` (a post-hook has no un-hook; slash-commands-§7's
  sanctioned exception).
- `modules/RegionTags.lua` post-hooks Blizzard's `LFGListSearchEntry_Update` and
  `LFGListApplicationViewer_UpdateApplicantMember` the same way, and writes the region tag onto the
  row's own font string (`ActivityName`, `Name`) with `SetText(tag .. " " .. text)`, as PremadeRegions
  did. Display only: no Blizzard table field is written. `..` and SetText pass a protected ("secret")
  string through; a leader or applicant name that is not concat-safe gets no tag
  (events-frames-taint-§8). Skipped while stood down, with `showRegionTags` off, or while
  PremadeRegions is loaded. The env hook's region lookup (`Regions.GetRegion`) probes the leader
  name the same way before matching it, so a protected name leaves `region` nil and every region
  key false.
- `modules/Blocklist.lua` (PGFE-3) adds one entry to Blizzard's search entry menu through
  `Menu.ModifyMenu("MENU_LFG_FRAME_SEARCH_ENTRY", …)` (the tag RaiderIO and EllesmereUI's Group Finder
  use) and post-hooks `LFGListUtil_SetSearchEntryTooltip`, both at file load and both returning at once
  while stood down. The menu entry only edits this addon's list and calls `PGF.FilterSearchResults`
  (`Bridge.Refilter`, skipped in combat), the same call PGF makes from its own controls; it never
  touches sign-up, and PGF's one-click sign-up (`LFGListSearchEntry_OnClick`) ignores the right button
  that opens the menu. A nil or protected leader name gets no entry and no tooltip line, and
  `pgfe_blocked` stays false for it.
- `LFGListFrame.SearchPanel.SearchBox` has `securityDisableSetText`: no code path writes it. The key
  range is shown in a read-only field (*Copy into search box*, whose tooltip says why) for the player to copy. Clicking that field
  selects its text (Apply leaves keyboard focus alone); Enter in it moves keyboard focus to the search box (`SetFocus`, pcall-guarded,
  only while the box is visible and the addon is not stood down), so the player's own Ctrl+V and
  Enter fill it and search. Only focus is moved; no text is written.
- `C_LFGList.Search` is hardware-event protected: the search runs only through
  `PremadeGroupsFilterDialog.RefreshButton:Click()` inside the Apply button's `OnClick` or a typed
  `/pgfe apply`.
- The panel is a LibKa0s pixel stop (`NS.PixelStop`, `core/CoreSetup.lua`, LibKa0s#132), registered before
  any row is built, so the flat dropdowns' pixel watch post-hooks `SetScale` up to the panel and never on
  PGF's dialog or PVEFrame; a changed dialog scale is re-laid by `NS.RefreshPixels` on the next show.
- Apply refuses under `InCombatLockdown()`. The settings panel's combat lock is the library's.
- Under the `eui` source the library's provider hands this addon's own frames to EllesmereUI's
  facade (the attached panel, the library's windows it draws for the owner); it never hands
  over an AceGUI widget or a shared frame, and it never touches PGF's dialog, which is
  `PremadeGroupsFilter_EllesmereUI`'s job. EllesmereUI's callback cannot be unregistered; arriving
  while the addon is stood down it repaints only frames already recorded (no panel is built while
  stood down; DECISIONS D10 of the skinning rollout, pinned by `tests/test_disabled.lua`).
- `core/Popup.lua` lifts a shown Blizzard `StaticPopupN` frame's strata while the panel is visible
  and puts back, on the popup's `OnHide`, the strata it found (frame-layering-§4's lift-and-restore of a
  borrowed shared frame). StaticPopups are not protected; the recorded strata lives in a weak-keyed
  table of the file's, so no field is written onto the Blizzard frame.

## PGF seams

Every touch of PGF internals is in `core/PGFBridge.lua`, nil-guarded and read at call time; the seam table (PGF 7.6.2 citations, the ten `Bridge.Check` seams) and the minimized-dialog guard are in [`pgf-seams.md`](pgf-seams.md).

## EllesmereUI seams

The addon has no EllesmereUI code of its own: EllesmereUI is one source of LibKa0s-Skin-1.0, and its registration, gate, paint and migration are in [`ellesmereui-seams.md`](ellesmereui-seams.md).

## The title-bar marks

The panel's collapse toggle and settings mark, on `W.HeaderButtons` with no close and no stock minimize mark (ruling D1, B), and their geometry: [`panel-chrome.md` → The title-bar marks](panel-chrome.md#the-title-bar-marks).

## Tooltip placement

Every tooltip the addon places goes through `LibKa0s-Tooltip-1.0`, classified body, chrome or launcher, never at the cursor: [`panel-chrome.md` → Tooltip placement](panel-chrome.md#tooltip-placement).

## Frame layering

Strata and levels come from `NS.Constants.LAYERS`; the panel takes PGF's dialog strata (a ratified row in [Documented deviations](#documented-deviations)): [`panel-chrome.md` → Frame layering](panel-chrome.md#frame-layering).

## Injected variables

The env post-hook injects `pgfe_on`, `pgfe_samespec`, `pgfe_sameclassrole`, `pgfe_blocked` (the leader blocklist, PGFE-3) and, without PremadeRegions, the region variables: [`pgf-seams.md` → Injected variables](pgf-seams.md#injected-variables).

## Expression block format

`modules/Expression.lua` owns one marked, guarded block in PGF's dungeon expression; its shape, the damage cases and the refusals are in [`expression-block.md`](expression-block.md).

## Known Limitations

- The Group Finder's search box cannot be written by an addon, so key-level title searches stay a
  copy and paste (click the copy field, Ctrl+C, Enter, Ctrl+V, Enter). Nothing else can stand in for it: a
  listing's title and comment reach PGF as protected strings, the search-result API has no key-level
  field, and PGF's `findnumber()` scans only the activity name (`Dungeon (Mythic Keystone)`).
- The leader's item level is not filterable: the search-result API exposes only the listing's
  required item level (PGF `ilvl`). The leader's M+ rating is (`mprating`), through PGF's own *M+ Rating*
  row; this addon's former *Min leader M+ score* row duplicated it and was removed.
- Server regions exist for the US and EU portals only; KR, TW and CN have none.
- Apply (button or `/pgfe apply`) needs PGF's dialog to be on the Dungeons category (the category
  it last showed) and maximized; on any other category, or minimized, it refuses rather than write
  state PGF would not filter with.
- The realm map is static data; a realm Blizzard adds, moves or renames resolves to no region until
  the map is updated ([`realm-map-maintenance.md`](realm-map-maintenance.md)).
- While the addon is disabled (or not loaded) the managed block is neutral (`not pgfe_on or …`),
  so its filters stop applying until it is re-enabled; a user's own expression that references
  `pgfe_*` directly compares nil and should be cleared first.
- PGF internals are not a public API: every touch is in `core/PGFBridge.lua`, nil-guarded, and a
  missing seam is reported as "PGF version not supported" rather than raising.
- The EllesmereUI source is one-way per session: EllesmereUI dispatches each skin once, and painted
  art cannot be taken off live. Leaving the `eui` source after a paint asks for a `/reload` (the
  library's popup from the Skin tab, one chat line from a profile switch, copy or reset onto a
  Ka0s-source profile), and a condition turned off in EllesmereUI's options leaves the panel painted
  until a reload, while the Skin tab already shows it off.
- The panel's look under each skin and under EllesmereUI (its folded title band, the shell's
  layering over the body, the dropdowns) is checked in game only
  ([`smoke-tests.md`](smoke-tests.md), SKIN-11 to SKIN-33). Without the library (a degraded install)
  the panel keeps PGF's template art, and folded, the template's border is not cut to the strip.
- Best timed levels read 0 until the server answers the season-data request
  (`C_MythicPlus.RequestMapInfo`, sent once per episode by `Season.GetDungeons`). The client cannot
  tell a dungeon never timed from one whose best has not loaded yet: both answer no in-time level.

## Documentation map

Every `.md` under `docs/` appears in exactly one table below. Out of scope and named once each as
directories, never row by row: `docs/audits/`, `docs/reviews/`, `docs/automated-tests/<run>/`,
`docs/revendor/<date>-v<tag>/`, `docs/pre-release-checklist/<date>/`, `docs/debug-coverage/<date>/`, `docs/settings/<date>/`, `docs/settings-rework/<date>/` and
`docs/test-sim/<date>/` (the debug coverage check, the settings review, the older settings-rework and the test and sim mode
re-look bundles, each frozen once its run completes,
documentation-§3 from v2.129.0; the kit's prose gate skips the last two from revision 73),
and `docs/superpowers/` (the design specs and implementation plans).

### Required (documentation-§3, Tier 1)

| Doc | Covers |
|---|---|
| `scope.md` | What the addon is for, and what it deliberately leaves to PGF or does not do |
| `module-map.md` | Every non-vendored file, its responsibility, and the TOC load order |
| `schema.md` | The SavedVariables shape, every default, and the migration path |
| `settings-panel.md` | The `Page \| Covers` table, the page → tab → row tree, and what is fixed by design |
| `data-flow.md` | Apply as a pipeline: options in, PGF state and expression out, search |
| `common-tasks.md` | Recipes for the changes made most often here |

### Conditional (documentation-§3, Tier 2)

| Doc | Status | Trigger |
|---|---|---|
| `perf-analysis/README.md` | Not applicable | The performance-§12 exemption is held; no harness is wired |
| `slash-dispatch.md` | Present | `NS.COMMANDS` (as measured on 2026-12-16: `help`, `config`, `skin`, `test`, `enable`, `disable`, `version`, `list`, `get`, `set`, `reset`, `resetall`, `profile`, `debug`, `diagnostics`, `apply`, `clear`, `block`, `unblock`, `blocklist`) |
| `profiles.md` | Present | The Profiles page ships in the options UI |
| `debug.md` | Present | The diagnostics dump ships in every addon (debug-logging-§14) |
| `midnight-quirks.md` | Present | Clients value `Retail` (client-quirks-§1): the vendored client-quirks catalog; the addon's own section is empty |
| `forever-quirks.md` | Not applicable | Clients value `Retail`: forever-quirks-§1 binds only an addon that ships on WoW Forever |
| `compat-layer.md` | Not applicable | `core/Compat.lua` publishes its shims (as measured on 2026-12-16: `GetSpecialization`, `GetSpecializationInfo`, `RegionalNames`, `UnitCharacterName`, `CharacterKey`, `RealmKey`, supplied by `LibKa0s-Compat-1.0`, and `IsAddOnLoaded`, the one addon-specific shim, PGFE-28), under the trigger's three addon-specific shims |
| `message-bus.md` | Not applicable | No AceEvent messages are defined |
| `known-limitations.md` | Not applicable | [Known Limitations](#known-limitations) is about 33 lines, under the ~60-line spill trigger |
| `taint.md` | Not applicable | [Taint Notes](#taint-notes) is about 45 lines, under the ~60-line spill trigger |
| `forever-probes.md` | Not applicable | Clients value `Retail`: the addon does not ship on WoW Forever and has never carried a Forever probe |

### Verification and record (documentation-§3)

| Doc | Covers |
|---|---|
| `testing.md` | How to run the harness and lint; the green commit gate and the release gate |
| `smoke-tests.md` | The in-game smoke-test suite |
| `test-cases.md` | The generated case inventory (authoritative pass count) |
| `performance.md` | The addon performance page |
| `automated-tests/README.md` | What the automated-test record is and how to produce it |
| `automated-tests/RESULTS.md` | One row per run; generated by the runner, never hand-edited apart from the watch list's `Disposition` column (automated-tests-§4) |

### Addon-specific (documentation-§3, Tier 3)

| Doc | Covers |
|---|---|
| `realm-map-maintenance.md` | What the realm → region map holds, when and how to check it against PremadeRegions and warcraft.wiki.gg, and the source reconciliation log |
| `pgf-seams.md` | Every PGF internal `core/PGFBridge.lua` touches (PGF 7.6.2 citations, the `Bridge.Check` seams), the minimized-dialog guard, and the variables the env post-hook injects |
| `ellesmereui-seams.md` | EllesmereUI as a LibKa0s-Skin-1.0 source: registration, the four-condition gate, the paint, the migration, PGF's own EllesmereUI skin |
| `panel-chrome.md` | The attached panel's title-bar marks, its tooltip placement table, and its frame layering tiers |
| `expression-block.md` | The managed `[pgfe]` block in PGF's Advanced Filter Expression: clause order, the wrapped and bare shapes, damage, refusals |
| `curseforge.json` | The CurseForge-only project settings (categories, flags, relations, logo hash) that `/dev-copilot:wow-update-curseforge-project` manages; absent keys are unmanaged |

## Documented deviations

The single home for a ratified deviation from the Ka0s WoW Addon Standard (documentation-§3). A
deviation not in this table is not ratified.

| Rule | What differs | Why | Decided | Re-check trigger |
|---|---|---|---|---|
| library-stack-§6, toc-file-§1 | Hard `## Dependencies: PremadeGroupsFilter`; the addon reads/writes PGF state and hooks PGF's env builder | It is an extension of PGF and has no function without it (owner requirement, [`superpowers/specs/2026-10-09-m-plus-v0.1-design.md`](superpowers/specs/2026-10-09-m-plus-v0.1-design.md) §1 item 5 (the requirement) and §2 (recorded as a user-requirement deviation)) | 2026-10-09 | PGF ships a public API, or the standard gains an extension-addon rule |
| architecture-§5 | The attached panel's per-character filter options (`char.filters`) and `profile.panelCollapsed` are set by the panel's own controls, outside the schema write seam, and no settings-page row or CLI path addresses them. Writers of `char.filters`: `Filters.Set`, `Filters.ToggleRegion` / `ClearRegions`, `Filters.TogglePlaystyle` / `ClearPlaystyles`, `Filters.ToggleComposition` / `ClearComposition` and `Filters.ApplySmartLevel` (`modules/Filters.lua`), reached from the panel controls and from `/pgfe apply` (`modules/Apply.lua` -> `ApplySmartLevel`), plus `Presets.Load` (`modules/Presets.lua`), which refills the table in place. Writer of `profile.panelCollapsed`: `setCollapsed` (`modules/Panel.lua`), through the collapse toggle `toggleCollapsed`, from the collapse mark and the header-strip click (`headerClick`) | Per-character scope is an owner requirement that the schema seam (profile and global roots only) cannot hold; presets snapshot and refill `char.filters` whole, keeping its identity; the panel is a feature surface attached to PGF's dialog, not a settings page (issue #10; audit `docs/audits/2026-10-10/` PGE-02) | 2026-10-10 (owner) | A filter option or `panelCollapsed` gains a settings-page row or a get/set CLI path, or LibKa0s-Schema gains a char root |
| architecture-§4, anti-patterns #19 | No AceEvent message bus, although the two-feature-module threshold is crossed (Apply, Panel, Filters, Presets, RegionTags, Targeting, EnvInject). Modules call each other through `NS`. The cross-module reactions: the shell's `reloadProfile` (`core/PGFE.lua`, on the three AceDB profile callbacks) fans out, in order, to `HideSkinPicker`, `RunMigrations`, `ApplySkinChoice`, `Settings.Helpers.RefreshAll` / `RefreshProfilesPage`, `Panel.Refresh`, the `enabled` latch re-read (`Lifecycle:Set` + `Reevaluate`) and `MaybeShowSkinPicker`; `Apply.OnFiltersToggled` (the `filtersActive` onChange) returns at once while stood down; otherwise it runs `Apply.Run` / `Apply.Clear` only while the dungeon panel is the active one, and then calls `Panel.Refresh` | Every reaction has one sender and a required order that CallbackHandler's fan-out does not promise: `reloadProfile` must take the first-run skin picker down before the incoming skin is applied and offer it again only after the latch re-read, so a disabled incoming profile shows nothing, and `Apply.OnFiltersToggled` must write or clear the PGF block before the panel readout refreshes. `reloadProfile` has several receivers, but none its sender should not know about, and with no messages defined the CallbackHandler clobber §4 guards against cannot occur (issue #10; audit `docs/audits/2026-10-10/` PGE-03) | 2026-10-10 (owner) | A reaction gains an order-independent receiver the sender should not name, a module outside the shell and Apply needs to hear profile-changed or filters-toggled, or the standard adds an ordered-dispatch carve-out |
| standalone-windows; library-stack-§8; options-ui-§15 | The attached panel (`modules/Panel.lua` `buildFrame`) is built on PGF's dialog template (`PortraitFrameTemplateMinimizable` with the `ButtonFrameTemplateNoPortraitMinimizable` border layout) and is one frame the skin paints under every skin, Ka0s Default included, and under EllesmereUI once it paints (the skinning rollout's PG-02 and PG-06). Until 2026-10-30 Ka0s Default showed a never-painted metal instance in PGF's own chrome; LibKa0s v1.81.0 retired the stock look under Ka0s Default (owner ruling R-2) and the metal instance went with it (the skin library follow-ups' PG-01, decision D-05): a player who wants the client's look picks WoW Default. The panel is parented and anchored to PGF's dialog, is not movable and persists no geometry; the session-only test mode (R7-PG, owner ruling 2026-11-04) reparents it to UIParent, centered at the docked width and scale, until the mode ends or the dialog shows it, still unmovable and storing nothing. The General page has no General visibility row (`settings/Panel.lua` `omit = { visibility = true }`): the panel shows only with PGF's dialog on the dungeon category or, alone, in the session-only test mode, and the addon holds no visibility state | An extension surface must read as part of the host window it attaches to; its visibility is the host's, so a visibility setting would only duplicate Enable and `filtersActive` (issue #18; audit `docs/audits/2026-10-10/` PGE-17, PGE-19, PGE-26) | 2026-10-10 (owner); the Ka0s Default clause retired 2026-10-30 (owner ruling R-2); the test-mode clause 2026-11-04 (owner ruling, smoke round 7, R7-PG: the trigger's "independently shown" fired, and the row stands for the docked panel) | The panel becomes movable or stores geometry, is shown independently outside the session-only test mode, or the standard gains an attached-panel or extension-surface rule |
| frame-layering-§1 | The attached panel takes PGF's dialog strata (FULLSCREEN today, read from the dialog in `modules/Panel.lua` `layerWithDialog`), so when the Group Finder stays open under `/pgfe config` it, and PGF's dialog, draw over the Blizzard Settings panel (HIGH). For the same reason the LibKa0s debug console (DIALOG) can sit under the panel while both are open; its descriptor takes no strata (LibKa0s v1.77.0) | The panel must layer with the host window it is part of (the host-matched surface of frame-layering-§1), and PGF's own dialog covers the Settings panel the same way; lowering the panel would let PGF's FULLSCREEN dialog draw over the panel's title strip. The console case is developer-facing only (item 030 analysis PRE-S05, PRE-S09; change PRE-Z08) | 2026-10-24 (owner, item 030) | PGF moves its dialog off FULLSCREEN, opening the Settings panel is found to close the Group Finder, or the LibKa0s DebugLog descriptor gains a `strata` field |
| `performance-§12` | No performance harness is wired: no `core/PerfSetup.lua`, no `PremadeGroupsFilterExtensionPerfDB` (the TOC declares one SavedVariables global), no `perf` verb registration (`perf` stays reserved; `/pgfe perf` answers with the library's unknown-command line and the index), no suspend/resume contract (production takes only the `disabled` hold), and no `docs/perf-analysis/`. `libs/LibKa0s/` stays vendored whole apart from the three declared carve-outs (`media/icons` and `media/sounds` pruned to their declarations, and the WoW Forever data files left out under `LibKa0s forever: no.`, library-stack-§7), `Perf.lua` included, and `docs/performance.md` stays as the one-screen page. The offline `tests/perf.lua` is shipped anyway (it suspends nothing, ships nothing to the client and adds no SavedVariable), so the runner's `perf` suite reads `pass` rather than this exemption's skip | **Criterion (a) plus (b).** (a): the committed whole-repo sweep of `RegisterEvent` / `SetScript("OnUpdate"` / `C_Timer`, with every `hooksecurefunc` / `HookScript` site, in [`performance.md`](./performance.md), sweep at `0440251`: no `OnUpdate` handler, no ticker, repeating timer or AceTimer (removed, C-35), one one-shot timer (the settings color picker's 50 ms drag throttle, a cancelable `C_Timer.NewTimer` per drag step on a player action, flushed and canceled at the stand-down, PGE-31), one feature registration site over the `NS.FEATURE_EVENTS` rows (as measured on 2026-12-08: `ACTIVE_PLAYER_SPECIALIZATION_CHANGED`, `PLAYER_SPECIALIZATION_CHANGED`, `CHALLENGE_MODE_MAPS_UPDATE`, `CHALLENGE_MODE_COMPLETED`, `MYTHIC_PLUS_CURRENT_AFFIX_UPDATE`, `PLAYER_ENTERING_WORLD`) that each do one small refresh, the first-run picker's and the skin notice's combat retry as an edge, not a timer (one `PLAYER_REGEN_ENABLED` registration on `NS.addon`, PGE-30), the test mode's combat watch (registered only while the session-only mode is on, its one act to end the mode), hooks that run on the player's own Group Finder actions, and `Apply` refusing in combat; `tests/perf.lua`'s `combatEvents` scenario measures the per-event cost. (b): the capture windows open on the player's combat state (performance-§7), so every declared bucket would read `0.000` by construction. Owner checkpoint D1 (C-09, issue #5; audit `docs/audits/2026-10-10/` PGE-09) | 2026-10-10 (owner) | The first `OnUpdate` handler, repeating ticker, or in-combat event handler doing real work re-arms the full wiring MUST (performance-§12): wire `core/PerfSetup.lua`, `PremadeGroupsFilterExtensionPerfDB`, the `perf` verb and the suspend contract, and retire this row |
| standalone-windows (*Which marks a window owes*, v2.115.0) | The filter panel, a secondary window docked to Premade Groups Filter's dialog, carries no close mark in its header: `modules/Panel.lua` `buildMarks` hides the template's close and builds the header with `close = false`, so its marks are the collapse toggle and settings | It is a docked child of PGF's dialog, not a window of its own: closing PGF's dialog closes it, and the collapse toggle is how the player hides it while the dialog stays open. A close would hide it under a dialog that is still showing | Owner waiver of 2026-11-19 (Ka0sAddonsCommonTasks `docs/2026-11-19-ADOPTION_FEEDBACK/`, its owner rulings; item AF-WVR-PGFE), named in the bullet's waiver list | The panel becomes a standalone window (undocked from PGF's dialog, or shown without it outside the session-only test mode (R7-PG), which `/pgfe test` ends; in that mode the panel is dismissed by ending the mode) |
| standalone-windows (*The minimize mark*, v2.132.0) | The filter panel carries no stock minimize mark (`W.HeaderButtons`' `spec.minimize`) and no `W.Fold`: its collapse stays the chevron toggle (`modules/Panel.lua` `toggleCollapsed`, stored in `profile.panelCollapsed`), which folds the panel to its title band | The chevron mirrors Premade Groups Filter's own dialog, the host window the panel is docked under and matches; the standard's rule names this panel as the case that keeps its chevron. The collapse already meets the rule's substance: it folds to the band, its state is in the profile, and the panel has no saved size or position to disturb ([`panel-chrome.md` → The title-bar marks](panel-chrome.md#the-title-bar-marks)) | 2026-12-14 (owner ruling D1, B, Ka0sAddonsCommonTasks `docs/2026-12-13-ISSUE_BATCH/M6_MINIMIZE_ROLLOUT.md`; item MIN-PGFE) | Premade Groups Filter's dialog drops its own minimize chevron, or the panel becomes a standalone window (undocked, movable, or storing geometry) |
| standalone-windows (*Typed text is saved on Enter or Save, and the box shows whether it is*, v2.154.0); anti-patterns #151 | The filter panel's two number boxes, key level and maximum age (`modules/PanelRows.lua` `numberBox`), are not `W.SaveBox`. They store a whole number on Enter or on leaving the box, draw no Save button and no saved state, and show the stored number again when the panel refreshes | Each holds two or three digits in a box 28 or 36 px wide, and the library's Save button alone is at least 44 px. The number is a filter value for the next Apply, like the checkboxes beside it. Leaving the box has to keep it, or a player who types a level and clicks Apply would apply the old one. A number out of range goes back to the stored one (audit `docs/audits/2026-12-31-2/` PGE-60) | 2026-12-31 (owner) | The standard gains a rule for number boxes, `W.SaveBox` gains a compact or number form, or the panel gains a box that stores words |

### Files over the 1500-line cap

The layout-§1 census of authored `.lua` files over the 1500-line cap. Vendored code (`libs/`,
`tests/_kit/`) is out of scope, and the repository has no generated data.

Nothing is over the cap today. Nothing authored is in the 1000-1500 on-notice band either: `modules/Panel.lua`, which was, gave its rows to `modules/PanelRows.lua` (PGE-43).
