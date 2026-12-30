# 02 Coverage: PremadeGroupsFilterExtension test mode and sim data, 2026-12-30

Rows of the four earlier bundles are carried by reference; nothing that draws them has changed. Columns: T (the test
mode, live data), P (a one-shot preview), K (suites), M (smoke). There is no unlock preview and no simulator, and one
client (Retail).

## New rows

| # | Row | T | P | K | M |
|---|---|---|---|---|---|
| X1 | Tool window scale | n/a: it never sizes the panel | n/a: the row resizes an open window as it moves | `K:test_fade` "Tool window scale is the fourth row", "reaches the open debug console at once" | M:FADE-11 |
| X2 | Its tooltip's window names | n/a: settings tooltip | n/a | `K:test_fade` "names this addon's own tool windows" | M:FADE-13 |
| X3 | The default sentence | n/a: settings tooltip | n/a | `K:test_fade` "says its default once" | M:FADE-12 |

## Older rows that move

| Row (bundle) | Before | After this bundle |
|---|---|---|
| R5 (2026-12-09), a protected name on a Group Finder row | `K` with a stubbed probe | `K` with a kit secret (TS-1) |
| B7 (2026-12-14), a protected leader in the blocklist | `K` with a stubbed probe | `K` with a kit secret (TS-1) |
| P8, P10, P13, P19 (2026-12-09): readout loading, readout overflow, unsupported portal, PGF unsupported | `K` only | unchanged (TS-3, for the owner) |

A combat-only state cannot be shown by either mode, so `K` with secrets is the best mark R5 and B7 can have.

## Totals

- The 3 new rows: 0 drawn by the test mode, 3 with both a case and a smoke row, 0 uncovered.
- Across the bundles no row is uncovered. Four rows that the test mode could show are `K` only: P8, P10, P13, P19.

## Event-driven features with no scenario step

None is new. The table in `docs/testing.md`, *Test mode and simulator*, gives the reason for each one.

## Standards check, v2.153.1

`preview-mode` changed since v2.142.0 only in *Kept current at every release*: who runs the re-look, and when. No rule
on what a test mode draws moved.

| Rule | Verdict |
|---|---|
| preview-mode, test mode: session-only, refused in combat and ended by it, the Master controls row, the launcher entry, the picker | compliant (`modules/Panel.lua:530-600`, `settings/Panel.lua:64`, `core/LauncherSetup.lua:61-62`, `core/SkinSetup.lua:253-299`) |
| preview-mode, *Where the strip sits*: docked under the title band, the mode word when collapsed, one marker at a time | compliant (`modules/Panel.lua:158-211`). The panel folds with its own logic, so it keeps its own word (`docs/smoke-tests.md:330`) |
| preview-mode, no invented game-content id reaches the client | compliant: no data set |
| preview-mode, *Sample characters* | compliant: no person drawn, and a suite guard holds it |
| preview-mode, *The in-game simulator* | not applicable: none shipped, and it is a MAY |
| preview-mode, *Kept current*: coverage, currency, fidelity | compliant: see 01 |
| testing, a test that cannot fail | the stubbed-probe cases cannot see a secret getting past the real probe: TS-1 |
