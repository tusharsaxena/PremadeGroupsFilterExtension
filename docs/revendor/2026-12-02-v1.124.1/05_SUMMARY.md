# 05 Summary: PremadeGroupsFilterExtension, LibKa0s v1.124.0 -> v1.124.1

Written 2026-12-02 by RV1241-PGFE (run `Ka0sAddonsCommonTasks/docs/2026-12-02-LIBKA0S_V1_124_1_HOTFIX/`). Steps 0 to
4 and 8 only. There are no candidates: the release adds no surface, so there is no `02_CANDIDATES.md`,
`03_DECISIONS.md` or `04_EXECUTION_PLAN.md`.

## The delta

- Base v1.124.0, from the `CLAUDE.md` provenance line, which agrees with the last payload commit (`287a20f`).
- Eight minors moved: WidgetsDragPlace 1 -> 2, Feed 3 -> 4, FeedModel 5 -> 6, FeedRow 4 -> 5, FeedRowFit 1 -> 2,
  FeedInput 2 -> 3, FeedPreview 1 -> 2, Callout 6 -> 7. Keys: Widgets `31.4.7.18.3.8.8.7.3.2.2`, Feed `4.6.5.2.3.2`,
  Callout `7.1.1.6`. No file added or removed, kit still revision 68, no `NEEDS_*` floor rises.
- Step 0 pre-flight ok; no span bundle (every vendored tag is recorded); no base correction.

## What arrived for free (class A)

Every payload number reader (`finite`) in WidgetsDragPlace, the six Feed files and Callout now asks `issecretvalue`
before it compares a value, so a secret extent, edge or number no longer raises "attempt to compare ... a secret
number value". The addon consumes all three majors (Widgets 25 lookup sites, Feed 5, Callout 3).

## Blockers

None. The superseded API documents say "Re-vendor. Nothing in a host changes", and the member manifests list the same
names at both keys. No `__Attach` seam in the addon.

## The copy

- Both payloads copied whole from `git archive v1.124.1`. Before the prune, content and byte diffs against the extract
  were empty for both payloads.
- `CLAUDE.md` provenance rolled to v1.124.1; the `LibKa0s icons:` line under it kept unchanged. `tools/prune-icons.lua`
  (the tag's own) kept the twelve declared icons and removed the 362-file sound pack (no `LibKa0s sounds:` line). Net
  change under `libs/LibKa0s/`: the eight files above. README credits unchanged (Open Iconic only).
- Doc lines rolled to v1.124.1: `docs/ARCHITECTURE.md:34`, `docs/module-map.md:4`. No test pin moved.

## Gate

- `ka0s-bounded luacheck .`: 0 warnings / 0 errors in 77 files.
- `ka0s-bounded lua tests/run.lua`: 595 passed, 0 failed, 1 skipped, 596 total. Totals unchanged, so
  `docs/test-cases.md` and the README badge stay as they are. Retail-only: no Forever run is owed.
- 1500-line cap: the longest authored Lua file is `modules/Panel.lua` at 1359 lines.
