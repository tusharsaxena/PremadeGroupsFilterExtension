Delta: LibKa0s v1.131.1 -> v1.132.0

# 01 Delta: PremadeGroupsFilterExtension

Written 2026-12-13, before the copy, on `feat/2026-12-13-issue-batch` (item RV-PGFE of Ka0sAddonsCommonTasks
`docs/2026-12-13-ISSUE_BATCH/`, milestone M2), following `/dev-copilot:wow-revendor-libka0s` (dev-copilot
2.30.0). Library tag v1.132.0 (commit `0c70eaf4`), a LOCAL tag not yet pushed
(`git -C ../LibKa0s ls-remote --tags origin v1.132.0` prints nothing); the run's plan names it as the payload.
Taken from `git -C ../LibKa0s archive v1.132.0 LibKa0s testkit tools | tar -x -C <scratch>/new`, never from the
working tree. Not a refresh: the provenance tag (v1.131.1) differs from v1.132.0.

## Step 0, pre-flight

Run for this addon (the other roster rows are their own items in this pass):

```
PremadeGroupsFilterExtension  2026-12-10-v1.131.0  base v1.130.1  vendored-before v1.130.1@e11d920  ok
```

No correction is owed to an earlier bundle.

## 3a, claimed version (the base)

```
$ grep -n '[Bb]undles' CLAUDE.md
57:Bundles [LibKa0s](https://github.com/tusharsaxena/LibKa0s) v1.131.1 (MIT).
$ c=$(git log -1 --format=%H -- libs/LibKa0s tests/_kit)    # 6987c9b (RV-1311, the v1.131.1 re-vendor)
$ git show "$c:CLAUDE.md" | grep -oE 'Bundles \[LibKa0s\]\([^)]*\) v[0-9]+\.[0-9]+\.[0-9]+'
Bundles [LibKa0s](https://github.com/tusharsaxena/LibKa0s) v1.131.1
$ git log --format='%h %s' "$c..HEAD" -- CLAUDE.md
1be515f SD-FIN-07: sync docs with the code (LibKa0s v1.131.1, newest test record, wired majors, perf sweep count)
```

The two agree (the later `CLAUDE.md` commit left the line alone). Cross-check against v1.131.1 (`git -C ../LibKa0s
archive v1.131.1 LibKa0s testkit`, `diff -rq`): `tests/_kit` matches exactly; `libs/LibKa0s` differs only by the
undeclared icons and `Only in <scratch>/claimed/LibKa0s/media/sounds: callout` (no `LibKa0s sounds:` line, so
sounds are `none`). Base **v1.131.1**.

```
$ git -C ../LibKa0s log --oneline v1.131.1..v1.132.0
0c70eaf4 LK-TAG: v1.132.0's release record (bundle 20261213-225640, ANALYSIS, RESULTS row, release-notes line)
9371f3da LK-TAG: v1.132.0
af5e44a2 LK-REV: a frame pick always hands the keyboard on; the real-name recorder reaches metatable methods
05ef2fc2 LK-EUI: an EllesmereUI-painted checkbox keeps its inset and hover (SkinEUI minor 5)
534096c5 LK-TABS: a muted tab, a grayed label for a switched-off section (OptionsTabs minor 19)
8a432870 LK-FP: a frame picker peeled from Aura Master (WidgetsFramePick minor 1)
3f6c5604 LK-135: the Lock frame preview sentence names the player's own content (OptionsComposeMaster minor 3)
b517dfd6 LK-136: a perf capture names its client, and on Forever its whole player (Perf minor 19)
a5e713a3 LK-137: a stock minimize mark and a fold helper (WidgetsHeader minor 5)
173ca1e1 LK-138: the sample "you" (Sim minor 9) and the kit's real-name check (revision 75)
$ git -C ../LibKa0s diff --stat v1.131.1 v1.132.0 -- LibKa0s testkit
 LibKa0s/LibKa0s.xml              |   1 +
 LibKa0s/OptionsComposeMaster.lua |   9 +-
 LibKa0s/OptionsTabs.lua          |  34 +++-
 LibKa0s/Perf.lua                 |  69 ++++++--
 LibKa0s/Sim.lua                  |  53 +++++-
 LibKa0s/SkinEUI.lua              |  25 ++-
 LibKa0s/WidgetsFramePick.lua     | 368 +++++++++++++++++++++++++++++++++++++++
 LibKa0s/WidgetsHeader.lua        | 255 ++++++++++++++++++++++++++-
 testkit/README.md                |  27 ++-
 testkit/framework.lua            |   6 +-
 testkit/real_name.lua            | 229 ++++++++++++++++++++++++
```

## 3b, actual version

`grep -hoE 'local (MAJOR, )?[A-Z_]*MINOR *= *("[^"]+", *)?[0-9]+' libs/LibKa0s/*.lua` lists 113 constants at the
v1.131.1 minors. They agree with the claimed v1.131.1. No disagreement.

## 3c, per-file minor delta (`LibKa0s.xml` at v1.132.0: 114 `.lua` files)

| File | Old | New |
|---|---|---|
| `SkinEUI.lua` | `EUI_MINOR` 4 | 5 |
| `WidgetsHeader.lua` | `HEADER_MINOR` 4 | 5 |
| `WidgetsFramePick.lua` | (new) | `FRAMEPICK_MINOR` 1 |
| `OptionsTabs.lua` | `TABS_MINOR` 18 | 19 |
| `OptionsComposeMaster.lua` | `MASTER_MINOR` 2 | 3 |
| `Perf.lua` | `MINOR` 18 | 19 |
| `Sim.lua` | `MINOR` 8 | 9 |

Every other file is unchanged. One file added, none removed, no major new, no `NEEDS_*` floor rises. The copy
closes the gap; no cross-major skew remains.

## 3d, both diffs (before the copy)

```
$ diff -rq --strip-trailing-cr <scratch>/new/LibKa0s libs/LibKa0s | grep -v '^Only in <scratch>.*/media/icons'
Files .../LibKa0s.xml, OptionsComposeMaster.lua, OptionsTabs.lua, Perf.lua, Sim.lua, SkinEUI.lua,
  WidgetsHeader.lua differ
Only in <scratch>/new/LibKa0s: WidgetsFramePick.lua
Only in <scratch>/new/LibKa0s/media/sounds: callout
$ diff -rq <scratch>/new/LibKa0s libs/LibKa0s | ...       # the same nine lines
$ diff -rq --strip-trailing-cr <scratch>/new/testkit tests/_kit
Files .../README.md and tests/_kit/README.md differ
Files .../framework.lua and tests/_kit/framework.lua differ
Only in <scratch>/new/testkit: real_name.lua
```

Exactly the range's files; the rest is the declarations. No `Only in libs/LibKa0s` or `Only in tests/_kit` line.

## 3e, consumption map

Unchanged from v1.131.0's bundle: Env, Lifecycle, Media, Launcher, Compat, Core, DebugLog, Widgets
(`core/WidgetsSetup.lua:32`), Skin (`core/SkinSetup.lua:93`, `modules/Diagnostics.lua:91`), Tooltip
(`modules/PanelRows.lua:106`, `:130`), Options (`settings/OptionsSetup.lua:11`), Schema
(`settings/SchemaSetup.lua:187`), Slash (`settings/Slash.lua:86`). No lookup of **Sim** or **Perf** in the addon's
own code (the addon runs no sim and holds the performance-§12 no-combat-path exemption); the suite loads Sim's
files through `tests/loader.lua` only.

Moved majors that are consumed: Widgets (WidgetsHeader 5, WidgetsFramePick 1), Options (OptionsTabs 19,
OptionsComposeMaster 3), Skin (SkinEUI 5).

## 3f, kit revision and the pairing rule

```
$ grep -n 'Kit.VERSION' <scratch>/new/testkit/framework.lua tests/_kit/framework.lua
<scratch>/new/testkit/framework.lua:20:Kit.VERSION = 75
tests/_kit/framework.lua:20:Kit.VERSION = 74
```

Kit revision 75 arrives with the library in the same commit (the pairing rule, met by construction). No addon
suite pins `KIT_VERSION` or any `MODULES` entry
(`grep -rnE 'KIT_VERSION|Kit.VERSION|_MINOR|MODULES' tests --include='*.lua' | grep -v '/_kit/'` is empty), so
the CHANGELOG's re-pins owe nothing. The one by-name list is `tests/loader.lua`'s library load list, which gains
`WidgetsFramePick.lua` after `WidgetsDragPlace.lua` in the copy commit. No suite stubs the Widgets or Sim table by
name, counts Perf report lines, or compares the Lock frame tooltip.

## 3g, contract delta

- **WidgetsHeader 5**: `W.HeaderButtons` gains an optional `minimize` spec and `W.Fold`. Additive: the addon's
  strip (`modules/Panel.lua:253`, through `NS.HeaderButtons`) passes no `minimize`, so it builds as before.
- **WidgetsFramePick 1**: new surface, not called.
- **OptionsTabs 19**: a tab's optional `muted`. `setTabFont` now sets the label alpha to 1 on every dress of a
  tab that is not muted, which is the look it already had.
- **OptionsComposeMaster 3**: only `LOCK_PREVIEW_TIP`'s wording. The addon's `MasterControls` call
  (`settings/Panel.lua:53`) passes no lock path, so the sentence is never drawn here.
- **SkinEUI 5**: the Checkbox facade now hands EllesmereUI `borderInset` and `hover`. The addon already passes
  `S.Checkbox(cb, { borderInset = CHECK_INSET })` (`modules/Panel.lua:354-355`), so it reaches the addon on the
  copy (class A), visible only under EllesmereUI (smoke SKIN-60).

`grep -rn '__Attach[A-Za-z]*' . --include='*.lua' --exclude-dir=libs --exclude-dir=Libs --exclude-dir=_kit` is
empty.

### Blockers

None.

## 3h, tags vendored and never recorded

Horizon 2026-10-22: 30 vendored tags, 29 recorded. Unrecorded: `v1.131.1` (the `RV-1311` hotfix re-vendor,
`6987c9b`, no bundle). Back-filled by the span bundle `../2026-12-13-v1.131.1-v1.131.1/`.

## 3i, the icon declaration

```
$ grep -n 'LibKa0s icons:' CLAUDE.md
58:LibKa0s icons: chevron-down, chevron-up, clear, close, confirm, copy, eye, info, move, reset, settings, volume-high.
```

The next non-blank line after the provenance line, kept unchanged. The provenance line ends at `(MIT).`, so no
split. The new `minimise`/`expand` art belongs to `W.HeaderButtons`' `minimize` mark, which this addon does not
use, so nothing joins the line. Hand lists have drifted before (KickCD `tests/test_mediasetup.lua:28`, WhatGroup
`tests/test_mediasetup.lua:19`); the owner's in-client smoke stays the backstop. No `LibKa0s sounds:` line, so
sounds stay `none`.

## 3j, tests that assume the whole icon folder

`grep -rn "media/icons\|lib.ICONS\|\.ICONS)" tests --include='*.lua' | grep -v '/_kit/'` is empty. No blocker.

## Other pre-copy reads

- README provenance line: `grep -n -i 'bundles \[LibKa0s' README.md` is empty.
- Dead stub mirrors: `grep -rn '__releaseChrome' . --include='*.lua' --exclude-dir=libs --exclude-dir=_kit` is empty.
- Baseline gate before the copy: `luacheck .` 0 / 0 in 78 files; `lua tests/run.lua` 639 passed, 0 failed, 1
  skipped.
