Delta: LibKa0s v1.124.0 -> v1.124.1

# 01 Delta: PremadeGroupsFilterExtension

Written 2026-12-02 by RV1241-PGFE (run `Ka0sAddonsCommonTasks/docs/2026-12-02-LIBKA0S_V1_124_1_HOTFIX/`),
before the copy. Library tag v1.124.1 (`2189d2e0`, pushed), taken from `git -C ../LibKa0s archive v1.124.1
LibKa0s testkit tools`, never from the working tree.

## Step 0, pre-flight

The newest single-tag bundle is `docs/revendor/2026-12-01-v1.124.0/`, line 1 `Delta: LibKa0s v1.113.0 -> v1.124.0`.
The provenance line at the parent of the commit that rolled it to v1.124.0 (`287a20f`) names v1.113.0: **ok**, no
correction owed.

## 3a, claimed version (the base)

```
$ grep -n '[Bb]undles' CLAUDE.md
52:Bundles [LibKa0s](https://github.com/tusharsaxena/LibKa0s) v1.124.0 (MIT).
$ c=$(git log -1 --format=%H -- libs/LibKa0s tests/_kit)    # 287a20f (RV124-PGFE)
$ git show "$c:CLAUDE.md" | grep -oE 'Bundles \[LibKa0s\]\([^)]*\) v[0-9.]+'
Bundles [LibKa0s](https://github.com/tusharsaxena/LibKa0s) v1.124.0
```

The two agree. Base **v1.124.0**. `git -C ../LibKa0s log --oneline v1.124.0..v1.124.1` lists 6 commits (the
v1.124.0 sync-docs merge and the v1.124.1 hotfix); `git diff --stat v1.124.0 v1.124.1` reads 29 files changed,
4699 insertions(+), 101 deletions(-), most of it the new API documents. In the two payloads only eight files change:
`git diff --name-only v1.124.0 v1.124.1 -- LibKa0s testkit` lists `Callout.lua`, `Feed.lua`, `FeedInput.lua`,
`FeedModel.lua`, `FeedPreview.lua`, `FeedRow.lua`, `FeedRowFit.lua` and `WidgetsDragPlace.lua`. Nothing in `testkit/`.

## 3b, actual version

The vendored minors are those of v1.124.0, file for file (the 3c loop's `old:` column). The payload today matches
`git archive v1.124.0`: `diff -rq` of the extract against `libs/LibKa0s` shows only the undeclared icons and the
sound pack the prune removed, and against `tests/_kit` nothing. Claim and fact agree.

## 3c, per-file minor delta (files whose constant moved, `LibKa0s.xml` at v1.124.1, 107 `.lua` files)

| File | Old | New |
|---|---|---|
| `Feed.lua` | `LibKa0s-Feed-1.0`, 3 | 4 |
| `FeedModel.lua` | `MODEL_MINOR` 5 | 6 |
| `FeedRow.lua` | `ROW_MINOR` 4 | 5 |
| `FeedRowFit.lua` | `FIT_MINOR` 1 | 2 |
| `FeedInput.lua` | `INPUT_MINOR` 2 | 3 |
| `FeedPreview.lua` | `PREVIEW_MINOR` 1 | 2 |
| `Callout.lua` | `LibKa0s-Callout-1.0`, 6 | 7 |
| `WidgetsDragPlace.lua` | `PLACE_MINOR` 1 | 2 |

Every other file's constant is equal. No file is new and none is removed. Version keys: Widgets
`31.4.7.18.3.8.8.7.3.2.1` -> `31.4.7.18.3.8.8.7.3.2.2`, Feed `3.5.4.1.2.1` -> `4.6.5.2.3.2`, Callout `6.1.1.6` ->
`7.1.1.6`. No consumer file is behind: no cross-major skew. No `NEEDS_*` floor rises.

## 3d, both diffs

Against the claimed tag v1.124.0: content clean, bytes clean (apart from the declared icon carve-out and the
undeclared sound pack). Nothing has forked. Against v1.124.1 the difference is exactly the eight files above.

## 3e, consumption map

`grep -rnoE 'LibStub\("LibKa0s-[A-Za-z]+-1\.0", true\)' . --include='*.lua' | grep -v /libs/ | grep -v /tests/`:
the addon looks up Callout (3 sites), Feed (5) and Widgets (25), so all three moved majors are consumed.

## 3f, kit revision

`Kit.VERSION = 68` in both the extract and `tests/_kit/framework.lua`. The kit does not move; both payloads are still
copied whole, so the pairing rule holds by construction.

## 3g, contract delta

None. Each superseded document gains only a `## Moving to <new key>` note, "Re-vendor. Nothing in a host changes":
the private `finite` reader asks `issecretvalue` before it compares a value (LibKa0s `docs/api/Widgets/
version-31.4.7.18.3.8.8.7.3.2.1-docs.md`, `docs/api/Feed/version-3.5.4.1.2.1-docs.md`, `docs/api/Callout/
version-6.1.1.6-docs.md`). The member manifests (`members-*.json`) list the same names at both keys for all three
majors. `grep -rn '__Attach' --include='*.lua'` outside `libs/` and `tests/_kit/` finds no host-supplied seam.
**Blockers: none.**

## 3h, unrecorded vendored tags

The listing (horizon 2026-10-22) prints nothing: every tag this addon vendored has a bundle. No span bundle.

## 3i, the icon declaration

Kept unchanged, decided by the run: `LibKa0s icons: chevron-down, chevron-up, clear, close, confirm, copy, eye, info,
move, reset, settings, volume-high.` (`CLAUDE.md:53`, the next line under the provenance line). Hand lists have
drifted before (KickCD `tests/test_mediasetup.lua:28`, WhatGroup `tests/test_mediasetup.lua:19`); the owner's
in-client smoke is the backstop.

## 3j, tests that assume the whole icon folder

`grep -rn "media/icons\|lib.ICONS\|\.ICONS)" tests --include='*.lua' | grep -v /_kit/` finds nothing.

## Exact pins

No test in `tests/` (outside `_kit/`) pins an exact minor or version key of Widgets/WidgetsDragPlace, Feed or
Callout. `tests/loader.lua`'s file list is unchanged (no file added or removed). Doc lines that state the bundled
version as current, to roll to v1.124.1: `CLAUDE.md:52`, `docs/ARCHITECTURE.md:34`, `docs/module-map.md:4`.
Lines that attribute a past change to v1.124.0 stay as they are: `docs/ARCHITECTURE.md:352` and `:385`, the
SKIN-59 and APPLY-28 entries in `docs/smoke-tests.md`, and `docs/testing.md:39`, which names the kit revision and tag
`test_toc_paths` arrived with (kit revision 68 is unchanged).
