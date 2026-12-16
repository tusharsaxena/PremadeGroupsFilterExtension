Delta: LibKa0s v1.134.0 -> v1.135.0

# 01 Delta: PremadeGroupsFilterExtension

Written 2026-12-16 on `feat/2026-12-16-owner-feedback-r8b` (item R8B-RV1 of Ka0sAddonsCommonTasks
`docs/2026-12-15-OWNER_FEEDBACK_ROUND8/`, round 8b), following `/dev-copilot:wow-revendor-libka0s` (dev-copilot
2.31.2), with no owner interview: the run's grip brief (`plan-data/grip-brief.md`) decides the adoption. Library tag
v1.135.0 (commit `ec4c6d03`), a LOCAL tag not yet pushed. Taken from
`git -C ../LibKa0s archive v1.135.0 LibKa0s testkit tools | tar -x -C <scratch>/new`, never from the working tree.
Not a refresh: the provenance tag (v1.134.0) differs from v1.135.0.

## 3a, claimed version (the base)

`CLAUDE.md`'s provenance line read `v1.134.0`, set by the `FF-1` commit (`6053c0d`), which is also the last payload
commit. Base **v1.134.0**; its bundle is `../2026-12-15-v1.134.0/`, so no tag goes unrecorded (3h).

```
$ git -C ../LibKa0s log --oneline v1.134.0..v1.135.0
ec4c6d03 R8B-LK2: v1.135.0's release record (bundle 20261216-015148, ANALYSIS, RESULTS row, release-notes lines)
07386942 R8B-LK2: v1.135.0
c6f27cd2 R8B-LK1: a locked window hides its resize grip (Core 22, WidgetsHeader 7, Widgets 33, OptionsComposeMaster 4)
a4124ae9 Merge feat/2026-12-15-fade-fold-marker: window and display fade (LibKa0s#98) and the folded test/sim marker
$ git -C ../LibKa0s diff --stat v1.134.0 v1.135.0 -- LibKa0s testkit
 LibKa0s/Core.lua                 | 78 ++++++++++++++++++++++++++++++++--------
 LibKa0s/OptionsComposeMaster.lua |  6 ++--
 LibKa0s/Widgets.lua              | 30 ++++++++--------
 LibKa0s/WidgetsHeader.lua        | 30 +++++++++++-----
 4 files changed, 103 insertions(+), 41 deletions(-)
```

## 3b to 3d, versions and diffs

| File | Old | New |
|---|---|---|
| `Core.lua` | `MINOR` 21 | 22 |
| `Widgets.lua` | `MINOR` 32 | 33 |
| `WidgetsHeader.lua` | `HEADER_MINOR` 6 | 7 |
| `OptionsComposeMaster.lua` | `MASTER_MINOR` 3 | 4 |

Command: 3c's loop over the tag's `LibKa0s.xml`, printing only the rows that differ. No payload file is new, no
major is new and no `NEEDS_*` floor rises. Kit revision stays 76. After the copy and before the prune, `diff -rq`
both directions, with and without `--strip-trailing-cr`, over both payloads printed nothing.

## 3e, consumption map

Unchanged from v1.134.0's bundle. The moved majors this addon looks up are Core (through `core/CoreSetup.lua`),
Widgets and Options.

## 3f, kit revision

76 -> 76, both payloads copied together. No addon suite pins `KIT_VERSION`, a `MODULES` entry or a library minor.

## 3g, contract delta, and the releasing.md step 8 duties for v1.135.0

- **Core 22, `MakeResizable`'s `isLocked`, `grip:Sync()`, `SyncResizeGrips`**: additive. The addon builds no
  resizable window of its own
  (`grep -rnE "MakeResizable|resizeGrip|StartSizing|SetResizable|gripShown|SetGrip" --include='*.lua' --exclude-dir=libs --exclude-dir=_kit .`
  is empty), so nothing passes `isLocked` and nothing owes a sync.
- **Widgets 33 (`Footer`'s inset follows its grip) and WidgetsHeader 7 (`Fold` keeps a locked grip hidden)**: the
  addon calls neither `W.Footer` nor `W.Fold`
  (`grep -rnE "Footer\(|\.Fold\(" --include='*.lua' --exclude-dir=libs --exclude-dir=_kit .` is empty).
- **OptionsComposeMaster 4, the plain *Lock frame* tooltip**: the addon has no *Lock frame* row and no suite or doc
  carries the old sentence (`grep -rn "Stop the frame" --exclude-dir=libs --exclude-dir=_kit .` is empty).
- **Re-pinned minors**: none; no suite pins Core 21, Widgets 32, WidgetsHeader 6 or OptionsComposeMaster 3.
- **CoreSetup stubs**: the library-absent branch of `core/CoreSetup.lua` stubs `NS` members one by one, not the Core
  library table, and `tests/test_surface_parity.lua` compares it against the live `NS`, not against
  `LibKa0s-Core-1.0`. No stub owes `SyncResizeGrips`.

### Blockers

None.

## 3h, tags vendored and never recorded

None: v1.134.0 has its bundle.

## 3i, the icon declaration

Kept unchanged (fourteen names); the release draws no new catalog icon. The prune kept the declared icons and
removed the 362 `callout` sound files the copy brought back (no `LibKa0s sounds:` line).

## 3j, tests that assume the whole icon folder

`grep -rn "media/icons\|lib.ICONS\|\.ICONS)" tests --include='*.lua' | grep -v '/_kit/'` is empty. No blocker.

## Baseline gate before the copy

`luacheck .` 0 / 0 in 83 files; `lua tests/run.lua` 691 passed, 0 failed, 1 skipped.
