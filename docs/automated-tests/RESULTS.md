# Automated test results

<!-- Regenerated whole by tests/_kit/run-automated-tests.sh on every run. -->
<!-- This file is OVERWRITTEN IN PLACE — the git history of this one path is the trend line. -->
<!-- Everything here is generated EXCEPT the watch list's Disposition column. -->

One row per run. The frozen evidence for each is in the dated folder beside this file;
the analysis of a given run is its `ANALYSIS.md`.

**`lint` and `tests` gate the run and gate the commit** (`testing-§4`).
**`perf` and `complexity` never fail a run and never block a commit** — they are recorded,
read and compared, not thresholded (`performance-§9`, `performance-§10`).

**The tag is gated on all four suites at `pass`, plus zero functions above CCN 15**
(`automated-tests-§3`, *The release gate*), evaluated by `/dev-copilot:bump-version` from the
`manifest.json` the release run writes — not by this script, whose exit code is unchanged.

A `skip` is a suite that did not run at all. It is never a pass, and at the release gate it is
**NOT EVALUATED** rather than passed: install the tool and re-run. A `—` is a suite that was
not selected, which is a different fact again.

The **Tests** cell reads `passed/skipped/total`.

**Commit** is the short sha the run measured and **Tree** is whether that tree was clean at the
time. Both are read from git by the runner; neither is ever typed. A **dirty** row measured bytes
that no sha can bring back, so it is kept as an experiment honestly labeled rather than dropped —
and a release record is refused outright on a dirty tree, so no release row can be one.

A row reading `unknown` in both cells was recorded before the runner emitted them. That is what
the record holds about those runs — it is not `clean`, and it is not reconstructed from git
archaeology, for the same reason a skip is never a pass (`automated-tests-§4`).

| Run | Commit | Tree | Version | Lint w/e | Files | Tests | Perf | NLOC | Funcs | Avg NLOC | Avg CCN | Max CCN | CCN warn | Verdict |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [`20270101-025814`](20270101-025814/) | `a8d2c2e` | clean | 2.2.0 → 2.3.0 | 0/0 | 84 | 745/1/746 | pass (budgets 28/28) | 15846 | 2236 | 6.3 | 2.1 | 15 | 0 | **green** |
| [`20261226-134107`](20261226-134107/) | `1fe5e26` | clean | 2.1.1 → 2.2.0 | 0/0 | 84 | 709/1/710 | pass (budgets 28/28) | 14928 | 2110 | 6.3 | 2.1 | 15 | 0 | **green** |
| [`20261226-111059`](20261226-111059/) | `6352246` | clean | 2.1.0 → 2.1.1 | 0/0 | 84 | 709/1/710 | pass (budgets 28/28) | 14928 | 2110 | 6.3 | 2.1 | 15 | 0 | **green** |
| [`20261217-222606`](20261217-222606/) | `f544fb7` | clean | 2.0.0 → 2.1.0 | 0/0 | 83 | 695/1/696 | pass | 14284 | 2012 | 6.3 | 2.1 | 15 | 0 | **green** |
| [`20261210-234040`](20261210-234040/) | `b6a7d96` | clean | 1.0.0 → 2.0.0 | 0/0 | 78 | 639/1/640 | pass | 12531 | 1796 | 6.1 | 2.1 | 15 | 0 | **green** |
| [`20261209-220358`](20261209-220358/) | `2612d8e` | clean | 1.0.0 | 0/0 | 78 | 639/1/640 | pass | 12531 | 1796 | 6.1 | 2.1 | 15 | 0 | **green** |
| [`20261209-182041`](20261209-182041/) | `1376923` | clean | 1.0.0 | 0/0 | 78 | 639/1/640 | fail | 12530 | 1795 | 6.1 | 2.1 | 15 | 0 | **amber** |
| [`20261104-042256`](20261104-042256/) | `ba5a536` | clean | 1.0.0 | 0/0 | 72 | 520/1/521 | pass | 10314 | 1511 | 5.9 | 2.1 | 18 | 1 | **green** |
| [`20261102-023410`](20261102-023410/) | `99d7869` | clean | 1.0.0 | 0/0 | 71 | 516/1/517 | pass | 10097 | 1495 | 5.8 | 2.0 | 14 | 0 | **green** |
| [`20261101-201349`](20261101-201349/) | `e638513` | clean | 1.0.0 | 0/0 | 71 | 516/1/517 | pass | 10097 | 1495 | 5.8 | 2.0 | 14 | 0 | **green** |
| [`20261101-143040`](20261101-143040/) | `e5ba7dd` | clean | 1.0.0 | 0/0 | 70 | 468/1/469 | pass | 9941 | 1465 | 5.8 | 2.0 | 14 | 0 | **green** |
| [`20261101-025325`](20261101-025325/) | `9da00b9` | clean | 1.0.0 | 0/0 | 69 | 462/1/463 | pass | 9716 | 1430 | 5.8 | 2.0 | 14 | 0 | **green** |
| [`20261101-001036`](20261101-001036/) | `91b79e3` | clean | 1.0.0 | 0/0 | 69 | 458/1/459 | pass | 9642 | 1419 | 5.8 | 2.0 | 14 | 0 | **green** |
| [`20261031-212020`](20261031-212020/) | `2c97779` | clean | 1.0.0 | 0/0 | 69 | 456/1/457 | pass | 9598 | 1416 | 5.8 | 2.0 | 14 | 0 | **green** |
| [`20261031-202055`](20261031-202055/) | `e6bbce4` | clean | 1.0.0 | 0/0 | 67 | 452/1/453 | fail | 9540 | 1408 | 5.8 | 2.0 | 14 | 0 | **amber** |
| [`20261010-195814`](20261010-195814/) | `cd648c8` | clean | 0.1.0 → 1.0.0 | 0/0 | 60 | 414/1/415 | pass | 8679 | 1281 | 5.8 | 2.0 | 14 | 0 | **green** |
| [`20261010-130739`](20261010-130739/) | `33c358f` | clean | 0.1.0 | 0/0 | 60 | 414/1/415 | pass | 8665 | 1281 | 5.8 | 2.0 | 14 | 0 | **green** |
| [`20261010-122612`](20261010-122612/) | `ee090c7` | clean | 0.1.0 | 0/0 | 60 | 414/1/415 | pass | 8665 | 1281 | 5.8 | 2.0 | 14 | 0 | **green** |
| [`20261009-082905`](20261009-082905/) | `2c78ddb` | clean | 0.1.0 → 0.1.0 | 0/0 | 51 | 186/1/187 | skip | 4144 | 653 | 4.8 | 2.0 | 13 | 0 | **green** |
| [`20261009-075822`](20261009-075822/) | `5939cc7` | clean | 0.1.0 | 0/0 | 50 | 102/1/103 | skip | 2010 | 404 | 4.0 | 1.9 | 13 | 0 | **green** |

## Test suite

**746 cases** — 745 passed, 0 failed, 1 skipped. The generated inventory
[`20270101-025814/test-cases.md`](20270101-025814/test-cases.md) is the authority on which cases existed at this run;
`docs/test-cases.md` is that same list at HEAD.

Moved **710 → 746** since the previous run.

**1 case(s) reported a `skip`.** A skip is counted in the total and never in `passed`, and at
the release gate it is NOT EVALUATED rather than passed (`automated-tests-§3`).

## Lint

**0 warnings / 0 errors over 84 files** (`luacheck .`).

Read that figure with its scope attached: `.luacheckrc` excludes 6 path(s) from it — `libs/`, `docs/audits/`, `docs/reviews/`, `docs/revendor/`, `_dev/`, `tests/_kit/` —
so nothing under them is in the count above. A `0/0` that never moves is partly a statement about
what was never looked at, which is why the exclusions are NAMED here on every run rather than left
to whoever thinks to open `.luacheckrc`.

## Perf

**6 scenarios** from `tests/perf.lua`; the measurements are in
[`20270101-025814/perf.json`](20270101-025814/perf.json).

| `scenario` | `iters` | `ms/iter` | `api/iter` | `bytes/iter` |
|---|---|---|---|---|
| `envNoPR` | 1000 | 0.00280 | 1.00 | 80.1 |
| `envWithPR` | 1000 | 0.00123 | 0.00 | 0.0 |
| `envStoodDown` | 1000 | 0.00053 | 0.00 | 0.0 |
| `searchRowPaint` | 1000 | 0.00258 | 4.00 | 81.3 |
| `applicantRowPaint` | 1000 | 0.00255 | 4.00 | 81.1 |
| `combatEvents` | 1000 | 0.13289 | 92.00 | 18097.1 |

**Frame budgets: 28 of 28 checks within budget** (`performance-§13`; the kit's
`perf_budget.lua`: ms against the budget times the machine factor, the other figures against
their ceilings).

| Check | Kind | Result | Figures |
|---|---|---|---|
| `regionsLookupCold` | frame | ok | `ms=0.107/32 bytes=12777/13100 api=1/2 frames=0/0 widgets=0/0` |
| `panelFirstOpen` | open | ok | `ms=3.348/100 bytes=3403692/3470000 api=277/280 frames=48/49 widgets=0/0` |
| `panelRepaint` | repaint | ok | `ms=0.105/32 bytes=8539/8710 api=44/45 frames=0/0 widgets=0/0` |
| `panelReshow` | transition | ok | `ms=0.127/32 bytes=10298/10550 api=47/48 frames=0/0 widgets=0/0` |
| `panelCollapse` | transition | ok | `ms=0.051/32 bytes=1955/2110 api=3/4 frames=0/0 widgets=0/0` |
| `filterCheckEdit` | repaint | ok | `ms=0.101/32 bytes=8587/8760 api=44/45 frames=0/0 widgets=0/0` |
| `ageBoxCommit` | repaint | ok | `ms=0.013/32 bytes=75/99 api=0/0 frames=0/0 widgets=0/0` |
| `regionPick` | repaint | ok | `ms=0.019/32 bytes=664/688 api=0/0 frames=0/0 widgets=0/0` |
| `presetSelect` | transition | ok | `ms=0.157/32 bytes=12755/13100 api=45/46 frames=0/0 widgets=0/0` |
| `seasonDataFrame` | frame | ok | `ms=0.052/32 bytes=3883/3970 api=21/22 frames=0/0 widgets=0/0` |
| `testModeStart` | transition | ok | `ms=0.186/32 bytes=50979/52200 api=56/58 frames=1/2 widgets=0/0` |
| `generalFirstOpen` | open | ok | `ms=0.384/100 bytes=235474/238000 api=10/11 frames=7/8 widgets=15/16` |
| `tabFilters` | transition | ok | `ms=0.304/32 bytes=90131/92000 api=2/3 frames=0/0 widgets=6/7` |
| `tabRegionTags` | transition | ok | `ms=0.497/32 bytes=331055/337000 api=6/7 frames=0/0 widgets=29/30` |
| `tabWindow` | transition | ok | `ms=0.274/32 bytes=109722/112000 api=2/3 frames=0/0 widgets=8/9` |
| `tabSkin` | transition | ok | `ms=0.895/32 bytes=542754/554000 api=2/3 frames=0/0 widgets=48/49` |
| `tabMasterControls` | transition | ok | `ms=0.395/32 bytes=155170/158300 api=2/3 frames=0/0 widgets=13/14` |
| `blocklistFirstOpen` | open | ok | `ms=0.326/100 bytes=146146/149100 api=12/13 frames=3/4 widgets=10/11` |
| `tabBlockedLeaders` | transition | ok | `ms=0.364/32 bytes=102935/104000 api=2/3 frames=0/0 widgets=10/11` |
| `tabBlocklistGeneral` | transition | ok | `ms=0.283/32 bytes=89315/92900 api=4/5 frames=0/0 widgets=8/9` |
| `blocklistList50` | transition | ok | `ms=0.451/32 bytes=103383/105500 api=32/33 binds=10/10 frames=0/0 widgets=10/10` |
| `blocklistList200` | transition | ok | `ms=0.466/32 bytes=103383/105500 api=32/33 binds=10/10 frames=0/0 widgets=10/10` |
| `blocklistRemove200` | transition | ok | `ms=1.231/32 bytes=153352/156600 api=35/36 binds=10/10 frames=0/0 widgets=10/10` |
| `blocklistAdd200` | transition | ok | `ms=1.120/32 bytes=154115/157400 api=36/37 binds=10/10 frames=0/0 widgets=10/10` |
| `reportList` | frame | ok | `ms=0.308/32 bytes=27318/27900 api=34/35 frames=0/0 lines=34/35 widgets=0/0` |
| `reportDiagnostics` | frame | ok | `ms=1.654/32 bytes=272386/277800 api=129/132 frames=18/19 lines=53/54 widgets=0/0` |
| `reportBlocklist` | frame | ok | `ms=1.284/32 bytes=100579/102200 api=203/208 frames=0/0 lines=202/207 widgets=0/0 written=1/1` |
| `reportBlocklistFill` | step | ok | `ms=0.386/10 bytes=86377/88200 api=430/439 steps=6/6 frames=0 widgets=0 written=201/201` |

`perf` never fails a run and never blocks a commit — it is recorded, read and compared, not
thresholded (`performance-§9`). It does gate the **tag** (`automated-tests-§3`).

## Complexity watch list

Current as of [`20270101-025814`](20270101-025814/) — **this run's measurement, not its diff.** Max CCN **15** across 2236
functions, **0** of them warned on; 0 file(s) in the 1000–1500 band and 0 over the 1500 cap
(`layout-§1`).

Every row below is generated from this run's own `lizard` output. **The `Disposition` column is
the one authored cell in this file** (`automated-tests-§4`, *the one boundary*): it is carried
forward verbatim while its entry is unchanged, and left **blank** when the entry is new — a blank
cell is this file saying something crossed and nobody has ruled on it yet.

### Functions `lizard` warned on

| Function | CCN | Location | Disposition |
|---|---|---|---|

None.

### Files by `layout-§1` band

| Band | File | LOC | Disposition |
|---|---|---|---|

None.

`lizard` counts every `and`/`or` short-circuit as a decision, so in Lua a run of
`t.k = rec.k or D.k` defaulting lines scores high with no visible branching at all: a large CCN
here usually means *this function defaults or guards a lot of fields* rather than *this function
is tangled*, and the two want different fixes (`performance-§10`).

