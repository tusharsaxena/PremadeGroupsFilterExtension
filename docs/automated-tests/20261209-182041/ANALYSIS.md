# Analysis — 20261209-182041

- **Addon:** PremadeGroupsFilterExtension 1.0.0
- **Verdict:** amber
- **Commit:** 1376923 (feat/2026-12-09-addon-polish), clean
- **Previous run:** 20261104-042256 (ba5a536)

## Headline

Amber, because of perf alone. Lint is 0/0 over 78 files and 639 of 640 cases pass, with the one standing skip and 0 failed. The `combatEvents` scenario allocates 18193.1 bytes/iter against the 18122-byte ceiling `tests/perf.lua` pins for it, so the perf suite reports `fail`. Lint and tests gate the commit and both pass. Perf gates the tag, so this has to be fixed or re-measured with a stated reason before the next release. Complexity is clean: 0 warnings, max CCN 15, and the CCN-18 function and the band file from the previous run are both gone.

## Suites

Every row links its artifact. This run is a non-release run (`manifest.json`: `"release": null`), on the Retail profile only: the roster's Clients value for this addon is `Retail`, so no Forever run is owed (`clients-§6`).

| Suite | Status | Result | Artifact | Moved since 20261104-042256 |
|---|---|---|---|---|
| lint | pass | 0 warnings / 0 errors in 78 files | [`lint.txt`](lint.txt) | files 72 → 78; still 0/0 |
| tests | pass | 639 passed, 1 skipped, 0 failed, 640 total | [`tests.txt`](tests.txt) · [`test-cases.md`](test-cases.md) | total 521 → 640 (+119); passed 520 → 639; skip unchanged at 1 |
| perf | **fail** | 6 scenarios; 1 assertion failed (`combatEvents` over its byte ceiling) | [`perf.txt`](perf.txt) · [`perf.json`](perf.json) | pass → fail; see below |
| complexity | pass | see below | [`complexity.txt`](complexity.txt) | warnings 1 → 0; max CCN 18 → 15; band files 1 → 0 |

**Complexity is reported in full.** Every value is from `manifest.json`'s `suites.complexity`.

| Metric | Value |
|---|---|
| Total NLOC | 12530 |
| Functions | 1795 |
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

The run is sighted (`blindFiles` 0, `crashedFiles` 0). The one function at the maximum is `Apply.Run` (`modules/Apply.lua:64-96`, CCN 15, [`complexity.txt`](complexity.txt)). That is at the threshold, not over it, so it is not a warning, but one more decision in it would put it on the list.

**perf: fail (regression since the previous run's pin).** [`perf.txt`](perf.txt) ends with `1 assertion FAILED: combatEvents allocated 18193.1 bytes/iter, over its 18122-byte ceiling`. The ceiling table in `tests/perf.lua` (lines 34-42 and 59-62) records 18097.1 bytes/iter as the measured figure when the ceiling was last set at PGE-51 (743543b, 2026-12-08). The ceiling is that figure plus 25 bytes. The run is 96 bytes over the recorded figure and 71 over the ceiling. A second bounded run of `tests/perf.lua` from the same clean tree, outside the bundle, read 18193.1 again, so the result is deterministic and not noise. `api/iter` for `combatEvents` is 92.00, the same as the figure the header pins, so the growth is allocation only, with no extra client calls. The other five scenarios are within their ceilings. This is new since PGE-51. It is not pre-existing in the record: the previous recorded run (20261104-042256) predates both PGE-47 and PGE-51 and read 28129.1 bytes/iter under no ceiling. The commits that touched shipping Lua since 743543b are the LibKa0s re-vendors to v1.129.0 (a440575) and v1.130.0 (9ec0570), the Core.PixelStop adoption (2df7315), the settings-rework (9d77b61) and the test-sim passes (536d666, bbf0a22), and the gap-triage `LG:` commits. This run does not bisect them. The finding is already carried as side finding `PGFE-SD-1` in the 2026-12-09 polish plan.

**tests: one standing skip.** [`tests.txt`](tests.txt) line 563: `diagnostics contract: an addon that opts out lands the report and leaves logging off`. It skips because this addon keeps the default (`Kit.diagnostics.enablesLogging` is not false), and the case above it covers that path. The same single skip appears in every earlier row of `RESULTS.md`. It is counted in neither passed nor failed.

## What moved

118 commits separate this run from the previous one (`ba5a536` → `1376923`). The runner flagged the previous record as that far behind HEAD.

- **lint:** still 0/0. Files in scope rose from 72 to 78. The exclusions are unchanged (`.luacheckrc`: `libs/`, `docs/audits/`, `docs/reviews/`, `docs/revendor/`, `_dev/`, `tests/_kit/`).
- **tests:** 521 → 640 cases, passed 520 → 639, failed 0 → 0, skipped 1 → 1. [`test-cases.md`](test-cases.md) matches `docs/test-cases.md` at HEAD byte for byte, and the README badge reads 639/639, so neither moves in this commit.
- **perf:** pass → fail. Against the previous bundle, `combatEvents` fell from 28129.1 to 18193.1 bytes/iter and from 143.00 to 92.00 api/iter (PGE-47 and PGE-51). It is still above the ceiling PGE-51 set. `searchRowPaint` and `applicantRowPaint` fell from 161.3 and 161.1 to 81.3 and 81.1 bytes/iter, and from 5.20 to 4.00 api/iter each. `envNoPR` went from 1.20 to 1.00 api/iter, with bytes unchanged at 80.1. `envWithPR` and `envStoodDown` are unchanged at 0.0 bytes. Timings are for orientation only and are not compared across runs.
- **complexity:** NLOC 10314 → 12530 and functions 1511 → 1795. That is growth: avg NLOC/function went from 5.9 to 6.1, avg CCN held at 2.1, and avg tokens went from 53.0 to 55.4. So the code grew, with a slight rise in function length but no rise in decision density. Warnings went from 1 to 0, because `extent` in `tests/test_skin.lua` (CCN 18) was peeled under PGE-33, as the previous disposition said it would be. Max CCN went from 18 to 15. Band files went from 1 to 0: `modules/Panel.lua` is now 682 lines, after the row builders moved to `modules/PanelRows.lua` (819 lines) under PGE-43. Blind and crashed files are still 0.

## Complexity watch list

**Functions `lizard` warned on:**

| Function | CCN | Location | Disposition |
|---|---|---|---|

None.

**Files by `layout-§1` band:**

| Band | File | LOC | Disposition |
|---|---|---|---|

None.

Both tables are empty in this run, so there is no blank Disposition left to rule on. The previous run's two entries, `extent` (CCN 18) and `modules/Panel.lua` (1192 lines, on notice), have both left the list. Neither was carried as Accepted, so no entry is close to anti-pattern #53's three-release limit.

## Actions

1. **`tests/perf.lua` / the `combatEvents` path:** find the roughly 96 bytes per firing added since PGE-51, or re-measure and record the reason in the ceiling table's header. It must pass before the next tag (`automated-tests-§3`, *The release gate*). Tracked as side finding `PGFE-SD-1` in the 2026-12-09 polish plan. It has no deviation ID or GitHub issue in the addon yet.
2. **Preview and simulation data:** this is a non-release run, so the `## Preview and simulation data` section is omitted, as `automated-tests-§5` requires ("The section is release-only: a non-release run omits it"). The preview-mode re-look (*Kept current at every release*) is owed by the next release run's `ANALYSIS.md`, written through `/dev-copilot:bump-version`. Since the previous release the test-sim pass (`docs/test-sim/2026-12-09/`; TS-1 536d666, TS-2 bbf0a22) changed the test mode (the panel-alone test strip and the Region tags preview line), so that release has those commits to account for.
