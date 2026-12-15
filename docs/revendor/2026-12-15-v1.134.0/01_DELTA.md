Delta: LibKa0s v1.133.0 -> v1.134.0

# 01 Delta: PremadeGroupsFilterExtension

Written 2026-12-15 on `feat/2026-12-15-fade-fold-marker` (item FF-1 of Ka0sAddonsCommonTasks
`docs/2026-12-15-FADE_AND_FOLDED_MARKER/`), following `/dev-copilot:wow-revendor-libka0s` (dev-copilot 2.30.0),
with no owner interview: the run's plan decides the adoption (calls C1-C8). Library tag v1.134.0 (commit
`a7d4b3a8`), a LOCAL tag not yet pushed; the run's plan names it as the payload. Taken from
`git -C ../LibKa0s archive v1.134.0 LibKa0s testkit tools | tar -x -C <scratch>/new`, never from the working tree.
Not a refresh: the provenance tag (v1.133.0) differs from v1.134.0.

## 3a, claimed version (the base)

`CLAUDE.md`'s provenance line read `v1.133.0`, set by the `RV133-PGFE` commit, and the last payload commit
agrees. Base **v1.133.0**; its bundle is `../2026-12-14-v1.133.0/`, so no tag goes unrecorded (3h).

```
$ git -C ../LibKa0s log --oneline v1.133.0..v1.134.0
a7d4b3a8 LK-REL: v1.134.0's release record (bundle 20261215-105244, ANALYSIS, RESULTS row, release-notes lines)
c80e28ef LK-REL: v1.134.0's release gate, three functions split under CCN 15
fda63234 LK-REL: v1.134.0
c3d7a6a8 LK-REV: fader shows a frame whose fade-out someone else ended, and keeps an OnHide's new fade
0605e005 LK-FADE: the window fade (LibKa0s#98), its Options rows, every library window routed
dad7f028 LK-FOLD: the fold's mode marker (WidgetsHeader minor 6)
c0f12ea0 Merge feat/2026-12-13-issue-batch: 2026-12-13 issue batch and the minimize rollout
dae90103 LK-139: releasing.md lists minimise and expand as host-declared icons for the console's mark
$ git -C ../LibKa0s diff --stat v1.133.0 v1.134.0 -- LibKa0s testkit
 15 files changed, 932 insertions(+), 44 deletions(-)
```

## 3b to 3d, versions and diffs

| File | Old | New |
|---|---|---|
| `WidgetsFade.lua` | (new) | `FADE_MINOR` 1 |
| `WidgetsCopyWindow.lua` | `COPY_MINOR` 8 | 9 |
| `WidgetsHeader.lua` | `HEADER_MINOR` 5 | 6 |
| `OptionsAppearance.lua` | `APPEARANCE_MINOR` 8 | 9 |
| `OptionsSkinPicker.lua` | `PICKER_MINOR` 13 | 14 |
| `DebugLog.lua` | `MINOR` 24 | 25 |
| `ExportWindow.lua` | `WINDOW_MINOR` 1 | 2 |
| `PerfPanel.lua` | `PANEL_MINOR` 14 | 15 |
| `SimPanelRender.lua` | `RENDER_MINOR` 7 | 8 |
| `IconBrowser.lua` | `BROWSER_MINOR` 4 | 5 |
| `WaypointArrow.lua` | `MINOR` 4 | 5 |

Command: 3c's loop over the tag's `LibKa0s.xml`. `LibKa0s.xml` gains `WidgetsFade.lua` after
`WidgetsFramePick.lua`; no major is new and no `NEEDS_*` floor rises. Kit revision 75 -> 76 (`mock_base.lua` sets
`LIBKA0S_FADE_MODE = "instant"`). After the copy and before the prune, `diff -rq` both directions, with and without
`--strip-trailing-cr`, over both payloads printed nothing.

## 3e, consumption map

Unchanged from v1.133.0's bundle: Core, Compat, DebugLog, Env, Launcher, Lifecycle, Media, Options, Schema,
Skin, Slash, Tooltip and Widgets are looked up outside `libs/` and `tests/`. The moved majors this addon consumes
are Widgets (copy window, header, the new fade), Options (OptionsAppearance, OptionsSkinPicker) and DebugLog.

## 3f, kit revision

75 -> 76, both payloads copied together. No addon suite pins `KIT_VERSION`, a `MODULES` entry or a library minor
(`grep -rnE 'KIT_VERSION|Kit.VERSION|_MINOR|MODULES' tests --include='*.lua' | grep -v '/_kit/'` names only a
comment in `tests/prose_waivers.lua`).

## 3g, contract delta

- **Logical IsShown on library windows** (DebugLog 25, PerfPanel 15, SimPanelRender 8, WaypointArrow 5): false
  from the start of a fade-out. No host site reads a library window's shown state
  (`grep -rnE 'IsPanelShown|DebugLog.*IsShown|CopyWindow|ExportWindow|WaypointArrow|SimPanel' core modules settings`
  is empty). Nothing to bind.

### Blockers

Two, both fixed in the copy commit:

1. `tests/loader.lua`'s explicit LibKa0s list (anti-pattern #48) lacked the new `WidgetsFade.lua`; the harness
   case "the explicit LibKa0s list matches LibKa0s.xml" went red (115 expected, 114 listed). Added after
   `WidgetsFramePick.lua`.
2. The Options degradation stub in `settings/OptionsSetup.lua` lacked the new `FadeRows` member; the parity case
   "the Options helpers stub carries the whole live surface" went red. Stubbed as `function() return {} end`.

## 3h, tags vendored and never recorded

None: v1.133.0 has its bundle.

## 3i, the icon declaration

Kept unchanged (fourteen names). The fade and the fold marker draw no catalog icon. The prune kept the declared
icons and removed the 362 `callout` sound files the copy brought back (no `LibKa0s sounds:` line).

## 3j, tests that assume the whole icon folder

`grep -rn "media/icons\|lib.ICONS\|\.ICONS)" tests --include='*.lua' | grep -v '/_kit/'` is empty. No blocker.

## Baseline gate before the copy

`luacheck .` 0 / 0 in 82 files; `lua tests/run.lua` 681 passed, 0 failed, 1 skipped.
