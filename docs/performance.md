# Performance — Ka0s Premade Groups Filter Extension

**The addon brackets nothing.** It holds the performance-§12 no-combat-path exemption (owner
checkpoint D1, 2026-10-10; the register row is in `docs/ARCHITECTURE.md` -> `## Documented
deviations`). No `core/PerfSetup.lua`, no `PremadeGroupsFilterExtensionPerfDB`, no `perf` verb (it
stays reserved and unregistered) and no suspend contract. `libs/LibKa0s/` stays vendored whole,
`Perf.lua` included.

- **Criterion (a)** holds, and the sweep below is its proof: no `OnUpdate` handler, no repeating
  ticker (the one `C_Timer.NewTimer` site below is a cancelable one-shot), and no event handler doing more than
  occasional work in combat.
- **Criterion (b)** applies too. The capture windows open on the player's combat state
  (performance-§7), and this addon's hot paths run while the player browses the Group Finder, so
  every declared bucket would read `0.000` by construction.
- **Re-arm trigger**, in the standard's words: "the first `OnUpdate` handler, repeating ticker, or
  in-combat event handler doing real work re-arms the full wiring MUST".
- **The measurement** is the offline scenarios in `tests/perf.lua`, outside the green gate,
  recorded in each `docs/automated-tests/` run. `combatEvents` measures the per-event cost in the
  sweep, and `envStoodDown` pins the stood-down hook at 0 bytes and 0 calls.

## Where the addon spends time

- **Per search result** (the hottest path): PGF calls `PutPremadeRegionInfo(env, leaderName)` once
  per result while it filters. The post-hook sets `pgfe_on` and two numbers from cached keywords,
  and `pgfe_blocked` (PGFE-3): `false` after one `next()` on an empty blocklist, else one name
  normalization and one table lookup.
  Only without PremadeRegions does it do one realm lookup, behind the C-32 concat probe.
- **Per Group Finder row paint:** the two `modules/RegionTags.lua` post-hooks make one `C_LFGList`
  read, the same lookup (through `Regions.GetRegionUnchecked`, after the hook's own portal read and
  concat probe, PGE-51) and one `SetText`. They do nothing while stood down, with `showRegionTags`
  off, or with PremadeRegions loaded.
- **On Apply:** one pass over the season's 8 dungeons and PGF's 8 rows, one string build, then
  PGF's own re-filter. It is a player action, and it refuses in combat.
- **Panel:** `Panel.Refresh` runs on show and on a widget change. The frame is built once, lazily.
  A refresh allocates about 7.6 KB in `tests/perf.lua`, most of it the readout's strings. It
  re-anchors the header's click band (and, without the library, the collapse button) only when the
  skin's title band moved; with the library, `S.Header` places the button and the title on a switch, and only an owner on the
  `eui` source, or waiting on a reload, pays for `GetEUIStatus`'s tables (about 1.2 KB).

## The combat-path sweep (criterion (a))

Swept with `grep -rn -E 'RegisterEvent|RegisterUnitEvent|OnUpdate|C_Timer|NewTicker|ScheduleTimer|ScheduleRepeatingTimer|hooksecurefunc|HookScript|SetScript'`
over every file outside `libs/`, `tests/` and `docs/`. The search found no `OnUpdate`, ticker,
repeating timer or AceTimer (removed, C-35). There is one one-shot timer site,
`settings/OptionsSetup.lua`'s `Settings.ScheduleTimer` (the descriptor's `scheduleTimer`), the settings
color picker's 50 ms drag throttle: one cancelable `C_Timer.NewTimer` per drag step, on a player
action. The stand-down commits a pending step at once and cancels its timer, so nothing wakes after it
(PGE-31, slash-commands-§7). The skin notice's combat retry is the combat edge on `NS.addon` since
PGE-30, no longer a timer. There are three registration sites (`core/PGFE.lua` `registerFeatureEvents`, `core/SkinSetup.lua`'s held-start retry and `modules/Panel.lua` `watchCombat`, as measured on 2026-12-08), every one on `NS.addon` (no private
event frame, events-frames-taint-§1, PGE-32), and every hook runs on a player UI action.

| Site | Hit | Work per event or call | Runs in combat? |
|---|---|---|---|
| `core/PGFE.lua` | `registerFeatureEvents`, through `NS.SafeRegisterEvent` (`core/CoreSetup.lua`) | The feature registration site. It registers the `NS.FEATURE_EVENTS` rows below (the three rows naming them) on enable and stand-up, and unregisters them on stand-down | — |
| `modules/EnvInject.lua`, its `NS.FEATURE_EVENTS` rows | `ACTIVE_PLAYER_SPECIALIZATION_CHANGED`, `PLAYER_SPECIALIZATION_CHANGED` | `RefreshPlayer`: 3 calls (spec index, spec info, `UnitClass`) | Rare (a spec change) |
| `modules/Panel.lua`, its `NS.FEATURE_EVENTS` rows | `CHALLENGE_MODE_MAPS_UPDATE`, `CHALLENGE_MODE_COMPLETED`, `MYTHIC_PLUS_CURRENT_AFFIX_UPDATE` | `OnPanelSeasonData`: one season read shared by Smart's level and the readout over 8 dungeons, and no readout rebuild while the panel is hidden (its next show's Refresh rebuilds it). 17 calls, about 3.5 KB (34 and about 7 KB before PGE-47; `tests/perf.lua` `combatEvents` 92 calls and 18097.1 bytes, from 143 and 28113.1) | Rare (a season-data reply, a completed key, an affix change) |
| `modules/Panel.lua`, its `NS.FEATURE_EVENTS` row | `PLAYER_ENTERING_WORLD` | Re-arms the season request, then `Panel.UpdateVisibility` (the readout as above). 35 calls | At a loading screen |
| `core/PGFE.lua`, `PGFE:OnInitialize` | AceDB `OnProfileChanged` / `Copied` / `Reset` | Migrations, panel refresh, the latch re-read | Player action |
| `core/PGFBridge.lua`, `Bridge.InstallEnvHook` | `hooksecurefunc(PGF, "PutPremadeRegionInfo")` | `EnvInject.Apply`, above: 1 call and 80 bytes per result (1.2 before PGE-51 read the player's realm once), 0 while stood down | Only while PGF filters a search the player started |
| `core/PGFBridge.lua`, `Bridge.HookDialog` | `SwitchToPanel`, dialog `OnShow` / `OnHide` | `Panel.UpdateVisibility` | Player action |
| `modules/RegionTags.lua`, `PAINTER_HOOKS` | `LFGListSearchEntry_Update`, `LFGListApplicationViewer_UpdateApplicantMember` | One row tag: 4 calls, 81 bytes (5.2 and 160 before PGE-51: one portal read and one concat probe per paint, the player's realm read once) | Only while the Group Finder repaints |
| `modules/Blocklist.lua`, at file load | `hooksecurefunc("LFGListUtil_SetSearchEntryTooltip")` and `Menu.ModifyMenu("MENU_LFG_FRAME_SEARCH_ENTRY")` (PGFE-3) | One tooltip line for a blocked leader; one menu entry, whose click edits the list and calls `Bridge.Refilter` (skipped in combat). Both return at once while stood down | Player action (hover, right-click) |
| `modules/Panel.lua`, the fader (`NS.FadeSetShown`, `core/WidgetsSetup.lua`) | LibKa0s-Widgets-1.0's fade driver (LibKa0s#98): one library frame whose `OnUpdate` is set only while a fade runs, and a `PLAYER_REGEN_DISABLED` registration held only while one runs | Steps the panel's alpha for the 0.2 s default fade on a show or hide; combat starting completes a running fade-out at once. Not addon code, so the sweep above does not reach it | Only during a fade, which a player action or the dialog starts |
| `modules/PanelRows.lua`, `tooltip` | Tooltip `OnEnter` / `OnLeave` | Fill and show `GameTooltip`; hide it | Player action |
| `modules/Panel.lua`, `settings/Panel.lua` | `SetScript` / `HookScript` on the addon's own widgets (click, edit box, focus, settings `OnShow`) | One handler per player action | Player action |
| `modules/Panel.lua`, `watchCombat` | `PLAYER_REGEN_DISABLED` on `NS.addon` (`OnTestModeCombat`), the test mode's combat watch (R7-PG) | Registered only while the session-only test mode is on; its one act ends the mode through `state.testMode` (the panel docks or hides). Unregistered whenever the mode ends, so it fires at most once per test mode | Once, as combat starts, and only with test mode on |
| `core/SkinSetup.lua`, `NS.MaybeShowSkinPicker` and `NS.MaybeShowSkinNotice` | `PLAYER_REGEN_ENABLED` on `NS.addon` (`OnSkinCombatEnd`), one registration shared by the held first-run start (D11) and the held skin notice (SG-L3) | Registered only while a start or a notice is held in combat; it unregisters when it fires, then asks once again (the picker, or the notice alone). The stand-down drops both holds and the registration | Once, as combat ends |
| `modules/Apply.lua`, `precheck` | `InCombatLockdown()` in `precheck` | Apply refuses in combat | Refused |

`PLAYER_REGEN_DISABLED` and every other combat event are unregistered (the one-shot
`PLAYER_REGEN_ENABLED` exists only while a held start or notice waits, and the test mode's
`PLAYER_REGEN_DISABLED` watch only while that session-only mode is on, and the library fader's only
while a fade runs). `combatEvents` fires them
with `InCombatLockdown` true and finds no handler and no call.

## Frame budgets (performance-§13)

Since 2026-12-20 `tests/perf.lua` also holds the owner's frame budgets through the kit's
`tests/_kit/perf_budget.lua` (LibKa0s#149): a window's first open 50 ms, a transition or repaint
16 ms, any other frame 16 ms. Wall clock is judged against the budget times the kit's machine factor
(2). The deterministic figures are held strictly to literal ceilings, the largest of eight runs plus
about 2%: bytes, client API calls, frames created, AceGUI widgets acquired and report lines. A count
measured at 0 is pinned at 0. Each check prints one `budget:` line, and any breach fails the run.
They run on a **fresh** instance, because the scenarios above build the panel in their warm-up and
so never measured its one-off build.

**Measured 2026-12-20, at v2.1.0** (default kit profile; the addon is Retail only). `ms` is the
largest iteration on the mock, the range over eight runs, for orientation. The frame and widget
counts carry the client cost.

| Check | Kind | ms | bytes | api | frames | widgets | lines |
|---|---|---|---|---|---|---|---|
| `regionsLookupCold` | frame | 0.1-0.2 | 12777 | 1 | 0 | 0 | |
| `panelFirstOpen` | open | 3.5-5.9 | 3401029 | 274 | 48 | 0 | |
| `panelRepaint` | repaint | 0.1-0.4 | 8539 | 44 | 0 | 0 | |
| `panelReshow` | transition | 0.2-0.3 | 8539 | 44 | 0 | 0 | |
| `panelCollapse` | transition | 0.1 | 283 | 0 | 0 | 0 | |
| `filterCheckEdit` | repaint | 0.1-0.4 | 8587 | 44 | 0 | 0 | |
| `ageBoxCommit` | repaint | 0.01-0.05 | 75 | 0 | 0 | 0 | |
| `regionPick` | repaint | 0.02-0.08 | 664 | 0 | 0 | 0 | |
| `presetSelect` | transition | 0.2-0.4 | 12755 | 45 | 0 | 0 | |
| `seasonDataFrame` | frame | 0.1-0.2 | 3883 | 21 | 0 | 0 | |
| `testModeStart` | transition | 0.2-0.5 | 49375 | 53 | 1 | 0 | |
| `generalFirstOpen` | open | 0.4-0.7 | 232846 | 10 | 7 | 15 | |
| `tabFilters` | transition | 0.3-0.5 | 87551 | 2 | 0 | 6 | |
| `tabRegionTags` | transition | 0.5-1.0 | 329763 | 6 | 0 | 29 | |
| `tabWindow` | transition | 0.3-0.5 | 93334 | 2 | 0 | 7 | |
| `tabSkin` | transition | 1.0-1.5 | 542742 | 2 | 0 | 48 | |
| `tabMasterControls` | transition | 0.5-0.9 | 146510 | 2 | 0 | 13 | |
| `blocklistFirstOpen` | open | 0.4-0.6 | 140379 | 9 | 3 | 10 | |
| `tabBlockedLeaders` | transition | 0.4-0.9 | 101643 | 2 | 0 | 10 | |
| `tabBlocklistGeneral` | transition | 0.4-0.9 | 86615 | 4 | 0 | 8 | |
| `reportList` | frame | 0.3-0.6 | 26255 | 33 | 0 | 0 | 33 |
| `reportDiagnostics` | frame | 1.5-3.3 | 243751 | 107 | 17 | 0 | 42 |
| `reportBlocklist` | frame | 3.3-6.1 | 170377 | 403 | 0 | 0 | 202 |

- **What is covered.** The filter panel, the addon's one window. That means its first open (the
  docked build and the first Refresh), a full repaint, a re-show from the dialog, the collapse fold
  and the test-mode start (the addon has no sim mode). It also means the filter edits (a check, the
  max-age commit, a region pick), a preset select and a season-data frame while the panel shows.
  The cold region index (`Regions.Lookup`, once a session) is covered too. Two settings pages carry
  controls of this addon's building, General (the Region tags render, the Skin tab's PGF skin advice
  and link box) and Blocked Leaders (both tabs). Each first draw and every tab switch is measured.
  Then come the report verbs that walk SavedVariables: `/pgfe list`, `/pgfe diagnostics` and
  `/pgfe blocklist` at 200 invented leaders, past `REPORT_SYNC_LINES`. Nothing is stepped.
- **The level box** is locked under Smart, the default, so its commit only re-syncs; the max-age box
  stands in for a number-box commit.
- **Not yet covered: the Blocked Leaders list at size.** The list tab at 50 and 200 leaders and its
  per-edit redraw are the one row the 2026-12-19 audit marks over budget (only with a large
  blocklist). The runner has no expected-OVER mark, so those checks land with their fix. The tab is
  measured here at 0 leaders.
- **One-off frames are not leaks.** The test strip and the debug console are built on the first
  start or report only, and `frames` is the largest single iteration.
