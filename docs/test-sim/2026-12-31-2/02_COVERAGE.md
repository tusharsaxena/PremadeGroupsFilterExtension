# 02 Coverage: PremadeGroupsFilterExtension test mode and sim data, 2026-12-31, second look

Rows of the six earlier bundles are carried by reference. Columns: T (the test mode, live data), P (a one-shot
preview), K (suites), M (smoke). There is no unlock preview and no simulator, and one client (Retail).

## New rows

| # | Row | T | P | K | M |
|---|---|---|---|---|---|
| Z1 | The note as a plain box | n/a: a settings page | n/a: the box is on the page itself | `K:test_blocklist` "the list tab adds, lists and removes leaders", "a kept note stays on its row after a scroll away and back" | M:BLOCK-4, BLOCK-9, BLOCK-10 |
| Z2 | The versions in the report | n/a: a report | n/a | `K:test_diagnostics` "dependencies gives the versions", "a version that cannot be read is none" | M:DIAG-11 |

## Older rows that move

| Row (bundle) | Before | Now |
|---|---|---|
| Y3 (2026-12-31), the note's save box | `K:test_save_boxes`, M:BLOCK-12 and BLOCK-13 | Gone with the save box; Z1 replaces it |
| Y4b and Y5b (2026-12-31), the log and the report with the panel alone | closed by TS-1 and TS-2 | Still covered: both cases pass, and DIAG-9 and DIAG-10 carry the steps |

## Totals

- Two new rows: 0 drawn by the test mode, because neither is on the filter panel. Both have cases and a smoke check.
- Across the bundles no row is uncovered.

## Event-driven features with no scenario step

None is new. The table in `docs/testing.md`, *Test mode and simulator*, gives the reason for each one.

## Standards check, v2.154.0

`preview-mode` did not change between v2.153.1 and v2.154.0, so the verdicts of the last two bundles stand.

| Rule | Verdict |
|---|---|
| preview-mode, test mode: session-only, refused in combat and ended by it | compliant (`modules/Panel.lua:541-548`, `:588-606`) |
| preview-mode, *Sample characters* | compliant: no person drawn, and a suite guard holds it |
| preview-mode, *Kept current*: coverage, currency, fidelity | compliant: no data set, no game content named, and every check the docs name still exists |
| options-ui-§36, a settings page has no save box (new) | compliant since `405d214` |
| standalone-windows, *Typed text is saved on Enter or Save* (new) | the filter panel's two number boxes are the audit's PGE-60, waiting for the owner. Not asked again here |

If PGE-60 is answered with the library's save box, the test mode draws the change on the same panel, with no test data to add.
