Delta: LibKa0s v1.132.0 -> v1.133.0

# 01 Delta: PremadeGroupsFilterExtension

Written 2026-12-14 on `feat/2026-12-13-issue-batch` (item RV133-PGFE of Ka0sAddonsCommonTasks
`docs/2026-12-13-ISSUE_BATCH/M6_MINIMIZE_ROLLOUT.md`), following `/dev-copilot:wow-revendor-libka0s` (dev-copilot
2.30.0), with no owner interview (the run's rule). Library tag v1.133.0 (commit `07813e50`), a LOCAL tag not yet
pushed (`git -C ../LibKa0s ls-remote --tags origin v1.133.0` prints nothing); the run's plan names it as the
payload. Taken from `git -C ../LibKa0s archive v1.133.0 LibKa0s testkit tools | tar -x -C <scratch>/new`, never
from the working tree. Not a refresh: the provenance tag (v1.132.0) differs from v1.133.0.

## 3a, claimed version (the base)

`CLAUDE.md`'s provenance line read `v1.132.0`, set by the `RV-PGFE` commit of the same branch, and the last
payload commit agrees. Base **v1.132.0**; its bundle is `../2026-12-13-v1.132.0/`, so no tag goes unrecorded (3h).

```
$ git -C ../LibKa0s log --oneline v1.132.0..v1.133.0
07813e50 LK-139: v1.133.0's release record (bundle 20261214-102353, ANALYSIS, RESULTS row, release-notes lines)
39231f1e LK-139: v1.133.0
cd765532 LK-139: the debug console folds to its title bar (DebugLogWindow minor 6)
183b1cdf LK-139: characterization before the console fold (console body shown, no mark on copy or step panel)
$ git -C ../LibKa0s diff --stat v1.132.0 v1.133.0 -- LibKa0s testkit
 LibKa0s/DebugLogWindow.lua | 103 ++++++++++++++++++++++++++++++++++++++++-----
```

## 3b to 3d, versions and diffs

| File | Old | New |
|---|---|---|
| `DebugLogWindow.lua` | `WINDOW_MINOR` 5 | 6 |

Every other file is unchanged; no file added or removed, no major new, no `NEEDS_*` floor rises. Kit revision
stays 75. Before the copy, `diff -rq --strip-trailing-cr <scratch>/new/LibKa0s libs/LibKa0s` showed only
`DebugLogWindow.lua` and the undeclared icons and sounds; `tests/_kit` matched the tag exactly. After the copy and
before the prune both diffs, both directions, with and without `--strip-trailing-cr`, were empty.

## 3e, consumption map

Unchanged from v1.132.0's bundle. The moved major, DebugLog, is consumed (`core/DebugLogSetup.lua`); every
console this addon opens (`/pgfe debug`) carries the new mark from the copy on.

## 3f, kit revision

75 on both sides. No addon suite pins `KIT_VERSION`, a `MODULES` entry or a library minor
(`grep -rnE 'KIT_VERSION|Kit.VERSION|_MINOR|MODULES' tests --include='*.lua' | grep -v '/_kit/'` is empty).
`tests/loader.lua` needs no new entry (no file added).

## 3g, contract delta

- **DebugLogWindow 6** (LK-139, LibKa0s#139, ruling D9): the console's title bar reads Copy | Clear | minimize |
  settings | close, and one `W.Fold` folds it to its title bar for the session (no saved state). The CHANGELOG's
  consumer re-pins are a suite pinning `titleBarOffsets` (Clear -54 to -78, Copy -78 to -102), the console's
  title-bar order or minimum width, or `MODULES.DebugLogWindow` 5. This addon's suite pins none of them
  (`grep -rnE 'titleBarOffsets|DebugLogWindow|minimizeButton' tests --include='*.lua' | grep -v '/_kit/'` names
  only `tests/loader.lua`'s load list). Nothing to re-pin.

### Blockers

One, fixed in the copy commit: the mark draws two catalog icons, `expand` and the minimize face, that the icon
declaration did not name, so the prune would have removed them and the console would draw blank marks. Both now
join the `LibKa0s icons:` line (fourteen names), and `tests/prose_waivers.lua` waives the catalog's spelling of
the minimize face's name in `CLAUDE.md` alone.

## 3h, tags vendored and never recorded

None: v1.132.0 has its bundle.

## 3i, the icon declaration

The next non-blank line after the provenance line, grown by the two names above. No `LibKa0s sounds:` line, so
sounds stay `none` (the prune removed the 362 `callout` files the copy brought back).

## 3j, tests that assume the whole icon folder

`grep -rn "media/icons\|lib.ICONS\|\.ICONS)" tests --include='*.lua' | grep -v '/_kit/'` is empty. No blocker.

## Baseline gate before the copy

`luacheck .` 0 / 0 in 82 files; `lua tests/run.lua` 674 passed, 0 failed, 1 skipped.
