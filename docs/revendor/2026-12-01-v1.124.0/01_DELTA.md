Delta: LibKa0s v1.113.0 -> v1.124.0

# 01 Delta: PremadeGroupsFilterExtension

Written 2026-12-01 by RV124-PGFE (run `Ka0sAddonsCommonTasks/docs/2026-12-01-REVENDOR_LIBKA0S_V1_124/`),
before the copy. Library tag v1.124.0 (`d77d4858`), taken from `git -C ../LibKa0s archive v1.124.0
LibKa0s testkit tools`, never from the working tree.

## Step 0, pre-flight

The newest single-tag bundle is `docs/revendor/2026-11-20-v1.108.0/`, line 1 `Delta: LibKa0s v1.107.0 -> v1.108.0`.
The provenance line at the parent of the commit that rolled it to v1.108.0 (`ebeaa3e`) names v1.107.0: **ok**, no
correction owed.

## 3a, claimed version (the base)

```
$ grep -n '[Bb]undles' CLAUDE.md
52:Bundles [LibKa0s](https://github.com/tusharsaxena/LibKa0s) v1.113.0 (MIT).
$ c=$(git log -1 --format=%H -- libs/LibKa0s tests/_kit)    # eeabed9 (FB2-PGFE-02, the v1.113.0 re-cut)
$ git show "$c:CLAUDE.md" | grep -oE 'Bundles \[LibKa0s\]\([^)]*\) v[0-9.]+'
Bundles [LibKa0s](https://github.com/tusharsaxena/LibKa0s) v1.113.0
```

The two agree. Base **v1.113.0**. `git -C ../LibKa0s log --oneline v1.113.0..v1.124.0` lists 93 commits;
`git diff --stat v1.113.0 v1.124.0` reads 319 files changed, 477441 insertions(+), 657 deletions(-) (most of it
ForeverDB's seed data and the Verdict tables).

## 3b, actual version

The vendored payload against `git archive v1.113.0` (`diff -rq --strip-trailing-cr`) differs only by the icons the
declaration prunes and the `media/sounds/callout` packs (no `LibKa0s sounds:` line, which means none). The bytes are
v1.113.0's, so the line and the minors agree.

## 3c, per-file minor delta (files whose constant moved, `LibKa0s.xml` at v1.124.0, 107 `.lua` files)

| File | Old | New |
|---|---|---|
| CorePixel.lua | `local PIXEL_MINOR = 1` | `local PIXEL_MINOR = 2` |
| Tooltip.lua | `local MAJOR, MINOR = "LibKa0s-Tooltip-1.0", 1` | `local MAJOR, MINOR = "LibKa0s-Tooltip-1.0", 2` |
| TooltipBlock.lua | `(new)` | `local MAJOR, MINOR = "LibKa0s-TooltipBlock-1.0", 1` |
| ForeverDB.lua | `(new)` | `local MAJOR, MINOR = "LibKa0s-ForeverDB-1.0", 4` |
| Verdict.lua | `(new)` | `local MAJOR, MINOR = "LibKa0s-Verdict-1.0", 3` |
| VerdictConstants.lua | `(new)` | `local CONSTANTS_MINOR = 1` |
| VerdictClassData.lua | `(new)` | `local CLASSDATA_MINOR = 1` |
| VerdictTierTokens.lua | `(new)` | `local TIERTOKENS_MINOR = 1` |
| VerdictEvaluate.lua | `(new)` | `local EVALUATE_MINOR = 1` |
| VerdictReads.lua | `(new)` | `local READS_MINOR = 1` |
| VerdictCollect.lua | `(new)` | `local COLLECT_MINOR = 1` |
| VerdictFacts.lua | `(new)` | `local FACTS_MINOR = 1` |
| VerdictScore.lua | `(new)` | `local SCORE_MINOR = 1` |
| VerdictGear.lua | `(new)` | `local GEAR_MINOR = 2` |
| VerdictSettings.lua | `(new)` | `local SETTINGS_MINOR = 2` |
| Feed.lua | `(new)` | `local MAJOR, MINOR = "LibKa0s-Feed-1.0", 3` |
| FeedModel.lua | `(new)` | `local MODEL_MINOR = 5` |
| FeedRow.lua | `(new)` | `local ROW_MINOR = 4` |
| FeedRowFit.lua | `(new)` | `local FIT_MINOR = 1` |
| FeedInput.lua | `(new)` | `local INPUT_MINOR = 2` |
| FeedPreview.lua | `(new)` | `local PREVIEW_MINOR = 1` |
| Media.lua | `local MAJOR, MINOR = "LibKa0s-Media-1.0", 13` | `local MAJOR, MINOR = "LibKa0s-Media-1.0", 14` |
| Widgets.lua | `local MAJOR, MINOR = "LibKa0s-Widgets-1.0", 30` | `local MAJOR, MINOR = "LibKa0s-Widgets-1.0", 31` |
| WidgetsDragHandle.lua | `local DRAG_MINOR = 17` | `local DRAG_MINOR = 18` |
| WidgetsHeader.lua | `local HEADER_MINOR = 2` | `local HEADER_MINOR = 3` |
| WidgetsDragPlace.lua | `(new)` | `local PLACE_MINOR = 1` |
| DebugLogDiagnostics.lua | `local DIAG_MINOR = 11` | `local DIAG_MINOR = 15` |
| Options.lua | `local MAJOR, MINOR = "LibKa0s-Options-1.0", 38` | `local MAJOR, MINOR = "LibKa0s-Options-1.0", 39` |
| OptionsTabs.lua | `local TABS_MINOR = 17` | `local TABS_MINOR = 18` |
| OptionsSwitch.lua | `local SWITCH_MINOR = 1` | `local SWITCH_MINOR = 2` |
| OptionsIconChooser.lua | `(new)` | `local CHOOSER_MINOR = 1` |
| IconBrowser.lua | `local BROWSER_MINOR = 2` | `local BROWSER_MINOR = 3` |
| Sim.lua | `local MAJOR, MINOR = "LibKa0s-Sim-1.0", 5` | `local MAJOR, MINOR = "LibKa0s-Sim-1.0", 6` |

Every other file keeps its v1.113.0 minor. No file is behind: there is no cross-major skew. Twenty-one files are new
in the range (TooltipBlock, ForeverDB, the eleven Verdict files, the six Feed files, WidgetsDragPlace,
OptionsIconChooser). No `NEEDS_*` floor rises (library CHANGELOG v1.123.0, *Re-vendor notes (REL-01)*).

## 3d, both diffs (before the copy)

```
$ diff -rq --strip-trailing-cr <scratch>/v1.113.0/LibKa0s libs/LibKa0s   # only the undeclared icons and sounds/callout
$ diff -rq <scratch>/v1.113.0/testkit tests/_kit                           # empty
```

Content clean against the claimed tag, bytes clean. Nothing has forked. Against v1.124.0 the copy is the delta
above; the post-copy diffs are recorded in `05_SUMMARY.md`.

## 3e, consumption map

`grep -rnoE 'LibStub\("LibKa0s-[A-Za-z]+-1\.0", true\)' . --include='*.lua' | grep -v /libs/ | grep -v /tests/`:

| Major | Site |
|---|---|
| Compat | `core/Compat.lua` |
| Core | `core/CoreSetup.lua` |
| DebugLog | `core/DebugLogSetup.lua` |
| Env | `core/EnvSetup.lua` |
| Launcher | `core/LauncherSetup.lua` |
| Lifecycle | `core/LifecycleSetup.lua` |
| Media | `core/MediaSetup.lua` |
| Skin | `core/SkinSetup.lua`, `modules/Diagnostics.lua` |
| Widgets | `core/WidgetsSetup.lua` |
| Tooltip | `modules/Panel.lua` |
| Options | `settings/OptionsSetup.lua` |
| Schema | `settings/SchemaSetup.lua` |
| Slash | `settings/Slash.lua` |

Moved and consumed: Core (CorePixel 2), Tooltip 2, Media 14, Widgets 31 (DragHandle 18, Header 3, DragPlace 1),
DebugLog (Diagnostics 15), Options 39 (Tabs 18, Switch 2, IconChooser 1). New majors with no lookup here: ForeverDB,
Verdict, Feed, TooltipBlock (Retail-only addon, no gear, feed or foreign tooltip content). IconBrowser 3 and Sim 6
moved but the addon looks up neither.

## 3f, kit revision

```
$ grep -n 'Kit.VERSION' <scratch>/testkit/framework.lua tests/_kit/framework.lua
<scratch>/testkit/framework.lua:20:Kit.VERSION = 68
tests/_kit/framework.lua:20:Kit.VERSION = 60
```

Kit 60 to 68, copied in the same commit as the library (the pairing rule: both payloads move together, so
`tests/test_vendor_sync.lua` resolves one tag for both). New kit files: `mock_foreverdb.lua`, `toc_paths.lua`,
`test_toc_paths.lua`.

## 3g, contract delta

Read for the consumed majors that moved: Options (`version-38.5.46...1.1.1.4` to
`version-39.5.46.3.7.2.9.18.3.1.4.21.1.13.7.5.8.7.12.1.1.2.4.1`), Widgets (`version-30.4.7.17.3.8.8.7.2.2` to
`version-31.4.7.18.3.8.8.7.3.2.1`), Tooltip (`version-1` to `version-2`), Media (`13.1` to `14.1`), DebugLog
(`23.11.1.5` to `23.15.1.5`), Core (`20.1` to `20.2`). The library's REL-01 notes state that every change in the
range is additive. `grep -rn '__Attach[A-Za-z]*'` over the addon (libs and kit excluded) finds no host-supplied
member, so no moved call site can reach a host member. No contract change.

## Blockers (fixed in the re-vendor commit)

1. **`tests/loader.lua` LIBKA0S list.** It names the 86 files of v1.113.0's `LibKa0s.xml`; `tests/test_harness.lua:74`
   asserts it equals the XML, file for file. Regenerated from the v1.124.0 XML in its order (107 files).
2. **`tests/run.lua` kit suites.** Kit 68's inventory fails until `{ name = "test_toc_paths", dir = "tests/_kit/" }`
   is declared (gate rule toc-file-§5). Added beside the other kit suites, CRLF kept.
3. **`settings/OptionsSetup.lua` library-absent Helpers stub**, checked by `tests/test_surface_parity.lua`
   (the Options case). Options 39 attaches `IconChooser`, `IconChooserLease`, `IconChooserStandDown`,
   `IconChooserStandUp` and `IconChooserIsStoodDown` to every instance (`OptionsIconChooser.lua`). The stub gains
   hollow members: the chooser and the lease answer nil, the stand-down pair do nothing, `IsStoodDown` answers false.

No exact-minor pin in `tests/` (`grep -rn 'MINOR\|minor' tests --include='*.lua' | grep -v _kit` names none of the
moved files). Every TOC comment path resolves (checked by the new suite on the gate run).

## 3h, tags vendored and never recorded

The audit walk (horizon 2026-10-22, payload commits plus provenance rolls) lists vendored v1.75.0 ... v1.113.0;
against the bundles on disk the unrecorded ones are **v1.109.0, v1.112.0, v1.113.0**. One span bundle is written
beside this one: `docs/revendor/2026-12-01-v1.109.0-v1.113.0/`.

## 3i, the icon declaration

```
$ grep -n 'LibKa0s icons:' CLAUDE.md
53:LibKa0s icons: chevron-down, chevron-up, clear, close, confirm, copy, eye, info, move, reset, settings, volume-high.
```

Directly under the provenance line; kept as is (the run's plan pre-decides it: no new art in this item). All twelve
names exist at v1.124.0. No `LibKa0s sounds:` line, so no sound pack ships. The owner's in-client smoke is the
backstop for a name the host forgot: a pruned icon resolves to a path and draws blank, and hand lists have drifted
before (KickCD `tests/test_mediasetup.lua:28`, WhatGroup `tests/test_mediasetup.lua:19`).

## 3j, tests that assume the whole icon folder

`grep -rn "media/icons\|lib.ICONS\|\.ICONS)" tests --include='*.lua' | grep -v '/_kit/'`: no match. Nothing owed.

## Credits

Only Open Iconic names ship before and after; the README `## Credits` already credits Open Iconic alone. No edit.
