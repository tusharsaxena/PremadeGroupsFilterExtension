# 04 Plan: PremadeGroupsFilterExtension test mode and sim data, 2026-12-14

Phase 2b of `/dev-copilot:wow-test-sim-mode-data` (dev-copilot 2.30.0), run from `03_FIX_LIST.md`.
Files 01 to 03 are frozen from the approval below; only the ledger at the end of this file moves.

## Approval

- **Approved by:** the run lead of Ka0sAddonsCommonTasks `feat/2026-12-14-test-sim`, applying the
  owner's instruction of 2026-12-14: "add test mode/sim mode data for all the new features you
  added".
- **What is approved:** TS-1 to TS-8, the rows that close a gap on a 2026-12-13 batch feature (the
  leader blocklist, presets carrying PGF's Dungeons settings, the EllesmereUI checkbox accent). TS-9
  to TS-11 are deferred (below).
- **Branch:** `feat/2026-12-14-test-sim`, already checked out for this run.
- **No version bump, no push, no merge, no tag, no GitHub write.** Commits only, one per fix, each
  subject starting with its ID.
- **Standard:** v2.132.0 (WowAddonStandards `8980ee5`, origin master). **Library:** LibKa0s v1.133.0.
  **Clients:** Retail only (`roster_clients.py`: `retail`), so every gate runs the suite once.

## The approved rows

| ID | Priority | What lands | Characterization case | Smoke |
|---|---|---|---|---|
| TS-1 | P2 | `Blocklist.TooltipLine()`, which the tooltip hook adds; the Blocked Leaders page's General tab draws it under a new `L.BLOCKED_TOOLTIP_PREVIEW` lead-in, with a refresher | `tests/test_blocklist.lua`, red first | new BLOCK-8 |
| TS-2 | P3 | The list tab's empty state and a 25-entry list, pinned | `tests/test_blocklist.lua`, additive | new BLOCK-9 |
| TS-3 | P3 | A protected leader string (concat-unsafe), never keyed, matched, menued or tooltipped; `/pgfe block` refused | `tests/test_blocklist.lua`, additive | none |
| TS-4 | P3 | A non-ASCII and a long leader name, blocked from the menu | `tests/test_blocklist.lua`, additive | a step in BLOCK-5 |
| TS-5 | P3 | Presets Save and Load on the panel alone in test mode | `tests/test_presets.lua`, additive | new TEST-9 |
| TS-6 | P3 | The EllesmereUI accent on the panel alone in test mode | `tests/test_skin_eui.lua`, additive | a step in SKIN-61 |
| TS-7 | P3 | `tests/test_blocklist.lua` people move to the sample-character convention | rename, no new case | none |
| TS-8 | P3 | `docs/testing.md`: the why-no-step rows for E7 to E10, TEST-1 to TEST-9, the alone sentence | doc only | none |

## Claude's calls

- **TS-1, where the preview sits.** The General tab becomes a host tab keyed by its own group
  (`General`), the shape the Region tags tab already uses. It draws the switch through the flow
  engine, then the preview row, then the note through the flow engine, so the switch and the note
  keep the gaps they had and the preview sits under the switch and before the note, as the fix list
  places it. The strip still reads *General | Blocked leaders*.
- **TS-1, the line.** `Blocklist.TooltipLine()` answers the escaped line, or the plain line when the
  skin leaves `sem.bad` alone, and the hook adds exactly that. The preview row is the lead-in, a line
  break, then `TooltipLine()`, so the preview and the hook cannot drift. No sample person: the row
  draws no leader name.
- **TS-1, the skin switch.** The refresher re-reads `TooltipLine()`. A skin pick is a schema write
  (`skin.skin`), whose announce runs every open page's refreshers, so a switch repaints the row.
- **TS-2, names.** Built in the test from a fixed loop: a rule-1 name plus a letter, on the
  convention's realm. No `math.random`.
- **TS-3, the stub.** `NS.IsConcatSafe` is wrapped to answer false for the one protected string and
  the real answer for every other value, then restored, as `tests/test_regiontags.lua` does.
- **TS-5, home.** `tests/test_presets.lua`, beside the PGFE-27 cases it extends.
- **TS-7, reach.** Every person literal in `tests/test_blocklist.lua` becomes a rule-1 name on one of
  the convention's two realms. The normalization case keeps its real punctuated realm (the realm
  spellings are what it pins) and takes a rule-1 character name. The sort case keeps one
  lowercase-led name to pin the case-insensitive order. Fixture literals stay in `tests/`, where the
  guard allows them.
- **Smoke IDs.** New: BLOCK-8 (TS-1), BLOCK-9 (TS-2), TEST-9 (TS-5). Steps added to the unsigned
  BLOCK-5 (TS-4) and SKIN-61 (TS-6), whose Results are already blank. Every new Result is blank.
- **Order.** TS-7 lands first, so TS-1 to TS-6 write their cases in the convention from the start;
  TS-8 last, so its TEST range and rows name what landed.

## Rows left for later

- **TS-9** (held state words for the loading, readout overflow, unsupported portal and PGF
  unsupported states): older features, deferred by the approval.
- **TS-10** (the region tags' protected name): carried forward from 2026-12-09, no work.
- **TS-11** (a simulator): a MAY, and it cannot feed the blocklist without fabricating `C_LFGList`
  results. Deferred with no recommendation to build.

## Side findings, left alone

- The preset note when PGF's dialog was never opened reads *not on the Dungeons category* (TS-5 pins
  the current wording).
- Typed names with an accented capital do not fold case (`Blocklist.Key` and `modules/Regions.lua`
  lowercase byte-wise).
- `tests/test_sample_names.lua` does not skip `docs/test-sim/`, so this bundle, like 01 to 03, spells
  no convention name. Not an approved row.

## Ledger

| ID | Status | Commit |
|---|---|---|
| TS-7 | Done (675 passed, 0 failed, 1 skipped; luacheck 0/0) | `ad372f7` |
| TS-1 | Done (676 passed, 0 failed, 1 skipped; luacheck 0/0; seen red first) | `7ac931f` |
| TS-2 | Done (677 passed, 0 failed, 1 skipped; luacheck 0/0; additive, falsified by a 20-entry cap) | `141dbc2` |
| TS-3 | Done (678 passed, 0 failed, 1 skipped; luacheck 0/0; additive, falsified by dropping either IsConcatSafe check) | `af3e0c9` |
| TS-4 | Done (679 passed, 0 failed, 1 skipped; luacheck 0/0; additive) | `0f6142a` |
| TS-5 | Done (680 passed, 0 failed, 1 skipped; luacheck 0/0; additive, falsified by an IsShown gate in IsDungeonCategory) | `823813d` |
| TS-6 | Done (681 passed, 0 failed, 1 skipped; luacheck 0/0; additive, falsified by a layout cached across a scale change) | `a7b7fe6` |
| TS-8 | Done (681 passed, 0 failed, 1 skipped; luacheck 0/0; doc only) | the `TS-8:` commit (this one) |

Gate at the end of the run, Retail (the only client): `lua tests/run.lua` 681 passed, 0 failed, 1
skipped (676 cases before TS-1 landed: 675 passed, 1 skipped; six cases added); `luacheck .` 0
warnings / 0 errors in 82 files. Smoke owed, every Result blank: BLOCK-8, BLOCK-9 and TEST-9 (new);
BLOCK-4 (amended for the preview), BLOCK-5 (an accented-name step) and SKIN-61 (a panel-alone step).
