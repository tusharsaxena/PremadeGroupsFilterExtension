# 02 Coverage: PremadeGroupsFilterExtension test mode and sim data, 2026-12-31

Rows of the five earlier bundles are carried by reference. Columns: T (the test mode, live data), P (a one-shot
preview), K (suites), M (smoke). There is no unlock preview and no simulator, and one client (Retail).

## New rows

| # | Row | T | P | K | M |
|---|---|---|---|---|---|
| Y1 | The dropdowns' chevron | `T (live)` | `P` (the skin picker's preview, the same mode) | `K:test_skin` "the Ka0s chevron", and after a live switch | M:SKIN-62 |
| Y2 | *Enable the extension's filters* | `T (live)` | `P` | `K:test_panel_layout`, `K:test_settings_layout` | M:APPLY-34 |
| Y3 | The note's save box, each state | n/a: a settings page | n/a: the box is on the page itself | `K:test_save_boxes`, twelve cases | M:BLOCK-12, BLOCK-13 |
| Y4a | The log's reason: docked, and the four hidden ones | n/a: a debug line | n/a | `K:test_panel` "a hidden panel says why" | M:DIAG-9 |
| Y4b | The log's reason: alone in the test mode | n/a | n/a | **uncovered** (TS-1) | **uncovered** (TS-1) |
| Y5a | The report's `test mode=` line and `pgf` section, docked and hidden | n/a: a report | n/a | `K:test_diagnostics`, three cases | M:DIAG-10 |
| Y5b | The `pgf` section with the panel alone | n/a | n/a | **uncovered** (TS-2) | **uncovered** (TS-2) |

## Older rows that move

| Row (bundle) | Before | After this bundle |
|---|---|---|
| P8, P10, P13, P19 (2026-12-09): readout loading, readout overflow, unsupported portal, PGF unsupported | `K` only, a question for the owner | `K` by the owner's ruling of 2026-12-31. No longer carried |

## Totals

- Seven new rows: 2 drawn by the test mode, 5 not applicable to it, 2 of those uncovered before this bundle and 0 after.
- Across the bundles no row is uncovered after this bundle.

## Event-driven features with no scenario step

Two reasons were missing from `docs/testing.md`, *Test mode and simulator*: a block made in combat, and a profile change
dropping an unsaved note. TS-3 adds them.

## Standards check, v2.153.1

The standard's version is the one the 2026-12-30 bundle used, so its table of rules stands. What the new commits touch:

| Rule | Verdict |
|---|---|
| preview-mode, test mode: session-only, refused in combat and ended by it | compliant (`modules/Panel.lua:543-548`, `:588-606`) |
| preview-mode, *Sample characters* | compliant: no person drawn, and a suite guard holds it |
| preview-mode, *Kept current*: coverage | two event-driven features gave no reason for having no step: TS-3 |
| preview-mode, *Kept current*: currency, fidelity | compliant: no data set, and every row a check names still exists |
