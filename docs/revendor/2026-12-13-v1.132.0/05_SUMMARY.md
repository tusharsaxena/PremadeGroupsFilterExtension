# 05 Summary: PremadeGroupsFilterExtension, LibKa0s v1.131.1 -> v1.132.0

Written 2026-12-13 on `feat/2026-12-13-issue-batch` (item RV-PGFE of Ka0sAddonsCommonTasks
`docs/2026-12-13-ISSUE_BATCH/`), following `/dev-copilot:wow-revendor-libka0s` (dev-copilot 2.30.0). Nothing
pushed, no GitHub write.

## The delta

- Base v1.131.1 from the `CLAUDE.md` provenance line, agreeing with the last payload commit (`6987c9b`). Tag
  v1.132.0 (`0c70eaf4`, local, unpushed).
- Seven file minors moved: SkinEUI 4 -> 5, WidgetsHeader 4 -> 5, OptionsTabs 18 -> 19, OptionsComposeMaster
  2 -> 3, Perf 18 -> 19, Sim 8 -> 9, and the new WidgetsFramePick 1 (114 files). Kit revision 74 -> 75
  (`real_name.lua` new).
- Step 0 pre-flight `ok`. Span bundle `../2026-12-13-v1.131.1-v1.131.1/` back-fills the v1.131.1 hotfix
  (`RV-1311`), which had no bundle. No base correction.

## Blockers

None (`01_DELTA.md` 3g).

## What arrived for free (class A)

- SkinEUI 5: EllesmereUI's inset checkbox border and hover on the panel's checkboxes (smoke SKIN-60).
- Kit revision 75: the real-name guard.

## The copy

- Both payloads copied whole from `git archive v1.132.0`; content and byte diffs empty in both directions before
  the prune.
- Provenance rolled to v1.132.0; `LibKa0s icons:` line kept (twelve names); no provenance split.
- The prune kept 14 files in `media/icons/` (twelve icons plus `CREDITS.txt` and `LICENSE-open-iconic.txt`),
  removing the 5828 undeclared icon files the copy brought back, and removed the 362 `callout` sound files
  (sounds `none`).
- README credits unchanged (Open Iconic only). No README provenance line. No dead stub mirror.
- `tests/loader.lua` loads `WidgetsFramePick.lua` after `WidgetsDragPlace.lua`. Nothing else to re-pin.

## Adopted

| Surface | Commit |
|---|---|
| Re-vendor, LibKa0s#138 guard case, LibKa0s#135 PGFE-RM-1 | the `RV-PGFE:` commit |

LibKa0s#138: nothing in test mode draws the player (the panel shows no person), so no `SampleYouAs` swap was
needed; `tests/test_testmode.lua` now runs the whole test mode under `T.guardRealName` and fails on a leak.

## Declined

See `03_DECISIONS.md` (no issues filed, under the run's rule).

## Unreached

None.

## Gates

- Before the copy: `luacheck .` 0 / 0 in 78 files; `lua tests/run.lua` 639 passed, 0 failed, 1 skipped.
- After: `luacheck .` 0 / 0 in 78 files; `lua tests/run.lua` 641 passed, 0 failed, 1 skipped (the two new cases).
