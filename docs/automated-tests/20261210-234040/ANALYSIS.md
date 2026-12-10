# Analysis — 20261210-234040

- **Addon:** PremadeGroupsFilterExtension 1.0.0 → 2.0.0 (release run, `manifest.json` `"release": "2.0.0"`)
- **Verdict:** green
- **Commit:** b6a7d96 (feat/2026-12-10-release-2.0.0)
- **Previous run:** 20261209-220358 (2612d8e)

## Headline

Green on all four suites. This is the release run for 2.0.0. The manifest still reads `addonVersion` 1.0.0 because the gate runs before any file is bumped. Every figure the gate reads matches the previous run: lint 0/0, 639 passed with 1 skipped and 0 failed, perf `pass` on 6 scenarios, and complexity at 0 warnings with max CCN 15. The run is sighted (`blindFiles` 0, `crashedFiles` 0). `/dev-copilot:bump-version` evaluated all six release gates from this `manifest.json` and they passed. Nothing to act on.

## Suites

Every row links its artifact. The run used the Retail profile only. The roster's Clients value for this addon is `Retail`, so no Forever run is owed (`clients-§6`).

| Suite | Status | Result | Artifact | Moved since 20261209-220358 |
|---|---|---|---|---|
| lint | pass | 0 warnings / 0 errors in 78 files | [`lint.txt`](lint.txt) | unchanged |
| tests | pass | 639 passed, 1 skipped, 0 failed, 640 total | [`tests.txt`](tests.txt) · [`test-cases.md`](test-cases.md) | unchanged |
| perf | pass | 6 scenarios | [`perf.txt`](perf.txt) · [`perf.json`](perf.json) | unchanged (api/iter and bytes/iter identical) |
| complexity | pass | see below | [`complexity.txt`](complexity.txt) | unchanged |

**Complexity is reported in full.** Every value comes from `manifest.json`'s `suites.complexity`.

| Metric | Value |
|---|---|
| Total NLOC | 12531 |
| Functions | 1796 |
| Avg NLOC / function | 6.1 |
| Avg CCN | 2.1 |
| Max CCN | 15 |
| Avg tokens / function | 55.4 |
| Warnings (CCN > 15) | 0 |
| Warning rate (`Fun Rt` / `nloc Rt`) | 0.00 / 0.00 |
| Files in the 1000–1500 band | 0 |
| Files over the 1500 cap | 0 |
| Blind files (parity mismatch) | 0 |
| Crashed files (lizard raised) | 0 |

The run is sighted. The function at the maximum is still `Apply.Run` (`modules/Apply.lua:64-96`, CCN 15, [`complexity.txt`](complexity.txt)), at the threshold and not over it.

**tests: one standing skip.** [`tests.txt`](tests.txt) line 563: `diagnostics contract: an addon that opts out lands the report and leaves logging off`. It skips because this addon keeps the default (`Kit.diagnostics.enablesLogging` is not false). It is the same single skip as in every earlier row of `RESULTS.md`, and it is counted in neither passed nor failed.

## What moved

Eleven commits separate this run from the previous one (`2612d8e` → `b6a7d96`): the previous run's `AT:` record, the owner's smoke sign-off (`SM:`), two LibKa0s re-vendors (v1.130.1 and v1.131.0), the README title and clients pass (`CRT-05 + CRT-06`), the Interface bump to 120107 (`IF-01`), and their merge commits. None of them changed an authored `.lua` file outside `libs/` and `tests/_kit/`, which is why no addon figure moved.

- **lint:** unchanged, 0/0 over 78 files. The exclusions are unchanged (`libs/`, `docs/audits/`, `docs/reviews/`, `docs/revendor/`, `_dev/`, `tests/_kit/`).
- **tests:** unchanged, 640 cases: 639 passed, 1 skipped, 0 failed. [`test-cases.md`](test-cases.md) matches `docs/test-cases.md` at HEAD byte for byte. `RESULTS.md` notes the count has been flat at 640 across the last three runs; those runs span a polish pass and two re-vendors that added no addon behavior, so the flat count is expected here.
- **perf:** unchanged. All six scenarios read the same api/iter and bytes/iter as the previous run: `envNoPR` (1.00, 80.1), `envWithPR` (0.00, 0.0), `envStoodDown` (0.00, 0.0), `searchRowPaint` (4.00, 81.3), `applicantRowPaint` (4.00, 81.1), `combatEvents` (92.00, 18097.1). Timings are for orientation only and are not compared across runs.
- **complexity:** unchanged. NLOC 12531, 1796 functions, averages NLOC 6.1, CCN 2.1, tokens 55.4, max CCN 15, 0 warnings, 0 files in either band.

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
- **Asked:** 2026-12-10, by `/dev-copilot:bump-version` (owner answer given in conversation)
- **Files reviewed:**
  - Test-mode data: `core/SkinSetup.lua` (the `PREVIEW` table at line 294); `tests/test_sample_names.lua` (name match)
  - Simulator scenarios: none. The addon ships no simulator; `docs/testing.md` and `docs/scope.md` record why (TS-3).
  - Suites: `tests/test_testmode.lua`
- **Commits since the previous release touching them:** 38 (since tag `1.0.0-release`), against 82 that touched `core/`, `modules/` or `settings/`
- **Note:** Refreshed by the 2026-12-09 test-sim pass (`docs/test-sim/2026-12-09/`). Its fix commit that touched the discovered files is 536d666 (TS-1: the panel alone carries the test strip, `tests/test_testmode.lua`). The pass's other two fix commits touched none of the discovered files: bbf0a22 (TS-2: the Region tags preview line shows the unknown realm's mark, `modules/RegionTags.lua` and `settings/Panel.lua`) and 1b1ba48 (TS-3: records the test mode in scope and why no simulator ships, docs only).

## Actions

None.
