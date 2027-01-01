# Analysis — 20270101-025814

- **Addon:** PremadeGroupsFilterExtension 2.2.0 → 2.3.0 (release run)
- **Verdict:** green
- **Commit:** a8d2c2e (feat/2026-12-30-pre-release)
- **Previous run:** 20261226-134107 (the 2.2.0 release run)

## Headline

This is the release run for 2.3.0 (`release` is `2.3.0` in [`manifest.json`](manifest.json)), made before the
version bump on a clean tree. **The release gate passed**, and there is nothing to act on. The addon gained 36
test cases and 918 lines of code since the 2.2.0 run, and it did not get denser: average CCN, average NLOC and
max CCN are where they were. The addon is Retail only, so there is one client profile and no Forever run.

| Gate | Result | Detail |
|---|---|---|
| Lint | PASS | 0 warnings / 0 errors in 84 files |
| Tests | PASS | 0 failed of 746 (745 passed, 1 skipped) |
| Perf | PASS | 6 scenarios, 28 of 28 frame budgets within |
| Complexity | PASS | ran; lizard 1.24.0 |
| CCN <= 15 | PASS | 0 functions over 15, max CCN 15 |
| Sighted | PASS | blindFiles 0, crashedFiles 0 |

## Suites

| Suite | Status | Result | Artifact | Moved since 20261226-134107 |
|---|---|---|---|---|
| lint | pass | 0 warnings / 0 errors in 84 files | [`lint.txt`](lint.txt) | none |
| tests | pass | 745 passed, 1 skipped, 0 failed, 746 total | [`tests.txt`](tests.txt) · [`test-cases.md`](test-cases.md) | +36 cases, all passing |
| perf | pass | 6 scenarios, budgets 28/28 | [`perf.txt`](perf.txt) · [`perf.json`](perf.json) | five checks draw or print more, below |
| complexity | pass | see below | [`complexity.txt`](complexity.txt) | totals up, averages flat |

| Metric | Value |
|---|---|
| Total NLOC | 15846 |
| Functions | 2236 |
| Avg NLOC / function | 6.3 |
| Avg CCN | 2.1 |
| Max CCN | 15 |
| Avg tokens / function | 56.9 |
| Warnings (CCN > 15) | 0 |
| Warning rate (`Fun Rt` / `nloc Rt`) | 0.00 / 0.00 |
| Files in the 1000–1500 band | 0 |
| Files over the 1500 cap | 0 |
| Blind files (parity mismatch) | 0 |
| Crashed files (lizard raised) | 0 |

The one skipped case was not measured: *diagnostics contract: an addon that opts out lands the report and leaves
logging off*. This addon keeps the kit's default, so its report turns logging on, and the case above it in
[`tests.txt`](tests.txt) holds that side of the contract. The last run also had one skip.

## What moved

84 commits separate the two measured trees (`1fe5e26..a8d2c2e`).

- **lint**: unchanged, 84 files at 0/0.
- **tests**: 710 to 746. Most of the new cases cover the debug lines, the diagnostics report's `pgf` section,
  secret leader names and the *Tool window scale* row. The rest are in the bundle's inventory,
  [`test-cases.md`](test-cases.md).
- **perf**: no scenario's API count moved. Five frame-budget checks do more work, each because the addon now draws
  or prints more, and each had its ceiling raised with a dated note in `tests/perf.lua`, except where the old one
  still fits. No time budget changed.

  | Check | 20261226-134107 | This run | Why |
  |---|---|---|---|
  | `tabWindow` | 99018 bytes, 7 widgets | 109722 bytes, 8 widgets | the *Tool window scale* row |
  | `tabMasterControls` | 149090 bytes | 155170 bytes | the default sentence in the rows' tooltips |
  | `generalFirstOpen` | 234354 bytes | 235474 bytes | within its old ceiling of 238000 |
  | `reportList` | 26252 bytes, 33 lines | 27318 bytes, 34 lines | one more row in `/pgfe list` |
  | `reportDiagnostics` | 257674 bytes, 113 API calls, 47 lines | 272386 bytes, 129 API calls, 53 lines | the test mode line and the `pgf` section |

  Largest time per window kind: 3.348 ms of 100 for an open (`panelFirstOpen`), 1.231 ms of 32 for a transition
  (`blocklistRemove200`), 1.654 ms of 32 for a frame (`reportDiagnostics`), 0.105 ms of 32 for a repaint
  (`panelRepaint`) and 0.386 ms of 10 for a step (`reportBlocklistFill`). Every check also holds counts (bytes,
  frames and widgets, with API calls, binds, lines or steps where they apply), so none passed on time alone.
- **complexity**: NLOC 14928 to 15846 and functions 2110 to 2236. Average NLOC stays 6.3, average CCN 2.1 and max
  CCN 15; average tokens went from 56.4 to 56.9. The addon grew and did not get more tangled.

The addon holds the performance-§12 no-combat-path exemption (`docs/ARCHITECTURE.md`, *Documented deviations*). It
ships `tests/perf.lua` anyway, so perf is a measured pass here and four suites cover this release. The mocks
understate what a frame costs in the client.

## Complexity watch list

### Functions `lizard` warned on

| Function | CCN | Location | Disposition |
|---|---|---|---|

None.

### Files by `layout-§1` band

| Band | File | LOC | Disposition |
|---|---|---|---|

None.

## Preview and simulation data

- **Answer:** Current
- **Asked:** 2027-01-01, by `/dev-copilot:wow-pre-release`. Read from `docs/test-sim/2026-12-31-2/`, the third look
  of this release.
- **Files reviewed:**
  - Test mode: `settings/Schema.lua` (the session row `state.testMode`), `modules/Panel.lua`,
    `modules/PanelRows.lua`. It has no data set, by ruling R7-PG: it shows the panel with the player's own filters.
  - Simulator: none.
  - Suites: `tests/test_testmode.lua`, `tests/test_fade.lua`, `tests/test_window_titles.lua`,
    `tests/test_presets.lua`, `tests/test_skin_eui.lua`, `tests/test_sample_names.lua`,
    `tests/test_diagnostics.lua`.
- **Commits since `2.2.0-release` touching them:** 15, merges not counted (8 of them in the three code files).
- **Note:** the newest look found nothing to fix: no P1, P2 or P3 row, and none left open. The two earlier looks of
  this release added suite cases, smoke steps and text (910a806, 3aef80e) and changed no test data. The owner
  answered no to `SIM:2026-12-14:TS-9` on 2026-12-31. One commit after the newest look touches addon code, a8d2c2e,
  and it corrects a comment in `settings/Blocklist.lua`.

## Actions

None.
