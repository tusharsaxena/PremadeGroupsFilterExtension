# 02 Coverage: PremadeGroupsFilterExtension test mode and sim data, 2026-12-26

Rows are `01_INVENTORY.md` 1.1's W1 to W3; the rows of 2026-12-09, 2026-12-14 and 2026-12-16 are carried by
reference with their Phase 2b moves. Columns: T (the test mode: the panel alone, live data), P (a one-shot
preview), K (suites), M (smoke). No unlock preview and no simulator. One client column (Retail).

## New rows

| # | Row | T | P | K | M |
|---|---|---|---|---|---|
| W1 | panel alone, expanded, reads the bare name | `T (live)` | `P` (the picker's preview, the same mode) | `K:test_testmode:384`, `K:test_window_titles:15`, `K:test_setup:285` | `M:TEST-7` (expands back to "the title plain"); **TEST-1 and TEST-5 expect the old "Ka0s" title** |
| W2 | panel alone, collapsed: *Test mode:* + the bare name | `T (live)` | `P` | `K:test_testmode:388-389`, `K:test_fade:380` | `M:TEST-7` (updated wording); **FADE-10 step 4 expects the old title** |
| W3 | `[TIMING] panel test mode` | n/a (a debug line) | — | `K:test_diagnostics` (the `panel test mode` timer) | `M:DIAG-7` |

**F-W1, a smoke-row fidelity drift.** Three signed rows in `docs/smoke-tests.md` tell the tester to expect
a title the panel no longer draws:

- TEST-1 (`:148-159`): "with the plain title *Ka0s Premade Groups Filter Extension*";
- TEST-5 (`:178-189`): "the title reading *Test mode: Ka0s Premade Groups Filter Extension* while
  collapsed";
- FADE-10 step 4 (`:384-406`): "its title reading *Test mode: Ka0s Premade Groups Filter Extension* the
  whole time".

The panel draws `L.PANEL_TITLE` = `NS.BRAND_SHORT` = *Premade Groups Filter Extension* since `65212de`
(2026-12-18), and TEST-7 was already moved to that wording. A tester following TEST-1, TEST-5 or FADE-10
literally fails them on a correct panel. The data and the suites are right; only the row text is stale.

## Event-driven features with no scenario step

None new. No simulator (TS-8): the Group Finder's results cannot be fed through a seam over `NS.Compat`
without fabricating `C_LFGList` results.

## Totals

| | 2026-12-16 after | new | **now** |
|---|---|---|---|
| Rows (fade F1-F14 plus new) | 14 | 3 | **17** |
| `T`/`P` (seen before met) | 9 (F5-F12, F14) | 2 (W1, W2) | **11** |
| `K` or `M` only (the test mode does not draw them: settings canvas, docked panel, library windows, a debug line) | 5 (F1-F4, F13) | 1 (W3) | **6** |
| `—` (nothing) | 0 | 0 | **0** |

Plus the 2026-12-14 rows (B1-B19, R1-R8, A1-A6) as that bundle closed them, and the Deferred rows TS-6
(held states P8, P10, P13, P19) and TS-7 (`K` only).

## Standards check

Against the fetched v2.142.0. Each rule compliant unless stated.

| Rule | Where | Verdict |
|---|---|---|
| preview-mode, test-mode bullet (session-only, ended by combat, refused in it, the Master-controls row, the launcher entry, the picker) | `modules/Panel.lua:533-600`, `settings/Schema.lua` | compliant, unchanged |
| preview-mode, *A surface the test mode puts on screen counts as test data*: the marker in every layout, the strip under the title band, the folded word when collapsed | `syncTestMarker` (`modules/Panel.lua:202-215`), strip `:196` | compliant; the folded word now carries the bare name, which the rule does not constrain |
| preview-mode, *One marker per mode on screen* | expanded: strip only, plain title | compliant |
| preview-mode, *A display fades in and out*; anti-pattern #134 | `NS.FadeSetShown` / `NS.FadeHide` | compliant |
| preview-mode, *MUST NOT hand an invented game-content id to the client* | no data set | compliant |
| preview-mode, *Sample characters* | no person drawn (TEST-8) | not applicable |
| preview-mode, *Kept current at every release*: Coverage, Currency, Fidelity | W1, W2 drawn by the mode itself; no game content; the mode's paths unchanged | compliant for the data; **smoke text drift F-W1** (TS-1) |
| *The in-game simulator* (MAY) | none | not applicable (TS-8) |
| testing-§5 (inventory and badge) | README badge 709/709, matching the baseline | current |
| documentation (where the test mode is described) | `docs/testing.md`, `docs/scope.md` spell no title | current |
