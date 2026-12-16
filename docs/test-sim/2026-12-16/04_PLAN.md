# 04 Plan: PremadeGroupsFilterExtension test mode and sim data, 2026-12-16

Phase 2b of `/dev-copilot:wow-test-sim-mode-data` (dev-copilot 2.31.2), run from `03_FIX_LIST.md`.
Files 01 to 03 are frozen from the approval below; only the ledger at the end of this file moves.

## Approval

- **Approved by:** the run lead of Ka0sAddonsCommonTasks `feat/2026-12-16-pre-release`, applying the
  owner's instruction of 2026-12-16: "update test/sim mode data (we'll be releasing changes soon) for
  all addons that support it".
- **What is approved:** TS-1 to TS-5, the rows that pin the window fade (FF-2) where it meets the test
  mode, the only change since `2.0.0-release` no earlier bundle re-looked. TS-6 to TS-8 are deferred
  (below).
- **Branch:** `feat/2026-12-16-pre-release`, already checked out for this run.
- **No version bump, no push, no merge, no tag, no GitHub write.** Commits only, one per fix, each
  subject starting `TS2-<n>:` (TS-1 lands as `TS2-1`, and so on; `TS2-0` committed the bundle).
- **Standard:** v2.134.0 (2026-12-16). **Library:** LibKa0s v1.135.0. **Clients:** Retail only
  (`roster_clients.py`: `retail`), so every gate runs the suite once.

## The approved rows

| ID | Priority | What lands | Characterization case | Smoke |
|---|---|---|---|---|
| TS-1 | P3 | Combat start ends the test mode with fades live: the panel fades out alone, docks once hidden, never mid-fade; a start in combat is refused with no fade | `tests/test_fade.lua`, additive | FADE-10 step 1 |
| TS-2 | P3 | The skin picker's preview with fades live: fades the panel in alone, a reopen mid fade-out reverses it, the close fades it out and docks it | `tests/test_fade.lua`, additive | FADE-10 step 2 |
| TS-3 | P3 | PGF's dialog docks the panel and lets it go alone again at alpha 1 with no fade stuck; an `OnHide` while the mode is on (Alt-Z) keeps it alone | `tests/test_fade.lua`, additive | FADE-10 step 3 |
| TS-4 | P3 | The collapsed panel alone fades in and out as one unit, its title carrying the mode word throughout, no strip | `tests/test_fade.lua`, additive | FADE-10 step 4 |
| TS-5 | P3 | `docs/testing.md`: one sentence on the panel alone fading, and fade stand-ins on two why-no-step rows | doc only | none |

## Claude's calls

- **The calls of `03_FIX_LIST.md` stand** (*Claude's open-decision calls* 1 to 7): P3, no scenario,
  no new state word, one smoke row FADE-10 with four steps under *Window fade*, the cases in
  `tests/test_fade.lua` with its `docked()` and `live()` helpers, TS-3 pinning today's instant
  re-parent at alpha 1, TS-5 last.
- **The combat route.** TS-1 fires `PLAYER_REGEN_DISABLED` through the kit's event mock, as the
  existing combat case does, so it pins the registered watch as well as `endOnCombat`.
- **Additive cases.** Every row pins behavior FF-2 built, so each case passes on arrival. Each is
  falsified instead by a mutation of the code it pins, run in a scratch copy, never committed; the
  ledger names the mutation.
- **FADE-10 is one row** whose Result stays blank, with each step tagged by the fix it checks. It joins
  the *Pending sign-off* list with this bundle's line. TEST-2, TEST-4, TEST-6 and TEST-7 are unchanged.
- **docs/test-cases.md and the README badge** are regenerated in each fix that adds a case.

## Rows left for later

- **TS-6** (held state words for the loading, readout overflow, unsupported portal and PGF
  unsupported states): older features, deferred by the approval.
- **TS-7** (the region tags' protected name stays `K`): carried forward, no work.
- **TS-8** (a simulator): a MAY, and it cannot feed the Group Finder without fabricating `C_LFGList`
  results. Deferred with no recommendation to build.

## Side findings, left alone

- The panel goes alone without a fade-in when the Group Finder closes during the test mode (a
  re-parent, not a show). TS-3 pins it.
- `tests/test_sample_names.lua` does not skip `docs/test-sim/`; this bundle spells no convention name.
- The preset note when PGF's dialog was never opened, and typed names with an accented capital, as
  carried from 2026-12-14.

## Ledger

| ID | Status | Commit |
|---|---|---|
| TS-1 | Done (692 passed, 0 failed, 1 skipped; luacheck 0/0; additive, falsified by docking before the hide in UpdateVisibility and by an OnHide with no dock). The kit delivers the pull to the fader's combat watch armed by the handler's own fade-out, which ends that fade-out at once; the case pins both routes, and FADE-10 step 1 accepts either in game | the `TS2-1:` commit (this one) |
| TS-2 | Done (693 passed, 0 failed, 1 skipped; luacheck 0/0; additive, falsified by a picker exit that hides the panel at once, and by an isShown that reads the frame's own shown flag through a fade-out) | the `TS2-2:` commit (this one) |
| TS-3 | Done (694 passed, 0 failed, 1 skipped; luacheck 0/0; additive, falsified by an OnHide dock that does not ask Panel.IsTestMode(), which no other case catches) | the `TS2-3:` commit (this one) |
| TS-4 | Done (695 passed, 0 failed, 1 skipped; luacheck 0/0; additive, falsified by a marker that drops the word when the mode goes off mid-fade, and by the strip shown on the collapsed panel) | the `TS2-4:` commit (this one) |
| TS-5 | Done (695 passed, 0 failed, 1 skipped; luacheck 0/0; doc only; docs/ARCHITECTURE.md's Documentation map already names docs/test-sim/<date>/) | the `TS2-5:` commit (this one) |

Gate at the end of the run, Retail (the only client): `lua tests/run.lua` 695 passed, 0 failed, 1
skipped, also under `--jobs auto` (16 shards); 692 cases before TS-1 landed (691 passed, 1 skipped),
four cases added, none changed. `luacheck .` 0 warnings / 0 errors in 83 files. `docs/test-cases.md`
and the README badge regenerated to 695. Smoke owed, Result blank: FADE-10 (new, four steps, TS-1 to
TS-4). No signed-off row changed.

One observation from TS-1, for the owner: headless, the fader's combat watch is armed by the fade-out
the test mode's own combat handler starts, and the kit's event mock delivers the same
`PLAYER_REGEN_DISABLED` to it, which ends that fade-out at once (`WidgetsFade.lua`, `__fadeCombat`).
Whether the client delivers an event to a frame that registered for it during that event's dispatch
decides whether the panel fades or goes at once at the pull in game. Both end where they should (alone
until hidden, docked once hidden); the case pins both routes and FADE-10 step 1 accepts either. Not a
defect, and not a library issue.
