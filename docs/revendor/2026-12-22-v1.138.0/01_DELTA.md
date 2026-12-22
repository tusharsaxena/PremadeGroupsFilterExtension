Delta: LibKa0s v1.137.0 -> v1.138.0

# 01 Delta: PremadeGroupsFilterExtension

Written 2026-12-22 on `feat/2026-12-21-is-redesign-lk140` (item IR-RV-PremadeGroupsFilterExtension of
Ka0sAddonsCommonTasks `docs/2026-12-21-IS_REDESIGN_LK140/`, M3), following `/dev-copilot:wow-revendor-libka0s`
non-interactively: the run's bundle decides adoption (`IR-R-PremadeGroupsFilterExtension`). Library tag v1.138.0
(commit `7ad5fbc1`), a LOCAL tag not yet pushed (`git -C ../LibKa0s ls-remote --tags origin v1.138.0` prints
nothing). Taken from `git -C ../LibKa0s archive v1.138.0 LibKa0s testkit tools | tar -x -C <scratch>/ext`, never
from the working tree. Not a refresh: the provenance tag (v1.137.0) differs from v1.138.0.

The installed skill predates the Forever opt-in (LibKa0s#153, kit revision 80, dev-copilot 2.32.0), so the run's
item text applied it by hand: the line `LibKa0s forever: no.` sits directly under the `LibKa0s icons:` line (this
addon has no `LibKa0s sounds:` line), and the tag's own `tools/prune-icons.lua` removed `LibKa0sForever.xml` and
the six files it lists. The TOC never listed `libs\LibKa0s\LibKa0sForever.xml`.

## Step 0 and 3a, the base

`grep -n '[Bb]undles' CLAUDE.md` read `v1.137.0`, set by `PL-RV-PremadeGroupsFilterExtension` (`e99a900`), which is
also the last payload commit (`git log -1 --format=%H -- libs/LibKa0s tests/_kit`); its `CLAUDE.md` names v1.137.0.
Base **v1.137.0**. The payload before the copy matched the v1.137.0 tag (`diff -rq --strip-trailing-cr` against
`git archive v1.137.0`, icons and sounds aside: no difference). Step 0 for this addon: the newest single-tag bundle
`2026-12-20-v1.137.0` states base v1.135.0, and the provenance before `e99a900` was v1.135.0
(`git show e99a900^:CLAUDE.md`): ok, no correction.

```
$ git -C ../LibKa0s log --oneline v1.137.0..v1.138.0
7ad5fbc1 IR-LK-REL: v1.138.0's release record (bundle 20261222-041223, ANALYSIS, RESULTS row and band re-read, release-notes lines)
8cde6a0b IR-LK-REL: tools/prune-icons.lua's planForever measured again (one-line loop header)
c2b600e7 IR-LK-REL: five functions over CCN 15 split before the release run (OptionsTabbed step, ExportWindow Start, VirtualBand, SkinPaintTitle lay, kit tocForeverProblems)
8c72fdfb IR-LK-REL: v1.138.0
4d48dc74 IR-LK-REV: review fixes (12 confirmed of 12)
234d37eb IR-LK-162: a virtual band over the host's own scroll frame (LibKa0s#162, WidgetsVirtualBand 1)
88764d48 IR-LK-161: a pooled reorder list and IsDragging() on both reorder lists (LibKa0s#161, WidgetsReorder 8, WidgetsReorderPool 1)
adc8c6c3 IR-LK-160: kept tab bodies survive every view switch, and a first visit draws above the fold (LibKa0s#160, Options 43, OptionsFlow 5, OptionsTabbed 5, OptionsScroll 15, OptionsNav 8)
a0ccf1ad IR-LK-159: the stepped export job and the Preparing button (LibKa0s#159, Export 2, ExportWindow 3)
e8ba9e4c IR-LK-158: the Recipes index build is stepped, IndexReady and StartIndexing (LibKa0s#158, Recipes 3, RecipesForever 2)
5bfff7ee IR-LK-157: ItemSources builds only the asked kinds, and ItemSourceCounts (LibKa0s#157, ForeverDB 10)
3adde9c6 IR-LK-156: the item-name index is stepped, and IndexReady (LibKa0s#156, ForeverDBCreatures 3)
085a96cc IR-LK-155: WithdrawLoad(host) and FullStatus "failed" (LibKa0s#155, ForeverDB 9, ForeverDBLoad 2)
608c4f75 IR-LK-154: RunDiagnostics fills a step a frame on a stepReports console (LibKa0s#154, DebugLog 27, DebugLogDiagnostics 19, kit 81)
59c069d5 IR-LK-153: LibKa0sForever.xml, the `LibKa0s forever:` declaration and its prune (LibKa0s#153, owner R13, kit 80)
a29204ae IR-LK-141: who shows a waypoint, the shared TomTom adapter, Resolve, row, chat line and migration (LibKa0s#141, owner R14)
875d3a09 IR-LK-142: several rules per tooltip, the line-role table and the heading band (LibKa0s#142, owner R16)
6ecdc7b9 IR-LK-143: S.Font takes a role; the fold's mode word wears the title's (LibKa0s#143 item 2)
4ec42472 IR-LK-143: mask textures in the kit's paint recorder (LibKa0s#143 item 3, kit 79)
a1cc8a6c IR-LK-140: bound the header title against the far-side controls (LibKa0s#140, owner R15)
6aa840ec IR-LK-ICON: the icon crop at 0.08 through one Core API (owner R10, R11)
c0824ae7 Merge branch 'feat/2026-12-19-perf-loads-windows': perf, loads and windows (LibKa0s v1.137.0)
$ git -C ../LibKa0s diff --stat v1.137.0 v1.138.0 -- LibKa0s testkit | tail -1
 42 files changed, 4992 insertions(+), 1255 deletions(-)
```

## 3b and 3c, per-file minors

3b: the vendored minors before the copy agreed with v1.137.0 (no line/bytes disagreement). 3c's loop over the tag's
`LibKa0s.xml` and `LibKa0sForever.xml`, rows that differ (empty old = new file in the range):

| File | Old | New |
|---|---|---|
| `CoreIcon.lua` | (new) | 1 |
| `TooltipBlock.lua` | 3 | 4 |
| `TooltipBlockRoles.lua` | (new) | 1 |
| `FeedModel.lua` | 8 | 9 |
| `FeedRow.lua` | 8 | 9 |
| `WaypointArrowProvider.lua` | (new) | 1 |
| `SkinPaintExtras.lua` | 19 | 20 |
| `SkinPaintTitle.lua` | (new) | 1 |
| `SkinPaintControls.lua` | 21 | 22 |
| `SkinEUI.lua` | 5 | 6 |
| `Widgets.lua` | 34 | 35 |
| `WidgetsReorder.lua` | 7 | 8 |
| `WidgetsAutocomplete.lua` | 8 | 9 |
| `WidgetsHeader.lua` | 7 | 8 |
| `WidgetsReorderPool.lua` | (new) | 1 |
| `WidgetsVirtualBand.lua` | (new) | 1 |
| `Export.lua` | 1 | 2 |
| `ExportWindow.lua` | 2 | 3 |
| `DebugLog.lua` | 26 | 27 |
| `DebugLogDiagnostics.lua` | 18 | 19 |
| `Options.lua` | 42 | 43 |
| `OptionsFlow.lua` | 4 | 5 |
| `OptionsIdSuggest.lua` | 2 | 3 |
| `OptionsIdList.lua` | 9 | 10 |
| `OptionsTabbed.lua` | 4 | 5 |
| `OptionsScroll.lua` | 14 | 15 |
| `OptionsNav.lua` | 7 | 8 |
| `OptionsIconChooser.lua` | 2 | 3 |
| `IconBrowserWindow.lua` | 3 | 4 |
| `ForeverDB.lua` | 8 | 10 (pruned: forever no) |
| `ForeverDBCreatures.lua` | 2 | 3 (pruned) |
| `ForeverDBLoad.lua` | 1 | 2 (pruned) |
| `Recipes.lua` | 2 | 3 (pruned) |
| `RecipesForever.lua` | 1 | 2 (pruned) |

No new major. No consumer file is behind on any minor after the copy (no cross-major skew).

## 3d, diffs

Before the copy, `diff -rq --strip-trailing-cr` both payloads against the tag (icons and sounds excluded) listed only
upstream changes and the new files (`CoreIcon.lua`, `TooltipBlockRoles.lua`, `WaypointArrowProvider.lua`,
`SkinPaintTitle.lua`, `WidgetsReorderPool.lua`, `WidgetsVirtualBand.lua`, `LibKa0sForever.xml`); no `Only in libs/`
or `Only in tests/_kit/` line, so no file was removed upstream. Kit files changed: `README.md`, `framework.lua`,
`loader.lua`, `mock_paint.lua`, `test_diagnostics_contract.lua`, `vendor_sync.lua`.

After the copy and before the prune: content clean and bytes clean, both payloads, both directions.

## 3e, consumption map

`grep -rnoE 'LibStub\("LibKa0s-[A-Za-z]+-1\.0", true\)' --include='*.lua'` outside `libs/` and `tests/`: Compat,
Core, DebugLog, Env, Launcher, Lifecycle, Media, Skin (`core/SkinSetup.lua`, `modules/Diagnostics.lua`), Widgets
(`core/WidgetsSetup.lua`, `settings/Blocklist.lua`), Tooltip (`modules/PanelRows.lua`), Options, Schema, Slash.
Moved majors this addon looks up: Core (CoreIcon), Skin, Widgets, DebugLog, Options. Not consumed: TooltipBlock,
Feed, WaypointArrow, Export, IconBrowser, ForeverDB, Recipes.

## 3f, kit revision

`grep -n 'Kit.VERSION'`: 78 -> 81. Both payloads copied together (the pairing rule is met by construction).

## 3g, contract delta

Read from the tag's `CHANGELOG.md` v1.138.0 block (*What a consumer owes* per section).

- **Forever opt-in (#153, kit 80):** `LibKa0s forever: no.` and the prune; the hand-typed `tests/loader.lua` drops
  the six Forever files.
- **Harness by name:** `tests/loader.lua` adds `CoreIcon.lua`, `TooltipBlockRoles.lua`, `WaypointArrowProvider.lua`,
  `SkinPaintTitle.lua`, `WidgetsReorderPool.lua`, `WidgetsVirtualBand.lua` in XML order.
- **Options 43 / OptionsTabbed 5:** an Options stub answering `Kit.assertSurfaceParity` adds `KeepProbe`.
- **Core stub, TooltipBlock stub, Export stub, ForeverDB stub:** the addon's Core stub passed parity unchanged
  (no failure); it builds no TooltipBlock, Export or ForeverDB stub.
- **Minor and `KIT_VERSION` pins, 0.07 crops, `64:64:5:59:5:59`:** `grep -rn "KIT_VERSION\|MODULES\|0\.07\|5:59" tests
  --include='*.lua' | grep -v _kit` finds none.
- No `__Attach*` call outside `libs/` (`grep -rn '__Attach[A-Za-z]*' --include='*.lua' --exclude-dir=libs
  --exclude-dir=_kit .`), so no host-supplied member's call site can have moved.

### Blockers (fixed in the re-vendor commit)

1. `tests/loader.lua`: the explicit LibKa0s list regenerated from the tag's `LibKa0s.xml` in order (six added, six
   Forever files dropped).
2. `settings/OptionsSetup.lua`: the library-absent stub gains `KeepProbe` (a no-op); the parity suite was red
   without it.
3. `tests/perf.lua`: three byte ceilings over after the copy (`tabFilters` 90131/89400, `tabWindow` 99018/95300,
   `blocklistFirstOpen` 146146/145200), no widget, call or frame more. Re-measured over eight runs (the same figure
   each run) and raised by 2%, rounded up, with the reason beside them: OptionsTabbed 5 and Options 43 keep keys
   and probes on each kept body and draw a first visit above the fold.
4. `tests/test_disabled.lua`: comment only (the ForeverDB lookup now answers nil in this addon).

## 3h, tags vendored and never recorded

None (the audit walk, provenance rolls included, lists nothing outside the recorded set).

## 3i, the icon declaration

Kept unchanged (fourteen names, `CLAUDE.md` line under the provenance line); the range draws no new library-drawn
icon this addon wires. No provenance split needed. New line under it: `LibKa0s forever: no.`

## 3j, tests assuming the whole icon folder

`grep -rn "media/icons\|lib.ICONS\|\.ICONS)" tests --include='*.lua' | grep -v '/_kit/'` hits only a prose waiver
comment (`tests/prose_waivers.lua:14`). Nothing to fix.
