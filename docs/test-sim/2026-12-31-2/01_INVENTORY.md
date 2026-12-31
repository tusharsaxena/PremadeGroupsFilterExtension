# 01 Inventory: PremadeGroupsFilterExtension test mode and sim data, 2026-12-31, second look

Phase 1 of `/dev-copilot:wow-test-sim-mode-data release` (dev-copilot 3.2.0), the `sim` step of the
pre-release chain, on branch `feat/2026-12-30-pre-release` at `1102763`.

- **Standard:** v2.154.0 (WowAddonStandards `e0d5927`; the sibling checkout is clean and equals origin's `master`)
- **Library:** LibKa0s v1.152.0 (`libs/LibKa0s/Sim.lua` minor 9, unused here)
- **Clients:** Retail only (`roster_clients.py`: `retail`)
- **Why now:** `prerelease.py holds --step sim` answered "changed since docs/test-sim/2026-12-31: fc6b77a".

The whole-addon inventory stands in the six earlier bundles. This file re-checks it and adds what changed since
`3aef80e`, the last commit of the 2026-12-31 bundle.

## What changed since the last look

| Commit | Change | Drawn by the test mode? |
|---|---|---|
| `405d214` SB-SET | A blocked leader's note is a plain settings box again, stored on Enter or *Okay*. The save box, its suite, `Blocklist.Note` and smoke rows BLOCK-12 and BLOCK-13 are gone | No, a settings page |
| `0e20052` | The unused export `Blocklist.Store` is removed | No |
| `fc6b77a` DC-1 | The diagnostics report gives the versions of Premade Groups Filter and PremadeRegions | No, a report |
| `ff33100` | Comments corrected in the TOC and four files | No |

`modules/Panel.lua` and `modules/PanelRows.lua`, which draw everything the test mode shows, did not change. In the
library the re-vendor touched only the options files and the save box file; the strip, `Sim` and the test kit did not.

## 1.1 What the addon draws: the new rows

| # | Feature or state | Source |
|---|---|---|
| Z1 | A blocked leader's note as a plain box: empty, filled, changed with Enter, scrolled away and back | `settings/Blocklist.lua:164` |
| Z2 | The report's `version=` values: both read, and `none` when one cannot be | `modules/Diagnostics.lua:81-96` |

Row Y3 of the last bundle (the note's save box) no longer exists. No event-driven feature is new, and one is gone: a
profile change no longer drops unsaved text.

## 1.2 Test and sim data

Both discovery commands were run again.

- **A. Test mode.** Unchanged: one handler, the session row `state.testMode` over `Panel.SetTestMode`, with no data set.
- **B. Unlock preview.** None. **C. Simulator.** None (a MAY).
- **D. One-shot previews.** The Region tags preview line and the blocked-leader tooltip line, both in the settings.
- **E. Sample people.** None shipped; `tests/test_sample_names.lua` holds that.
- **F. Suites.** As before, less `test_save_boxes`, plus two version cases in `test_diagnostics`.
- **G. Smoke rows.** As before, less BLOCK-12 and BLOCK-13, plus DIAG-11 (Z2), whose Result is blank.
- **H. Docs.** `docs/testing.md`, *Test mode and simulator*, already lost its row on unsaved notes in `405d214`. Every
  smoke check it names still exists.

## 1.4 Client split and currency

Retail only. No test data names game content.

## 1.5 Secret values and combat

Unchanged. The one value that can arrive secret is a leader's or applicant's name, and its guards are driven with the
kit's secret. Neither new row reads a value from combat. Combat ending the test mode, and its refusal in combat, are covered.

## 1.7 Baseline

`luacheck .`: 0 warnings, 0 errors in 84 files. `lua tests/run.lua`: 745 passed, 0 failed, 1 skipped, with `--jobs 1`
and `--jobs 4`. Green.
