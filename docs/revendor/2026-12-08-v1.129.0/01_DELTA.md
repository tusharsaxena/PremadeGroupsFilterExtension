Delta: LibKa0s v1.124.1 -> v1.129.0

# 01 Delta: PremadeGroupsFilterExtension

Written 2026-12-08 by the M6 executor of the collection sweep (run
`Ka0sAddonsCommonTasks/docs/2026-12-08-COLLECTION_SWEEP/`, item `RV-PremadeGroupsFilterExtension`), before the
copy. Library tag v1.129.0 (`1e8cca11`, pushed), taken from `git -C ../LibKa0s archive v1.129.0 LibKa0s testkit
tools`, never from the working tree.

## Step 0, pre-flight

The newest single-tag bundle is `docs/revendor/2026-12-02-v1.124.1/`, line 1 `Delta: LibKa0s v1.124.0 -> v1.124.1`.
The provenance line at the parent of the commit that rolled it to v1.124.1 (`11b72f5`) names v1.124.0: **ok**, no
correction owed. Only this addon was checked; the other roster rows are their own executors'.

## 3a, claimed version (the base)

```
$ grep -n '[Bb]undles' CLAUDE.md
54:Bundles [LibKa0s](https://github.com/tusharsaxena/LibKa0s) v1.124.1 (MIT).
$ c=$(git log -1 --format=%H -- libs/LibKa0s tests/_kit)    # 11b72f5 (RV1241-PGFE)
$ git show "$c:CLAUDE.md" | grep -oE 'Bundles \[LibKa0s\]\([^)]*\) v[0-9.]+'
Bundles [LibKa0s](https://github.com/tusharsaxena/LibKa0s) v1.124.1
```

The two agree. Base **v1.124.1**. `git -C ../LibKa0s log --oneline v1.124.1..v1.129.0` lists 69 commits over five
tags (v1.125.0, v1.126.0, v1.127.0, v1.128.0, v1.129.0). `git -C ../LibKa0s diff --stat v1.124.1 v1.129.0 -- LibKa0s
testkit` reads 56 files changed, 3727 insertions(+), 610 deletions(-).

## 3b, actual version

The vendored minors are those of v1.124.1, file for file. `diff -rq` of `git archive v1.124.1 LibKa0s` against
`libs/LibKa0s` lists only `Only in <extract>/LibKa0s/media` lines (216: the undeclared icons and the sound pack the
prune removed), and of `testkit` against `tests/_kit` nothing. Claim and fact agree.

## 3c, per-file minor delta (`LibKa0s.xml` at v1.129.0, 113 `.lua` files; 107 at v1.124.1)

| File | Old | New |
|---|---|---|
| `Core.lua` | `LibKa0s-Core-1.0`, 20 | 21 |
| `CorePixel.lua` | `PIXEL_MINOR` 2 | 3 |
| `TooltipBlock.lua` | `LibKa0s-TooltipBlock-1.0`, 1 | 2 |
| `Lifecycle.lua` | `LibKa0s-Lifecycle-1.0`, 3 | 4 |
| `Bus.lua` | `LibKa0s-Bus-1.0`, 2 | 3 |
| `Schema.lua` | `LibKa0s-Schema-1.0`, 3 | 4 |
| `ForeverDB.lua` | `LibKa0s-ForeverDB-1.0`, 4 | 6 |
| `Recipes.lua` | new | `LibKa0s-Recipes-1.0`, 2 |
| `RecipesForever.lua` | new | `DATA_MINOR` 1 |
| `GatherNodes.lua` | new | `GATHER_MINOR` 1 |
| `Verdict.lua` | `LibKa0s-Verdict-1.0`, 3 | 4 |
| `VerdictSettings.lua` | `SETTINGS_MINOR` 2 | 3 |
| `Toast.lua` | `LibKa0s-Toast-1.0`, 4 | 5 |
| `Feed.lua` | `LibKa0s-Feed-1.0`, 4 | 5 |
| `FeedModel.lua` | `MODEL_MINOR` 6 | 8 |
| `FeedRow.lua` | `ROW_MINOR` 5 | 8 |
| `FeedRowFit.lua` | `FIT_MINOR` 2 | 3 |
| `FeedPreview.lua` | `PREVIEW_MINOR` 2 | 3 |
| `CalloutSettings.lua` | `SETTINGS_MINOR` 6 | 7 |
| `Charts.lua` | `LibKa0s-Charts-1.0`, 3 | 4 |
| `Skin.lua` | `LibKa0s-Skin-1.0`, 18 | 19 |
| `SkinAce.lua` | `ACE_MINOR` 9 | 10 |
| `Widgets.lua` | `LibKa0s-Widgets-1.0`, 31 | 32 |
| `WidgetsDragHandle.lua` | `DRAG_MINOR` 18 | 19 |
| `WidgetsCopyWindow.lua` | `COPY_MINOR` 7 | 8 |
| `WidgetsHeader.lua` | `HEADER_MINOR` 3 | 4 |
| `WidgetsDragPlace.lua` | `PLACE_MINOR` 2 | 3 |
| `Export.lua` | new | `LibKa0s-Export-1.0`, 1 |
| `ExportWindow.lua` | new | `WINDOW_MINOR` 1 |
| `DebugLog.lua` | `LibKa0s-DebugLog-1.0`, 23 | 24 |
| `DebugLogDiagnostics.lua` | `DIAG_MINOR` 15 | 17 |
| `DebugLogGates.lua` | `GATES_MINOR` 1 | 2 |
| `Slash.lua` | `LibKa0s-Slash-1.0`, 23 | 24 |
| `Launcher.lua` | `LibKa0s-Launcher-1.0`, 11 | 12 |
| `Options.lua` | `LibKa0s-Options-1.0`, 39 | 40 |
| `OptionsWidgets.lua` | `WIDGETS_MINOR` 46 | 47 |
| `OptionsAppearance.lua` | `APPEARANCE_MINOR` 7 | 8 |
| `OptionsSkinPickerQueue.lua` | `QUEUE_MINOR` 1 | 2 |
| `OptionsMedia.lua` | `MEDIA_MINOR` 4 | 5 |
| `OptionsIconChooser.lua` | `CHOOSER_MINOR` 1 | 2 |
| `IconBrowser.lua` | `BROWSER_MINOR` 3 | 4 |
| `IconBrowserLease.lua` | new | `LEASE_MINOR` 1 |
| `Perf.lua` | `LibKa0s-Perf-1.0`, 16 | 17 |
| `Sim.lua` | `LibKa0s-Sim-1.0`, 6 | 7 |
| `SimPanel.lua` | `SIM_PANEL_MINOR` 11 | 12 |
| `SimPanelRender.lua` | `RENDER_MINOR` 4 | 5 |

Every other file's constant is equal. Six files are new (`Recipes.lua`, `RecipesForever.lua`, `GatherNodes.lua`,
`Export.lua`, `ExportWindow.lua`, `IconBrowserLease.lua`); none is removed (`git diff --name-status v1.124.1 v1.129.0
-- LibKa0s` shows only `A` and `M`). No consumer file is ahead of the tag: no cross-major skew. The CHANGELOG blocks
v1.125.0 to v1.129.0 each state that no `NEEDS_*` floor rises.

## 3d, both diffs

Against the claimed tag v1.124.1: content clean, bytes clean, apart from the declared icon carve-out and the
undeclared sound pack. Nothing has forked. Against v1.129.0 the difference is the files above plus the eight kit files
(`README.md`, `flush_notes.lua` new, `framework.lua`, `mock_base.lua`, `mock_foreverdb.lua`, `mock_paint.lua`,
`mock_recipes.lua` new, `mock_record.lua`). Both checkouts are CRLF in the working tree (`tr -dc '\r' <
libs/LibKa0s/Core.lua | wc -c` and the same on the extract both read 999).

## 3e, consumption map

`grep -rnoE 'LibStub\("LibKa0s-[A-Za-z]+-1\.0", true\)' . --include='*.lua' --exclude-dir=libs --exclude-dir=tests`:
one lookup site each for Compat, Core, DebugLog, Env, Launcher, Lifecycle, Media, Options, Schema, Slash and Widgets,
two each for Skin and Tooltip. (The 2026-12-02 bundle's "Callout 3, Feed 5, Widgets 25" counted the library's own
internal lookups under `libs/`; it is history and stays as written.) Moved majors this addon consumes: Core, DebugLog,
Launcher, Lifecycle, Options, Schema, Skin, Slash and Widgets. Moved majors it does not consume: Bus, Verdict, Charts,
Toast, Feed, Callout, ForeverDB, TooltipBlock, IconBrowser, Perf, Sim; new and unconsumed: Recipes, Export.

## 3f, kit revision

`Kit.VERSION = 68` in `tests/_kit/framework.lua`, `72` in the extract. Both payloads are copied whole, so the pairing
rule (a consumer taking LibKa0s v1.9.0 or newer takes kit revision 11 or newer in the same commit) holds by
construction. Kit 69 to 72 add fixtures (`mock_foreverdb` rows, `mock_recipes`), `Kit.run{ afterSuite }`, a cheaper
`M.__fire`, the hook recorder (`M.__hooks`, `M.__fireHooks`) and `Kit.flushNotes`.

## 3g, contract delta

Read the CHANGELOG blocks v1.125.0 to v1.129.0 for the consumed majors:

- **Core 21, Lifecycle 4, Schema 4, Skin 19 / SkinAce 10, WidgetsDragHandle 19, WidgetsCopyWindow 8, DebugLog 24 /
  DebugLogDiagnostics 17, Slash 24, Launcher 12, Options 40** (LKA-7): each unread colon receiver is renamed `_`
  (`function lib.New(_, d)`). "No member, argument, return value, string or floor moves; each major's manifest differs
  from its previous one only in the minor" (CHANGELOG v1.129.0, *No top-level lint ignore (LKA-7)*). A host's colon
  call lands exactly as before.
- **CorePixel 3, Widgets 32** (ISS-LK132): `Core.PixelStop` and `Core.RefreshPixels` are new and opt-in; "With no stop
  anywhere the walk is byte-for-byte the old one". A candidate, mandated for this addon (Step 5).
- **OptionsWidgets 47** (ISS-LK127, ISS-LK133): `TextRow{gapBelow}`, `Section{gapAbove}`, function tooltips. All
  opt-in. The one stated host duty: "a host test hard-coding `type(row.tooltip) == "string"` must accept a function
  answering a string". `grep -rn 'type(.*tooltip' tests | grep -v _kit` finds only
  `tests/test_tooltips.lua:158`, which already looks for a function: not affected.
- **Core 21 / WidgetsDragHandle 19** (LKA-25): secret readers in `MakeResizable` and `dhNumber` take the fallback where
  they raised. No host change.
- **Slash 24** (LIB-ABT-6): descriptor `isPerfHeld`, a new instance member `Sl:PerfHeldLine()`. A by-name stub checked
  by `Kit.assertSurfaceParity` must add it or list it in `ignore`. This addon's library-absent dispatcher is checked in
  `tests/test_surface_parity.lua`; the gate after the copy is the proof (see 05_SUMMARY.md).
- **OptionsAppearance 8** puts one `ROW_VSPACER` after the Skin tab's skin note (8 px, owner-visible, library-drawn).
- Kit 71: the runner drops each case's body once run. `grep -rn '__tests' tests | grep -v _kit` finds nothing.

`grep -rn '__Attach[A-Za-z]*' . --include='*.lua' --exclude-dir=libs --exclude-dir=_kit` finds no host-supplied
seam. `grep -rn '__releaseChrome'` outside `libs/` and `_kit/` finds nothing.

### Blockers

Three new library members that this addon's library-absent stubs must mirror, because `Kit.assertSurfaceParity`
holds each stub to the live surface (the hand-off's "Stub warning"). Seen red on the first gate after the copy (624
passed, 3 failed), fixed in the re-vendor commit:

- `Sl:PerfHeldLine()` (Slash 24, CHANGELOG v1.129.0 *The perf-hold refusal*): `parity: the Slash stub carries the
  whole live surface`. The stub in `settings/Slash.lua` answers the same locale string.
- `O.SkinNoticeArm` (OptionsSkinPickerQueue 2, *The skin notice's combat retry, owned by the library*): `parity: the
  Options helpers stub carries the whole live surface`. The stub in `settings/OptionsSetup.lua` answers a handle whose
  `Ask` is `nil, "unavailable"`, arming nothing.
- `S.Escape(token, text)` (Skin 19, *A color token's inline escape*): `skin seam: the degraded facade answers every name
  the live facade carries`. The degraded facade in `core/SkinSetup.lua` writes the library's
  `|cffRRGGBB<text>|r` from the fallback tokens, `tostring(text)` for a token it does not carry.

## 3h, unrecorded vendored tags

The listing (horizon 2026-10-22, both payload paths plus the `CLAUDE.md` roll commits) prints nothing: every tag this
addon vendored has a bundle. No span bundle.

## 3i, the icon declaration

Kept unchanged, decided by the run (no adoption here draws a new catalog name): `LibKa0s icons: chevron-down,
chevron-up, clear, close, confirm, copy, eye, info, move, reset, settings, volume-high.` (`CLAUDE.md:55`, the next line
under the provenance line). No `LibKa0s sounds:` line, so the prune removes every sound pack (sounds are opt-in).
Hand lists have drifted before (KickCD `tests/test_mediasetup.lua:28`, WhatGroup `tests/test_mediasetup.lua:19`); the
owner's in-client smoke is the backstop.

## 3j, tests that assume the whole icon folder

`grep -rn "media/icons\|lib.ICONS\|\.ICONS)" tests --include='*.lua' | grep -v /_kit/` finds nothing.

## Hand-typed file list, exact pins and doc lines

- `tests/loader.lua` hand-types the library's load order and today matches the v1.124.1 XML line for line. It gains
  the six new files in the tag's XML order, in the re-vendor commit: `Recipes.lua`, `RecipesForever.lua`,
  `GatherNodes.lua` after `ForeverDB.lua`; `Export.lua`, `ExportWindow.lua` after `WidgetsDragPlace.lua`;
  `IconBrowserLease.lua` after `IconBrowser.lua`.
- No suite outside `_kit/` pins `MODULES`, `KIT_VERSION`, `Kit.VERSION` or a minor constant
  (`grep -rnE 'MODULES|KIT_VERSION|Kit\.VERSION|MINOR' tests --include='*.lua' | grep -v /_kit/` is empty), so nothing
  re-pins.
- Doc lines that state the bundled version as current, rolled to v1.129.0: `CLAUDE.md:54`, `docs/ARCHITECTURE.md:34`,
  `docs/module-map.md:4`. `docs/testing.md:39` names the kit revision and tag `test_toc_paths` arrived with (68,
  v1.124.0) and stays as history.
