# 02 Candidates: PremadeGroupsFilterExtension, LibKa0s v1.135.0 -> v1.137.0

Sources: the tag's `CHANGELOG.md` v1.137.0 block (v1.136.0's block covers the range too) and the moved majors'
`docs/api/` documents. Non-interactive run: the run's bundle (Ka0sAddonsCommonTasks
`docs/2026-12-19-PERF_LOADS_WINDOWS/`, `01_AUDIT.md` section 5 and 6, `04_EXECUTION_PLAN.md` M4) decides adoption.

## A. Delivered on the re-vendor alone

- Skin 20: a skin change paints only shown frames; hidden ones paint on show (the addon's panel and settings pages
  get the saving as they are).
- OptionsScroll 14 / OptionsMedia 6: the first settings show starts the stepped font preload instead of loading
  every face in its frame.
- OptionsSkinPicker 15 / Queue 4: the skin picker's first open is stepped.
- Options 42: the refresh-of-hidden-pages contract, documented (no code change).
- IconBrowser 6 / IconBrowserSources 2: not consumed.

## B. Host change required

| Candidate | Evidence | Files | Recommendation | Blast radius |
|---|---|---|---|---|
| `perf_budget.lua` budget scenarios in `tests/perf.lua` (kit 78) | CHANGELOG v1.137.0, *Frame-budget helpers* | `tests/perf.lua` | adopt: PL-R-PremadeGroupsFilterExtension | additive |
| `D:OpenTimer` / `D:WatchLongFrames` / `D.TimingSection` (DebugLogTiming 1) | CHANGELOG, *The frame stepper, the loading state and the open timer* | `core/DebugLogSetup.lua`, window opens | adopt: PL-R-PremadeGroupsFilterExtension (where the audit lists it) | additive |
| `Stepper` / `Stepper.WhenIdle` for work over 5 ms a frame or at login/PEW | same, and *The font preload runs in idle time* | per audit fix list | adopt: PL-R-PremadeGroupsFilterExtension (where the audit lists it) | replaces host code where it exists |
| `fontPreload = "idle"`, `skinPickerWarm = "idle"` in the Options descriptor | CHANGELOG, X-7 and X-8 sections | `settings/OptionsSetup.lua` | adopt: PL-R-PremadeGroupsFilterExtension (X-7/X-8 rollout) | additive (suite counting timers adjusts) |
| `keep = true`, `O.ViewSwitch`, `O.ForgetTabs` (OptionsTabbed 4) | CHANGELOG, *Kept tabs* | tabbed settings pages | adopt: PL-R-PremadeGroupsFilterExtension (X-1 rollout) | additive |
| `stepReports = true` + `D:CancelReport()` in standDown (DebugLog 26) | CHANGELOG, *A long report fills a step a frame* | `core/DebugLogSetup.lua`, `core/PGFE.lua` | adopt: PL-R-PremadeGroupsFilterExtension (X-9 rollout, if a report can pass 100 lines) | additive |
| `W.SearchBox` clear mark + debounce | CHANGELOG, *The search box's clear mark*, *typing debounce* | none today (the addon has no search box) | adopt: PL-R-PremadeGroupsFilterExtension only if its audit rows name one | n/a |
| `W.VirtualList` (WidgetsVirtualList 1) | CHANGELOG, *A virtual list* | a list built frame-per-row, if any | adopt: PL-R-PremadeGroupsFilterExtension (X-6 rollout, where the audit lists it) | replaces host code |
| `W.LoadingState` (WidgetsLoading 1) | CHANGELOG, the stepper section | a view that waits, if any | adopt: PL-R-PremadeGroupsFilterExtension (where the audit lists it) | additive |

## C. Whole-module adoption

- `LibKa0s-ForeverDB-1.0` scheduler (`ScheduleLoad`/`RequestLoad`): settled, not applicable. The addon is
  Retail-only (`../WowAddonStandards/standards/ADDONS.md` row: Clients `Retail`) and reads no ForeverDB.
- `LibKa0s-Verdict-1.0`, `LibKa0s-IconBrowser-1.0`, `LibKa0s-Feed-1.0`: not consumed, unchanged premise; deferred,
  out of scope for this run.
