# 01 Inventory: PremadeGroupsFilterExtension test mode and sim data, 2026-12-31

Phase 1 of `/dev-copilot:wow-test-sim-mode-data release` (dev-copilot 3.1.1), the `sim` step of the
pre-release chain, on branch `feat/2026-12-30-pre-release` at `58da18d`.

- **Standard:** v2.153.1 (WowAddonStandards `2a41941`; the sibling checkout is clean and equals origin's `master`)
- **Library:** LibKa0s v1.151.1 (`libs/LibKa0s/Sim.lua` minor 9, unused here)
- **Clients:** Retail only (`roster_clients.py`: `retail`)
- **Why now:** `prerelease.py holds --step sim` answered "changed since docs/test-sim/2026-12-30: f62dd2e".

The whole-addon inventory stands in the five earlier bundles. This file re-checks it and adds what changed
since `910a806`, the last commit of the 2026-12-30 bundle.

## What changed since 2026-12-30

| Commits | Change | Drawn by the test mode? |
|---|---|---|
| `407e074` PGE-56 | The panel's four dropdowns draw the library's `chevron-down` | Yes, the same panel |
| `a5cd52d` D-3 | The first row reads *Enable the extension's filters*, with a new tooltip | Yes, the same panel |
| `92ddc21` to `d716b61`, `134636c` | A blocked leader's note is a save box; a profile change drops unsaved text | No, a settings page |
| `74f3362`, `61fffe2`, `75f24d8` | One label and three tooltips in the settings | No, settings |
| `c84d32b`, `28c1abb` to `0bd5d58` | Debug lines, and the report's `pgf` section and `test mode=` line | They describe it |
| `5cdcefd`, `9fd8631`, `b3863da`, `c8d8f1b` | TOC comments and three unused exports removed | No |

The re-vendor touched the save box and options files of the library; the strip, `Sim` and the test kit did not change.

## 1.1 What the addon draws: the new rows

| # | Feature or state | Source |
|---|---|---|
| Y1 | The chevron on Server regions, Playstyle, Composition and Presets | `modules/PanelRows.lua:384` |
| Y2 | The first row's new name and tooltip | `locales/enUS.lua:150` |
| Y3 | The note's save box: empty, unsaved, saved, refused in combat, scrolled, two leaders | `settings/Blocklist.lua:108` |
| Y4 | The debug console's reason for the panel: docked, alone, or hidden with one of four reasons | `modules/Panel.lua:639-653` |
| Y5 | The report's `test mode=` line and `pgf` section | `modules/Diagnostics.lua:29`, `:103` |

New event-driven features: a profile change drops an unsaved note; a block in combat leaves the shown groups as they are
(the behavior is older, its log line is new).

## 1.2 Test and sim data

Both discovery commands were run again.

- **A. Test mode.** Unchanged: one handler, the session row `state.testMode` over `Panel.SetTestMode`, with no data set
  (ruling R7-PG). A refused start now writes the guard that refused it.
- **B. Unlock preview.** None. **C. Simulator.** None (a MAY).
- **D. One-shot previews.** The Region tags preview line and the blocked-leader tooltip line, both in the settings.
- **E. Sample people.** None shipped; `tests/test_sample_names.lua` holds that.
- **F. Suites.** As on 2026-12-30, plus three `test mode:` cases on debug lines, `test_save_boxes` and the `pgf` cases of
  `test_diagnostics`.
- **G. Smoke rows.** As on 2026-12-30, plus SKIN-62 (Y1), APPLY-34 (Y2), BLOCK-12 and BLOCK-13 (Y3), DIAG-9 (Y4) and
  DIAG-10 (Y5). All six Results are blank.
- **H. Docs.** `docs/testing.md`, *Test mode and simulator*, `docs/scope.md`, `docs/slash-dispatch.md`, `docs/debug.md`.

## 1.4 Client split and currency

Retail only. No test data names game content.

## 1.5 Secret values and combat

The one value that can arrive secret is a leader's or applicant's name. The guards are unchanged and still driven with the
kit's secret (TS-1 of 2026-12-30). The one new reader, the debug line for a name that cannot be read
(`modules/EnvInject.lua:68`), is driven with it too (`test_envinject`, "a leader name the client protects writes one line").
Combat ending the test mode, and its refusal in combat, are covered, now with their log lines.

## 1.7 Baseline

`luacheck .`: 0 warnings, 0 errors in 86 files. `lua tests/run.lua --jobs 4`: 754 passed, 0 failed, 1 skipped. Green.
