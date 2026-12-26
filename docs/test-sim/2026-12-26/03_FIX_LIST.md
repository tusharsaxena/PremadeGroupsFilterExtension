# 03 Fix list: PremadeGroupsFilterExtension test mode and sim data, 2026-12-26

**One fix, P3.** No P1 and no P2: the test mode has no placeholder data by ruling (R7-PG), it draws the
panel's new bare-name title on its own, and every case that checks that title reads `L.PANEL_TITLE`, so it
followed WT-PGFE. What did not follow is three signed smoke rows' wording. Nothing here has been edited.

| ID | Priority | What | File | Effort |
|---|---|---|---|---|
| TS-1 | P3 | Smoke text: TEST-1, TEST-5 and FADE-10 step 4 expect the old *Ka0s Premade Groups Filter Extension* title | `docs/smoke-tests.md` | S |

## TS-1 (P3): three test-mode smoke rows name the retired title

- **Closes.** 02, F-W1 (W1 and W2's `M` cells).
- **Evidence.** `locales/enUS.lua:130` `L.PANEL_TITLE = NS.BRAND_SHORT` (since `65212de`, WT-PGFE,
  2026-12-18); `docs/smoke-tests.md` TEST-1 (`:150`), TEST-5 (`:186`), FADE-10 step 4 (`:402`) still read
  *Ka0s Premade Groups Filter Extension*. TEST-7 (`:205-206`) and DIAG-6 already use the bare name.
- **What the tester meets.** Following the row, they see *Premade Groups Filter Extension* where the row
  promises "Ka0s ...", and either fail a correct panel or learn to ignore the row's wording.
- **Fix kind.** smoke (doc text only; no data, no case).
- **Change.** In each of the three rows, *Ka0s Premade Groups Filter Extension* becomes *Premade Groups
  Filter Extension* (TEST-1: the plain title; TEST-5 and FADE-10 step 4: *Test mode: Premade Groups Filter
  Extension*), with an amendment note citing WT-PGFE and this bundle, the way TEST-1 already carries its
  2026-12-09 amendment.
- **Sign-offs.** The command's rule: a row whose expectation changes loses its sign-off. Claude's call: the
  change only corrects the title text to what DIAG-6 (signed 2026-12-19) already checks on the same panel,
  so the steps and every other expectation are unchanged. **Recommended:** clear the three Results (the
  rule as written; three rows owed, each a one-minute re-run with `/pgfe test`). **Alternative for the
  owner:** keep the Results and record in each amendment note that only the title text moved, citing
  DIAG-6's pass. This is the one open decision.
- **Characterization test.** None owed: `tests/test_testmode.lua:384-399` and `tests/test_window_titles.lua`
  already pin the drawn title through `L.PANEL_TITLE`.
- **Clients.** Retail.

## Considered and not proposed

- **A test-mode view of the Blocked Leaders page's virtual list** (empty, ten lines, overflow). It is a
  settings page; the test mode draws the panel only, and the list's states are the player's own data
  (`tests/` Blocklist suites, BLOCK smoke rows).
- **A case for `[TIMING] panel test mode`.** Debug output, covered by `tests/test_diagnostics.lua` and DIAG-7.

## Deferred carry-overs (from 2026-12-16, unchanged reasons)

- **TS-6** held state words for loading, readout overflow, unsupported portal, PGF unsupported: a fake data
  path beside the live one in a mode ruled to show the panel as it is (R7-PG).
- **TS-7** the region tags' protected-name path stays `K`: the stubbed `IsConcatSafe` cases are the
  faithful shape.
- **TS-8** a simulator: would fabricate `C_LFGList` results and hand invented ids to the client.

## Side findings (reported, left alone)

- **The sample-name guard still does not skip `docs/test-sim/`** (carried from 2026-12-14 and 2026-12-16).
  `tests/test_sample_names.lua:18-19` `SKIP_DIRS` lists the other frozen stores but not this one, nor the
  new `docs/pre-release-checklist/` store. A tracked bundle in either that spells a convention name fails
  the suite. This bundle avoids the literals.
- **Carried, unchanged:** the panel goes alone without a fade-in when the Group Finder closes during the
  test mode (a re-parent, compliant; pinned by 2026-12-16 TS-3); the preset note when PGF's dialog was
  never opened; typed names with an accented capital do not fold case (`Blocklist.Key`).

## Upstream items

None.
