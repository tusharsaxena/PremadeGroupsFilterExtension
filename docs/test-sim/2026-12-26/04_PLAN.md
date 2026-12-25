# 04 Plan and ledger: PremadeGroupsFilterExtension test mode, 2026-12-26

`/dev-copilot:wow-test-sim-mode-data`, Phase 2b (execute), on branch `feat/2026-12-26-release`, the branch the
release run started on. Files 01 to 03 are frozen from approval on; only this ledger moves.

## Approved rows

The owner's instruction for the 2026-12-26 release: regenerate test/sim data for every roster addon, "use your best
judgement for this, dont wait for my approval". The run lead recorded the ruling in Ka0sAddonsCommonTasks
`docs/2026-12-26-RELEASE/TEST_SIM_RULINGS.md`: **TS-1 taken (title wording in steps; Results kept with an
amendment note, DIAG-6 already covers the new title).**

| ID | Pri | Ruling | What lands |
|---|---|---|---|
| TS-1 | P3 | Taken, the alternative (Results kept) | `docs/smoke-tests.md`: TEST-1's plain title, TEST-5's collapsed title and FADE-10 step 4's collapsed title read the bare name (*Premade Groups Filter Extension*, *Test mode: Premade Groups Filter Extension*), each with an amendment note citing WT-PGFE, this bundle and DIAG-6, saying the Result stands |

## Open decision, as ruled

**Clear the three Results, or keep them?** Kept. The lead took the fix list's alternative: only the title text
moved, to what DIAG-6 (signed 2026-12-19) already checks on the same panel; the steps and every other expectation
are unchanged. No smoke row is cleared and none is added.

## Claude's calls during execution

- No characterization case: none is owed (`03_FIX_LIST.md`, *Characterization test*). `tests/test_testmode.lua` and
  `tests/test_window_titles.lua` already pin the drawn title through `L.PANEL_TITLE`; the suite count does not move,
  so `docs/test-cases.md` and the README badge are unchanged.
- The other places that still spell the long name (the file's H1, PANEL-1's and FADE-1's Settings path, DIAG-2's
  report markers and DIAG-6's AddOns list and minimap tooltip) name the AddOns list entry and the brand, not the panel's title, and
  are outside this row.

## Rows left for later

None of this bundle's rows. The carried deferrals stand as `03_FIX_LIST.md` lists them (TS-6, TS-7, TS-8), and the
side findings stay reported and unfixed (the sample-name guard's `SKIP_DIRS` missing `docs/test-sim/` and
`docs/pre-release-checklist/`).

## Ledger

| ID | Status | Commit |
|---|---|---|
| TS-1 | Done | `TS3-1: ...` on `feat/2026-12-26-release` |

## Smoke rows

None new and none cleared. TEST-1, TEST-5 and FADE-10 amended, their Results standing.
