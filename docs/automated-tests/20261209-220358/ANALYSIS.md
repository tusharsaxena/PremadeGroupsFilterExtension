# Analysis — 20261209-220358

- **Addon:** PremadeGroupsFilterExtension 1.0.0
- **Verdict:** green
- **Commit:** 2612d8e (feat/2026-12-09-addon-polish)
- **Previous run:** 20261209-182041 (1376923)

## Headline

Green on all four suites. This run checks the release gate after one fix (labeled `release gate`, `manifest.json` `"label"`). It is not a release run: `"release": null`, because no version was bumped. The previous run's one blocker is cleared. `combatEvents` reads 18097.1 bytes/iter again, under its unchanged 18122-byte ceiling, so perf is back to `pass`. Complexity still has 0 warnings and a max CCN of 15. On these figures the release gate (all four suites pass and `suites.complexity.warnings == 0`) would pass. That gate is still `/dev-copilot:bump-version`'s to evaluate from the release run's own manifest.

## Suites

Every row links its artifact. The run used the Retail profile only. The roster's Clients value for this addon is `Retail`, so no Forever run is owed (`clients-§6`).

| Suite | Status | Result | Artifact | Moved since 20261209-182041 |
|---|---|---|---|---|
| lint | pass | 0 warnings / 0 errors in 78 files | [`lint.txt`](lint.txt) | unchanged |
| tests | pass | 639 passed, 1 skipped, 0 failed, 640 total | [`tests.txt`](tests.txt) · [`test-cases.md`](test-cases.md) | unchanged |
| perf | pass | 6 scenarios, 0 assertions failed | [`perf.txt`](perf.txt) · [`perf.json`](perf.json) | fail → pass; `combatEvents` 18193.1 → 18097.1 bytes/iter |
| complexity | pass | see below | [`complexity.txt`](complexity.txt) | NLOC +1, functions +1 |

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

The run is sighted (`blindFiles` 0, `crashedFiles` 0). The function at the maximum is still `Apply.Run` (`modules/Apply.lua:64-96`, CCN 15, [`complexity.txt`](complexity.txt)). That is at the threshold, not over it.

**perf: pass. The previous run's failure was in the harness, not the addon.** [`perf.txt`](perf.txt) shows `combatEvents` at 18097.1 bytes/iter and 92.00 api/iter, the figures the ceiling table in `tests/perf.lua` pins. The other five scenarios read the same as in the previous run. The 96 bytes the previous run reported were bisected across 743543b..33b1b94 by running `tests/perf.lua` on each commit's archived tree. They read 18097.1 through a440575 and 18193.1 from 2df7315 on. 2df7315 is the Core.PixelStop adoption, which predates this polish run's base. That commit added a pixel re-lay check to `Panel.UpdateVisibility`, and the check reads `UIParent:GetEffectiveScale`. The base test mock does not define that method on UIParent. Its metatable answers every read of a capitalized name with a fresh closure, so each `PLAYER_ENTERING_WORLD` was charged two of the mock's closures, 96 bytes. The client answers a number and allocates nothing. Commit 2612d8e gives the perf harness's UIParent a `GetEffectiveScale` that returns 1, in `tests/perf.lua` only. That is the scale the mock's own frames already return, so the docked scale still reads 1 and the code path is unchanged. The ceiling was not moved, and no shipping file changed.

**tests: one standing skip.** [`tests.txt`](tests.txt): `diagnostics contract: an addon that opts out lands the report and leaves logging off`. It skips because this addon keeps the default. It is the same single skip as in every earlier row of `RESULTS.md`, and it is counted in neither passed nor failed.

## What moved

Two commits separate this run from the previous one (`1376923` → `2612d8e`): the previous run's own `AT:` record (ef96460) and the `RG:` perf-harness fix (2612d8e).

- **lint:** unchanged, 0/0 over 78 files. The exclusions are unchanged (`libs/`, `docs/audits/`, `docs/reviews/`, `docs/revendor/`, `_dev/`, `tests/_kit/`).
- **tests:** unchanged, 640 cases: 639 passed, 1 skipped, 0 failed. [`test-cases.md`](test-cases.md) matches `docs/test-cases.md` at HEAD byte for byte, so neither moves.
- **perf:** fail → pass. `combatEvents` went from 18193.1 to 18097.1 bytes/iter, and api/iter held at 92.00. `envNoPR` (80.1, 1.00), `envWithPR` (0.0, 0.00), `envStoodDown` (0.0, 0.00), `searchRowPaint` (81.3, 4.00) and `applicantRowPaint` (81.1, 4.00) are unchanged. Timings are for orientation only and are not compared across runs.
- **complexity:** NLOC 12530 → 12531 and functions 1795 → 1796. Both come from the one-line `GetEffectiveScale` stub added to `tests/perf.lua`. The averages (NLOC 6.1, CCN 2.1, tokens 55.4), max CCN 15, warnings 0 and the band counts did not move.

## Complexity watch list

**Functions `lizard` warned on:**

| Function | CCN | Location | Disposition |
|---|---|---|---|

None.

**Files by `layout-§1` band:**

| Band | File | LOC | Disposition |
|---|---|---|---|

None.

Both tables are empty, so there is no Disposition to rule on.

## Actions

1. **Side finding `PGFE-SD-1`** (the 2026-12-09 polish plan) is closed by 2612d8e. It had no deviation ID or GitHub issue in the addon.
2. **Preview and simulation data:** this is a non-release run, so the section is omitted (`automated-tests-§5`). The release run written through `/dev-copilot:bump-version` still owes the preview-mode re-look, including the test-sim commits 536d666 and bbf0a22 that the previous run's analysis named.
3. **`PGFE-RM-1`** (the stale `L.CLEAR_TOOLTIP`, `locales/enUS.lua:192`) does not block the release gate and is not addressed here. It stays open in the polish plan.
