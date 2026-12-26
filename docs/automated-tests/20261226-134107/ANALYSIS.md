# Analysis — 20261226-134107

- **Addon:** PremadeGroupsFilterExtension 2.1.1 → 2.2.0 (release run)
- **Verdict:** green
- **Commit:** 1fe5e26 (master)
- **Previous run:** 20261226-111059 (the 2.1.1 release run)

## Headline

This is the release run for 2.2.0 (`release` is `2.2.0` in [`manifest.json`](manifest.json)), and all six
release gates passed on a clean tree: lint 0/0 over 84 files, 709 of 710 cases passed with 1 skip and 0
failures, 6 perf scenarios plus 28 of 28 frame-budget checks within budget, no function above CCN 15,
`blindFiles` 0 and `crashedFiles` 0. The addon is `Retail` only, so there is one profile and no Forever run.

The release ships the same code as the 2.1.1 run. The owner ruled on 2026-12-26 that every addon ships as
2.2.0, so the untagged 2.1.1 is re-versioned to 2.2.0. The only commits since the previous run are the 2.1.1
bump itself (a8337bb) and the pre-release record (1fe5e26). The range since 2.1.0 is unchanged: the
performance and library pass on the Blocked Leaders page and the debug console, the window-title change
(65212de) and six LibKa0s re-vendors (v1.137.0 to v1.142.0). The addon holds the performance-§12
no-combat-path exemption.

## Suites

| Suite | Status | Result | Artifact | Moved since 20261226-111059 |
|---|---|---|---|---|
| lint | pass | 0 warnings / 0 errors in 84 files | [`lint.txt`](lint.txt) | none |
| tests | pass | 709 passed, 1 skipped, 0 failed, 710 total | [`tests.txt`](tests.txt) · [`test-cases.md`](test-cases.md) | none |
| perf | pass | 6 scenarios; frame budgets 28 of 28 within | [`perf.txt`](perf.txt) · [`perf.json`](perf.json) | timings only (run-to-run noise) |
| complexity | pass | see below | [`complexity.txt`](complexity.txt) | none |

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

The single `tests` skip is the same kit-contract case as in the previous runs, a pre-existing condition, not
a regression.

## What moved

The range is `6352246..1fe5e26`: the 2.1.1 version bump and the pre-release record, no code change.

- **lint**: 84 files, 0 warnings / 0 errors, unchanged.
- **tests**: 710 total, 709 passed, 1 skipped, unchanged.
- **perf**: the same six scenarios and 28 frame-budget checks, all within budget; only the timings moved.
- **complexity**: every figure unchanged (NLOC 14928, 2110 functions, max CCN 15, 0 warnings, 0 band,
  over-cap, blind or crashed files).

## Complexity watch list

### Functions `lizard` warned on

None.

### Files by `layout-§1` band

None.

## Preview and simulation data

- **Answer:** Refreshed (carried from the 2.1.1 release run the same day, nothing has changed since)
- **Asked:** 2026-12-26, by `/dev-copilot:bump-version` (the owner delegated the answer to the lead)
- **Files reviewed:**
  - Test-mode data: `core/SkinSetup.lua`, `tests/test_sample_names.lua`, `tests/test_testmode.lua`
  - Simulator: none (the addon has no simulator)
  - Suites: `tests/test_testmode.lua`
  - Dropped from the name match: `media/screenshots/showcase/social-preview.png` (an image, not data).
- **Commits since `2.1.0-release` touching them:** 0, against 13 that touched `core/`, `modules/` or
  `settings/` (the 13th is the 2.1.1 version bump).
- **Note:** the 2026-12-26 re-look (`docs/test-sim/2026-12-26/`) found one P3 row: three signed smoke rows
  still named the panel *Ka0s Premade Groups Filter Extension* after WT-PGFE (65212de). TS3-1 (99430af)
  amended their wording to the bare-name title; the test mode itself has no placeholder data by ruling
  (R7-PG). The re-version adds no display element, so the re-look stands.

## Showcase

Showcase: captured at 4aa7a82 (2026-12-13), 20 UI commits since

Re-run /dev-copilot:wow-screenshot-showcase to refresh the screenshots.

## Actions

None for the release.
