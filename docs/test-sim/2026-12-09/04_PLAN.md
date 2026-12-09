# 04 Plan: PremadeGroupsFilterExtension test mode and sim data, 2026-12-09

Phase 2b of `/dev-copilot:wow-test-sim-mode-data`, run from `03_FIX_LIST.md`. Files 01 to 03 are
frozen from the approval below; only the ledger at the end of this file moves.

## Approval

- **Approved by:** the run lead of Ka0sAddonsCommonTasks `docs/2026-12-09-ADDON_POLISH/`, on the
  owner's behalf (the run's ruling (a): the lead approves, the run never waits for the owner).
- **Date:** 2026-12-09.
- **What is approved:** the fix list as written, TS-1, TS-2 and TS-3, with the open decisions
  answered below.
- **Branch:** `feat/2026-12-09-addon-polish`, which the run was started on for this work (the
  command's step 1: an existing branch takes precedence over `feat/<date>-test-sim`).
- **No version bump, no push, no GitHub write** (the run's rulings).

## The open decisions, answered

The lead delegated these to Claude's best judgment.

1. **TS-1, take now?** **Yes**, ahead of the P4 ruling on the standard gap. The strip is compliant
   under either reading of preview-mode, and it tells the player why the panel floats with Apply
   grayed. The gap row is already in Ka0sAddonsCommonTasks
   `docs/2026-12-09-ADDON_POLISH/plan-data/gaps/PremadeGroupsFilterExtension.md` (filed in Phase 1);
   nothing here waits on it.
2. **TS-1, collapsed alone: mode word or badge?** **The mode word.** preview-mode's *A minimized
   window ... keeps a marker* asks for the mode word or a badge in the title bar, and a badge is new
   art. **Claude's call on its shape:** the word goes **first**, `Test mode: <brand>` (a new
   `L.PANEL_TITLE_TEST`, a format over `L.PANEL_TITLE`), not after the brand as the fix list's example
   read. The reason is R7-PG2: the panel's title band is narrow (the marks take 52px each side at the
   docked 420px), and the round-7 "(test mode)" suffix ran into the arrow. The title truncates at its
   right end, so a word placed first survives a narrow band and a long locale string, and a word
   placed last is the first thing cut. Expanded, the title stays plain while the strip shows
   (*One marker per mode on screen*).
3. **TS-2, take now?** **Yes.**
4. **TS-2, amend APPLY-26 or add a row?** **Add a row**, which keeps APPLY-26's sign-off. The fix
   list named it APPLY-30, but APPLY-30 was taken by the LibKa0s v1.129.0 re-vendor on 2026-12-08
   (`docs/smoke-tests.md`, the panel's edges after a scale change), so the new row is **APPLY-31**,
   the next free number in the theme.
5. **TS-3, take now?** **Yes.**

## Claude's other calls

- **TS-1, the strip seam.** The constructor is published as `NS.TestStrip(parent, spec)` in
  `core/WidgetsSetup.lua`, beside `NS.MakeDropdown` and `NS.HeaderButtons`, with this addon's folder
  as the owner; without the library it answers nil and the panel alone carries no strip (the
  degraded install has no skin either).
- **TS-1, the strip's title bar.** The dock's `titleBar` is the skin's band frame (`S.Band(f)`, the
  panel's `f.band`), the same frame the title and the marks sit on, and `window` is the panel.
- **TS-1, the body's drop.** The body moves down by the strip's `BodyOffset()` plus whatever part of
  the title band reaches below the body's top (Ka0s Default's band ends 31px down, the body starts
  28px down), so the strip covers no row in any skin. `expandedHeight` itself is unchanged; the frame
  is laid at `expandedHeight` plus that drop while the strip shows.
- **TS-1, smoke.** TEST-1 and TEST-5 change their expectations (the plain title and "looks like the
  docked panel"), so their Results are cleared and both are listed as owed. TEST-7 is new.
- **No item dropped.** Each of the three rows is right and worth its cost.

## Rows left for later (from the fix list, unchanged)

- P8, P13, P19 and P10 held state words, R5 secret name in combat, and a simulator: not taken, for
  the reasons `03_FIX_LIST.md` records under *Not taken as rows*.

## Ledger

| ID | Priority | Status | Commit |
|---|---|---|---|
| TS-1 | P1 | done | 536d666 |
| TS-2 | P2 | done | the commit "TS: TS-2 ..." (hash recorded in the next ledger update) |
| TS-3 | P3 | pending | |
