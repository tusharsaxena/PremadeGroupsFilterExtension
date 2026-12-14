# 05 Summary: PremadeGroupsFilterExtension, LibKa0s v1.132.0 -> v1.133.0

Written 2026-12-14 on `feat/2026-12-13-issue-batch` (item RV133-PGFE of Ka0sAddonsCommonTasks
`docs/2026-12-13-ISSUE_BATCH/M6_MINIMIZE_ROLLOUT.md`), following `/dev-copilot:wow-revendor-libka0s` (dev-copilot
2.30.0). Nothing pushed, no GitHub write.

## The delta

- Base v1.132.0 from the `CLAUDE.md` provenance line. Tag v1.133.0 (`07813e50`, local, unpushed).
- One file minor moved: DebugLogWindow 5 -> 6 (LK-139, the debug console's minimize mark and fold). Kit revision
  75 unchanged.

## Blockers

The mark's two icon faces were undeclared; declared in the copy commit (`01_DELTA.md` 3g).

## The copy

- Both payloads copied whole; content and byte diffs empty in both directions before the prune.
- Provenance rolled to v1.133.0; `LibKa0s icons:` line grown from twelve names to fourteen.
- The prune kept 16 files in `media/icons/` (fourteen icons plus `CREDITS.txt` and `LICENSE-open-iconic.txt`),
  removing 5826 undeclared icon files, and removed the 362 `callout` sound files (sounds `none`).
- README credits name the console's minimize and expand marks (Open Iconic, unchanged set).
- No test re-pin owed.

## Adopted

Nothing to adopt: the console's fold arrives with the copy (smoke DIAG-5).

## Gates

- Before the copy: `luacheck .` 0 / 0 in 82 files; `lua tests/run.lua` 674 passed, 0 failed, 1 skipped.
- After: `luacheck .` 0 / 0 in 82 files; `lua tests/run.lua` 674 passed, 0 failed, 1 skipped (Retail only).
