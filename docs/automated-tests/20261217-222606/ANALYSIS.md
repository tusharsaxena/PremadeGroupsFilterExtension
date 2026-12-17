# Analysis — 20261217-222606

- **Addon:** PremadeGroupsFilterExtension 2.0.0 → 2.1.0 (release run, `manifest.json` `"release": "2.1.0"`)
- **Verdict:** green
- **Commit:** f544fb7 (feat/2026-12-17-release-2.1.0)
- **Previous run:** 20261210-234040 (b6a7d96)

## Headline

Green on all four suites. This is the release run for 2.1.0. The manifest still reads `addonVersion` 2.0.0 because the gate runs before any file is bumped. Lint is 0/0 over 83 files, 695 tests passed with 1 skipped and 0 failed, perf `pass` on 6 scenarios, and complexity at 0 warnings with max CCN 15. The run is sighted (`blindFiles` 0, `crashedFiles` 0). `/dev-copilot:bump-version` evaluated all six release gates from this `manifest.json` and they passed. This was the second gate run of the day: the first was refused on perf (see *What moved*). Nothing to act on beyond the showcase nudge.

## Suites

Every row links its artifact. The run used the Retail profile only. The roster's Clients value for this addon is `Retail`, so no Forever run is owed (`clients-§6`).

| Suite | Status | Result | Artifact | Moved since 20261210-234040 |
|---|---|---|---|---|
| lint | pass | 0 warnings / 0 errors in 83 files | [`lint.txt`](lint.txt) | files 78 → 83 |
| tests | pass | 695 passed, 1 skipped, 0 failed, 696 total | [`tests.txt`](tests.txt) · [`test-cases.md`](test-cases.md) | 640 → 696 cases |
| perf | pass | 6 scenarios | [`perf.txt`](perf.txt) · [`perf.json`](perf.json) | unchanged (api/iter and bytes/iter identical) |
| complexity | pass | see below | [`complexity.txt`](complexity.txt) | grew with the code; averages flat or near flat |

**Complexity is reported in full.** Every value comes from `manifest.json`'s `suites.complexity`.

| Metric | Value |
|---|---|
| Total NLOC | 14284 |
| Functions | 2012 |
| Avg NLOC / function | 6.3 |
| Avg CCN | 2.1 |
| Max CCN | 15 |
| Avg tokens / function | 57.1 |
| Warnings (CCN > 15) | 0 |
| Warning rate (`Fun Rt` / `nloc Rt`) | 0.00 / 0.00 |
| Files in the 1000–1500 band | 0 |
| Files over the 1500 cap | 0 |
| Blind files (parity mismatch) | 0 |
| Crashed files (lizard raised) | 0 |

The run is sighted. The function at the maximum is still `Apply.Run` (`modules/Apply.lua:64-96`, CCN 15, [`complexity.txt`](complexity.txt)), at the threshold and not over it, and it is the only function at 15.

**tests: one standing skip.** [`tests.txt`](tests.txt) line 619: `diagnostics contract: an addon that opts out lands the report and leaves logging off`. It skips because this addon keeps the default (`Kit.diagnostics.enablesLogging` is not false). It is the same single skip as in every earlier row of `RESULTS.md`, and it is counted in neither passed nor failed.

## What moved

66 commits separate this run from the previous one (`b6a7d96` → `f544fb7`), the whole 2.0.0 → 2.1.0 cycle: the leader blocklist (PGFE-3), presets that keep Premade Groups Filter's Dungeons settings (PGFE-27), the EllesmereUI checkbox accent (PGFE-28), the window fade (FF-2), re-vendors to LibKa0s v1.132.0, v1.133.0, v1.134.0 and v1.135.0, two test/sim passes (TS, TS2), doc syncs and smoke records.

**The first gate run was refused.** The first `--release 2.1.0` run on 2026-12-17 came back amber on perf: `combatEvents` read 18193.1 bytes/iter against its 18122 ceiling. The record is in Ka0sAddonsCommonTasks `docs/2026-12-17-RELEASE_2_1_0/inputs/gate-run-1-refused/PremadeGroupsFilterExtension/`. One commit cleared it before this run:

- `f544fb7` REL-FIX: combatEvents back under its ceiling. The 96 extra bytes came from the test mock, not the addon: the kit's base mock frame defines no `IsProtected`, so each read the fader made returned a fresh closure. The suite now gives the built panel an `IsProtected` that answers false. No ceiling and no addon code changed.

- **lint:** 0/0, over 83 files (was 78). The five new files are the cycle's new modules, settings and suites. The exclusions are unchanged (`libs/`, `docs/audits/`, `docs/reviews/`, `docs/revendor/`, `_dev/`, `tests/_kit/`).
- **tests:** 640 → 696 cases, 639 → 695 passed, 1 skipped, 0 failed. The growth is the blocklist, preset, accent and fade suites and the two test/sim passes. [`test-cases.md`](test-cases.md) matches `docs/test-cases.md` at HEAD byte for byte.
- **perf:** unchanged. All six scenarios read the same api/iter and bytes/iter as the previous run: `envNoPR` (1.00, 80.1), `envWithPR` (0.00, 0.0), `envStoodDown` (0.00, 0.0), `searchRowPaint` (4.00, 81.3), `applicantRowPaint` (4.00, 81.1), `combatEvents` (92.00, 18097.1). The blocklist's env field and the fade added nothing to the measured paths. Timings are for orientation only and are not compared across runs.
- **complexity:** NLOC 12531 → 14284 and functions 1796 → 2012, from the new code. Avg NLOC 6.1 → 6.3, avg tokens 55.4 → 57.1, avg CCN 2.1 unchanged, max CCN 15 unchanged, 0 warnings, 0 files in either band.

## Complexity watch list

**Functions `lizard` warned on:**

| Function | CCN | Location | Disposition |
|---|---|---|---|

None.

**Files by `layout-§1` band:**

| Band | File | LOC | Disposition |
|---|---|---|---|

None.

Nothing newly crossed. The functions table is empty by construction, since the release gate holds zero CCN > 15.

## Preview and simulation data

- **Answer:** Refreshed
- **Asked:** 2026-12-17, by `/dev-copilot:bump-version` (owner answer given in conversation, for all 21 addons)
- **Files reviewed:**
  - Test-mode data: `core/SkinSetup.lua` (the `PREVIEW` table at line 295); `tests/test_sample_names.lua` (name match)
  - Simulator scenarios: none. The addon ships no simulator; `docs/testing.md` and `docs/scope.md` record why.
  - Suites: `tests/test_testmode.lua`
  - Dropped from the heuristic's list: `media/screenshots/showcase/social-preview.png` (a showcase image, matched on its name only)
- **Commits since the previous release touching them:** 2 (since tag `2.0.0-release`), against 6 that touched `core/`, `modules/` or `settings/`
- **Note:** Refreshed by the 2026-12-16 pre-release test/sim pass (`docs/test-sim/2026-12-16/`): 716f146 (TS2-0, the re-look), b5af689 (TS2-1), f537872 (TS2-2), 5522967 (TS2-3), 5ecd096 (TS2-4) and c0e4665 (TS2-5). Its cases landed in `tests/test_fade.lua`, which the name heuristic does not match, so they do not show in the count above. The 2026-12-14 pass (`docs/test-sim/2026-12-14/`, TS-1 to TS-8) covered the blocklist, preset and accent features earlier in the cycle.

## Showcase

Showcase: captured at 4aa7a82 (2026-12-13), 6 UI commits since. Re-run /dev-copilot:wow-screenshot-showcase to refresh the screenshots.

## Actions

1. Refresh the CurseForge screenshots with `/dev-copilot:wow-screenshot-showcase`: six UI commits (the blocklist page, the checkbox accent, the fade) landed after the 2026-12-13 captures. New here; not a gate.
