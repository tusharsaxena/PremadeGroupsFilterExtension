# Analysis — 20261226-111059

- **Addon:** PremadeGroupsFilterExtension 2.1.0 → 2.1.1 (release run)
- **Verdict:** green
- **Commit:** 6352246 (master)
- **Previous run:** 20261217-222606 (the 2.1.0 release run)

## Headline

This is the release run for 2.1.1 (`release` is `2.1.1` in [`manifest.json`](manifest.json)), and all six
release gates passed on a clean tree: lint 0/0 over 84 files, 709 of 710 cases passed with 1 skip and 0
failures, 6 perf scenarios plus 28 of 28 frame-budget checks within budget, no function above CCN 15,
`blindFiles` 0 and `crashedFiles` 0. The addon is `Retail` only, so there is one profile and no Forever run.

The range since 2.1.0 is a performance and library pass on the Blocked Leaders page and the debug console
(the virtual list, the kept sort, stepped reports, open timers), the window-title change (65212de) and six
LibKa0s re-vendors (v1.137.0 to v1.142.0). The addon holds the performance-§12 no-combat-path exemption.

## Suites

| Suite | Status | Result | Artifact | Moved since 20261217-222606 |
|---|---|---|---|---|
| lint | pass | 0 warnings / 0 errors in 84 files | [`lint.txt`](lint.txt) | files 83 → 84 |
| tests | pass | 709 passed, 1 skipped, 0 failed, 710 total | [`tests.txt`](tests.txt) · [`test-cases.md`](test-cases.md) | total 696 → 710 (+14); skip count unchanged at 1 |
| perf | pass | 6 scenarios; frame budgets 28 of 28 within | [`perf.txt`](perf.txt) · [`perf.json`](perf.json) | frame budgets new to the bundle (6612e9d) |
| complexity | pass | see below | [`complexity.txt`](complexity.txt) | NLOC +644, functions +98; max CCN unchanged at 15 |

| Metric | Value |
|---|---|
| Total NLOC | 14928 |
| Functions | 2110 |
| Avg NLOC / function | 6.3 |
| Avg CCN | 2.1 |
| Max CCN | 15 |
| Avg tokens / function | 56.4 |
| Warnings (CCN > 15) | 0 |
| Warning rate (`Fun Rt`) | 0.00 |
| Files in the 1000–1500 band | 0 |
| Files over the 1500 cap | 0 |
| Blind files (parity mismatch) | 0 |
| Crashed files (lizard raised) | 0 |

Complexity is sighted (`blindFiles` 0) and fully measured (`crashedFiles` 0).

The single `tests` skip is the same kit-contract case as in the previous run, a pre-existing condition, not
a regression.

## What moved

The range is `f544fb7..6352246`.

- **lint**: 83 → 84 files, 0 warnings / 0 errors as before.
- **tests**: 696 → 710 total, 695 → 709 passed. The new cases came with the frame-budget suite (6612e9d),
  the Blocked Leaders virtual list and its note fix (398f5fc, e3c6bb7), the kept sort (0e85d15), stepped
  reports and the queued diagnostics line (dd0df31, 3014092) and the open timers (c6b4cfe).
- **perf**: the six scenarios are recorded in [`perf.txt`](perf.txt); the 28 frame-budget checks are new in
  this bundle and all within budget.
- **complexity**: NLOC 14284 → 14928 and functions 2012 → 2110. Avg NLOC unchanged at 6.3, avg CCN
  unchanged at 2.1, max CCN unchanged at 15. Warnings, band files, over-cap files, blind files and crashed
  files all stayed at 0.

## Complexity watch list

### Functions `lizard` warned on

None.

### Files by `layout-§1` band

None.

## Preview and simulation data

- **Answer:** Refreshed
- **Asked:** 2026-12-26, by `/dev-copilot:bump-version` (the owner delegated the answer to the lead)
- **Files reviewed:**
  - Test-mode data: `core/SkinSetup.lua`, `tests/test_sample_names.lua`, `tests/test_testmode.lua`
  - Simulator: none (the addon has no simulator)
  - Suites: `tests/test_testmode.lua`
  - Dropped from the name match: `media/screenshots/showcase/social-preview.png` (an image, not data).
- **Commits since `2.1.0-release` touching them:** 0, against 12 that touched `core/`, `modules/` or
  `settings/`.
- **Note:** the 2026-12-26 re-look (`docs/test-sim/2026-12-26/`) found one P3 row: three signed smoke rows
  still named the panel *Ka0s Premade Groups Filter Extension* after WT-PGFE (65212de). TS3-1 (99430af)
  amended their wording to the bare-name title; the test mode itself has no placeholder data by ruling
  (R7-PG).

## Showcase

Showcase: captured at 4aa7a82 (2026-12-13), 19 UI commits since

Re-run /dev-copilot:wow-screenshot-showcase to refresh the screenshots.

## Actions

None for the release.
