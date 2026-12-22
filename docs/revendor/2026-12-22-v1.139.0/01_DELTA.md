Delta: LibKa0s v1.138.0 -> v1.139.0

# 01 Delta: PremadeGroupsFilterExtension

Written 2026-12-22 on `feat/2026-12-22-ir-followups` (item FU-RV-PremadeGroupsFilterExtension of
Ka0sAddonsCommonTasks `docs/2026-12-22-IR_FOLLOWUPS/`, M2), following `/dev-copilot:wow-revendor-libka0s`
non-interactively: the run's spec (`03_SPEC.md` section 2) names no adoption for this addon. Library tag v1.139.0
(commit `d0373e9b`), a LOCAL tag not yet pushed (`git -C ../LibKa0s ls-remote --tags origin v1.139.0` prints
nothing). Taken from `git -C ../LibKa0s archive v1.139.0 LibKa0s testkit tools | tar -x -C <scratch>/ext`, never
from the working tree. Not a refresh: the provenance tag (v1.138.0) differs from v1.139.0.

## Step 0 and 3a, the base

`grep -n '[Bb]undles' CLAUDE.md` read `v1.138.0`, rolled by `f5c912b` (IR-RV-PremadeGroupsFilterExtension), the last
payload commit (`git log -1 --format=%H -- libs/LibKa0s tests/_kit`). Base **v1.138.0**. The payload before the
copy matched `git archive v1.138.0` (`diff -rq --strip-trailing-cr`): no difference but the seven Forever files the
`LibKa0s forever: no.` prune removed, and the pruned icons and sounds. Step 0 for this addon: the newest
single-tag bundle `2026-12-22-v1.138.0` states base v1.137.0, and the provenance before `f5c912b` was v1.137.0
(`git show f5c912b^:CLAUDE.md`): ok, no correction.

```
$ git -C ../LibKa0s log --oneline v1.138.0..v1.139.0
d4f23162 FU-LK-REL: v1.139.0's release record (bundle 20261222-193035, ANALYSIS, RESULTS row and band rulings, release-notes lines)
1444b261 FU-LK-REL: v1.139.0
53608c6f FU-LK-REL: two functions over CCN 15 split before the release run (OptionsTabbed part, VirtualBand paintBand)
be2377ce FU-LK-REV: review fixes (9 confirmed of 9)
11175901 FU-LK-TIPFONT: a tooltip's role fonts survive another addon's show (TooltipBlock 5, TooltipBlockRoles 2)
e9f7ac99 FU-LK-163: the export window prints to chat, takes host rows and remembers choices (ExportWindow 4, ExportChat 1)
a7e2eecd FU-LK-KEEP: a kept tab body carries the host's own objects and a host's later fill (OptionsTabbed 6)
3d1bb955 FU-LK-POOL: pooled reorder list takes kinds, heights, headings, host widgets and a stepped build (WidgetsReorder 9, WidgetsReorderPool 2)
4f1a29c7 FU-LK-VB: VirtualBand never redraws inside its own pass (WidgetsVirtualBand 2)
$ git -C ../LibKa0s diff --stat v1.138.0 v1.139.0 -- LibKa0s testkit | tail -1
 9 files changed, 2153 insertions(+), 186 deletions(-)
```

## 3b and 3c, per-file minors

3b: the vendored minors before the copy agreed with v1.138.0. 3c's loop over the tag's `LibKa0s.xml` and
`LibKa0sForever.xml`, rows that differ (empty old = new file in the range):

| File | Old | New |
|---|---|---|
| `TooltipBlock.lua` | 4 | 5 |
| `TooltipBlockRoles.lua` | 1 | 2 |
| `WidgetsReorder.lua` | 8 | 9 |
| `WidgetsReorderPool.lua` | 1 | 2 |
| `WidgetsVirtualBand.lua` | 1 | 2 |
| `ExportWindow.lua` | 3 | 4 |
| `ExportChat.lua` | (new) | 1 |
| `OptionsTabbed.lua` | 5 | 6 |

No new major; no Forever file moved. No cross-major skew after the copy.

## 3d, diffs

Before the copy: no `Only in libs/` or `Only in tests/_kit/` line beyond the Forever prune's files, so nothing was
removed upstream. After the copy and before the prune: content clean and bytes clean, both payloads, both
directions. The kit did not change (`tests/_kit` matched the tag before the copy).

## 3e, consumption map

Unchanged from the v1.138.0 bundle: Compat, Core, DebugLog, Env, Launcher, Lifecycle, Media, Skin, Widgets, Tooltip,
Options, Schema, Slash. Moved majors this addon looks up: Widgets (but no `ReorderList`, `ReorderPool` or
`VirtualBand` call outside `libs/`) and Options (no `keep` tab). Not consumed: TooltipBlock, Export.

## 3f, kit revision

`grep -n 'Kit.VERSION'`: 81 -> 81. Both payloads copied together.

## 3g, contract delta

Read from the tag's `CHANGELOG.md` v1.139.0 block (*What a consumer owes* per section).

- **Minor pins:** `grep -rn "KIT_VERSION\|MODULES" tests --include='*.lua' | grep -v _kit` finds none.
- **Harness by name:** `tests/loader.lua` hand-types the file list, so it adds `ExportChat.lua` after
  `ExportWindow.lua` (XML order).
- **OptionsTabbed 6:** the Options stub checked by `Kit.assertSurfaceParity` adds `KeepOwn` and `KeepDefer`.
- **Export stub:** the addon builds none.
- No `__Attach*` call outside `libs/` (`grep -rn '__Attach[A-Za-z]*' --include='*.lua' --exclude-dir=libs
  --exclude-dir=_kit .`), so no host-supplied member's call site can have moved.

### Blockers (fixed in the re-vendor commit)

1. `tests/loader.lua`: `libs/LibKa0s/ExportChat.lua` added after `ExportWindow.lua`.
2. `settings/OptionsSetup.lua`: the library-absent stub gains `KeepOwn` (answers false, records nothing) and
   `KeepDefer` (answers the library's own no-body triple: a `part` that runs its fill, a no-op `done`, false).

## 3h, tags vendored and never recorded

None (the audit walk, provenance rolls included, lists nothing outside the recorded set).

## 3i and 3j, the declarations

Kept as they were: `LibKa0s icons: chevron-down, chevron-up, clear, close, confirm, copy, expand, eye, info,
minimise, move, reset, settings, volume-high.` and `LibKa0s forever: no.` (no `LibKa0s sounds:` line). Nothing in
this range adds a library-drawn icon. No test assumes the whole icon folder.
