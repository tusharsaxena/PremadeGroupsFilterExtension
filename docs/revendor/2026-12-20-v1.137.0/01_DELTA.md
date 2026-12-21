Delta: LibKa0s v1.135.0 -> v1.137.0

# 01 Delta: PremadeGroupsFilterExtension

Written 2026-12-20 on `feat/2026-12-19-perf-loads-windows` (item PL-RV-PremadeGroupsFilterExtension of
Ka0sAddonsCommonTasks `docs/2026-12-19-PERF_LOADS_WINDOWS/`, `M4_REVENDOR_STEP.md`), following
`/dev-copilot:wow-revendor-libka0s` (dev-copilot 2.31.2) non-interactively: the run's bundle decides adoption
(steps 2-3 of the run, `PL-R-PremadeGroupsFilterExtension`). Library tag v1.137.0 (commit `3a37d229`), a LOCAL tag
not yet pushed (`git -C ../LibKa0s ls-remote --tags origin v1.137.0` prints nothing). Taken from
`git -C ../LibKa0s archive v1.137.0 LibKa0s testkit tools | tar -x -C <scratch>/ext`, never from the working tree.
Not a refresh: the provenance tag (v1.135.0) differs from v1.137.0. v1.136.0 was never vendored by this addon and is
covered by the range.

## Step 0 and 3a, the base

`grep -n '[Bb]undles' CLAUDE.md` read `v1.135.0`, set by `R8B-RV1` (`550953d`), which is also the last payload commit
(`git log -1 --format=%H -- libs/LibKa0s tests/_kit`); its `CLAUDE.md` names v1.135.0. Base **v1.135.0**.
Step 0 for this addon: the newest single-tag bundle `2026-12-16-v1.135.0` states base v1.134.0, and the provenance
before `550953d` was v1.134.0 (`git show 550953d^:CLAUDE.md`): ok, no correction.

```
$ git -C ../LibKa0s log --oneline v1.135.0..v1.137.0
3a37d229 PL-LK-R2: v1.137.0's release record re-run (bundle 20261220-113806, ANALYSIS, RESULTS row and band dispositions, release-notes line)
3f158f6d PL-LK-R2: the independent review of the M2b round: three defects and three nits, test first
5b84770d PL-LK-REL2: v1.137.0's release record re-run (bundle 20261220-053750, ANALYSIS, RESULTS row and band dispositions, release-notes line)
49776973 PL-LK-REL2: v1.137.0 re-cut over the M2b library round
c27ae322 PL-LK-X13: what a refresh does to a page that is not on screen, confirmed and stated (Options 42, no code change)
a0815539 PL-LK-X9: a long debug-console report fills a step a frame, opt-in by stepReports (DebugLog 26, DebugLogDiagnostics 18)
74bb56d3 PL-LK-X8: the skin picker's first open: list rows on the list's first open, skin faces cached and warmed a step at a time (OptionsSkinPicker 15, OptionsSkinPickerQueue 4)
be9cdace PL-LK-X7: the font preload leaves the settings frame: stepped from a show, idle after login on opt-in (Stepper idle queue, OptionsScroll 14, OptionsMedia 6)
9d53424b PL-LK-X6: a virtual list, a fixed pool of rows sized to the viewport bound on scroll (WidgetsVirtualList 1)
b9677055 PL-LK-X5: the name searches order only the rows they answer, and typing on scans the last query's hits
80eceef2 PL-LK-X3: a skin change paints the frames shown now, a hidden one on its next OnShow (Skin 20, FeedPreview 4)
b7d29534 PL-LK-X1: kept tabs: a tab click keeps the body it leaves and re-shows it, values refreshed (OptionsTabbed 4, Options 42)
5a2838e3 PL-LK-X2: debounce the search box; the icon browser searches through it with a stepped text warm
3503778e PL-LK-R: v1.137.0's release record re-run (bundle 20261219-232740, ANALYSIS, RESULTS row and band dispositions, release-notes line)
e31e4032 PL-LK-R: questIndexFor under CCN 15 again (fileQuest files a table's ids), ForeverDB.lua at 1295 lines
02e1ea71 PL-LK-R: review fixes: Full never in the base's frame, the judge's scorer lifetime, no stepped build holds a step of its own (ForeverDBCreatures 2, key 8.2.1)
1e5d8d71 PL-LK-REL: v1.137.0's release record (bundle 20261219-222452, ANALYSIS, RESULTS row, release-notes lines)
f960fb64 PL-LK-REL: two functions over CCN 15 split before the release run (DebugLogDiagnostics foreverDB, kit Budget:check)
94b3156a PL-LK-REL: v1.137.0
c7548d44 PL-LK-KIT: frame-budget helpers for tests/perf.lua, the ForeverDB load gate, budget checks in the runner's record (kit 78)
536a609c PL-LK-152: the verdict judge keeps its scorer and your candidate per gear snapshot and config (VerdictGear 4, VerdictScore 3, LibKa0s#152)
c2b1327f PL-LK-150: the ForeverDB load scheduler (ForeverDBLoad 1, key 8.1.1): idle after login, once a session across hosts, with each load's ms and MB (LibKa0s#150)
4ead6cd0 PL-LK-149: the frame stepper (new major Stepper 1), the loading state (WidgetsLoading 1) and the open timer (DebugLogTiming 1, DebugLog 26) (LibKa0s#149)
ebb73e1d PL-LK-148: SearchBox clear mark, the box peeled to WidgetsSearchBox.lua (Widgets 34, WidgetsSearchBox 1)
dcdd76fc PL-LK-147: LibKa0s's own offline perf runner, the creature index builds over a large invented ForeverDB (LibKa0s#147)
314619c5 PL-LK-146: ForeverDB vendorInfo's limit from vlim, the purchase stack as stack (ForeverDB 8, kit 78)
d64e8efb Merge feat/2026-12-18-npc-search: ForeverDBCreatures + ItemVendors for Item Search NPC Search (v1.136.0)
92169fc9 NS-FIX-11: v1.136.0's release record re-run (bundle 20261219-101003, ANALYSIS, RESULTS row, release-notes lines)
b9ec5b07 NS-FIX-11: ForeverDB answers an item's vendors alone (ItemVendors, LibKa0s#151)
3fe65d11 NS-FIX-7: v1.136.0's release record re-run (bundle 20261219-005258, ANALYSIS, RESULTS row, release-notes lines)
b496e2ac NS-FIX-7: a Pawn score that never comes settles at once; the score retry is bounded per tick (VerdictScore 2, VerdictGear 3)
aa428560 NS-FIX-5: v1.136.0's release record re-run (bundle 20261218-232151, ANALYSIS, RESULTS row, release-notes lines)
0c238291 NS-FIX-5: ForeverDB answers a quest's source item (QuestsSourcingItem, qx position 18)
7f940a2a NS-FIX-2: v1.136.0's release record re-run (bundle 20261218-173016, ANALYSIS, RESULTS row, release-notes lines)
e8655982 NS-FIX-2: PrepareIndexesStep split under CCN 15; the item -> quests index takes a step of its own
f3b977a6 NS-FIX-2: the creature indexes build a few milliseconds a frame, and drops/skins pack one number per pair
0f8475b6 NS-REV: ForeverDB's vendx s is a purchase stack; the 7.1 field mapping says so
5784a3c9 NS-LK-REL: v1.136.0's release record (bundle 20261218-105958, ANALYSIS, RESULTS row, release-notes lines)
290b2484 NS-LK-REL: v1.136.0
30d203be NS-LK-01: the ForeverDB creature lookups (ForeverDBCreatures.lua 1, ForeverDB 7, kit 77)
47d45418 Merge feat/2026-12-16-owner-feedback-r8b: owner feedback round 8b
$ git -C ../LibKa0s diff --stat v1.135.0 v1.137.0 -- LibKa0s testkit | tail -1
 33 files changed, 5520 insertions(+), 417 deletions(-)
```

## 3b and 3c, per-file minors

3b: the vendored minors before the copy agreed with v1.135.0 (no line/bytes disagreement). 3c's loop over the tag's
`LibKa0s.xml`, rows that differ (empty old = new file in the range):

| File | Old | New |
|---|---|---|
| `Stepper.lua` | (new) | 1 |
| `ForeverDB.lua` | 6 | 8 |
| `ForeverDBCreatures.lua` | (new) | 2 |
| `ForeverDBLoad.lua` | (new) | 1 |
| `VerdictScore.lua` | 1 | 3 |
| `VerdictGear.lua` | 2 | 4 |
| `FeedPreview.lua` | 3 | 4 |
| `Skin.lua` | 19 | 20 |
| `Widgets.lua` | 33 | 34 |
| `WidgetsSearchBox.lua` | (new) | 1 |
| `WidgetsLoading.lua` | (new) | 1 |
| `WidgetsVirtualList.lua` | (new) | 1 |
| `DebugLog.lua` | 25 | 26 |
| `DebugLogDiagnostics.lua` | 17 | 18 |
| `DebugLogTiming.lua` | (new) | 1 |
| `Options.lua` | 41 | 42 |
| `OptionsTabbed.lua` | 3 | 4 |
| `OptionsScroll.lua` | 13 | 14 |
| `OptionsSkinPicker.lua` | 14 | 15 |
| `OptionsSkinPickerQueue.lua` | 3 | 4 |
| `OptionsMedia.lua` | 5 | 6 |
| `IconBrowserSources.lua` | 1 | 2 |
| `IconBrowser.lua` | 5 | 6 |

New major: `LibKa0s-Stepper-1.0` (`Stepper.lua`). No consumer file is behind on any minor after the copy (no
cross-major skew).

## 3d, diffs before the copy

`diff -rq --strip-trailing-cr` both payloads against the tag (icons excluded) listed only upstream changes and new
files, no `Only in libs/` or `Only in tests/_kit/` line, so no file was removed upstream:

```
Files <tag>/LibKa0s/DebugLog.lua and libs/LibKa0s/DebugLog.lua differ
Files <tag>/LibKa0s/DebugLogDiagnostics.lua and libs/LibKa0s/DebugLogDiagnostics.lua differ
Only in <tag>/LibKa0s: DebugLogTiming.lua
Files <tag>/LibKa0s/FeedPreview.lua and libs/LibKa0s/FeedPreview.lua differ
Files <tag>/LibKa0s/ForeverDB.lua and libs/LibKa0s/ForeverDB.lua differ
Only in <tag>/LibKa0s: ForeverDBCreatures.lua
Only in <tag>/LibKa0s: ForeverDBLoad.lua
Files <tag>/LibKa0s/IconBrowser.lua and libs/LibKa0s/IconBrowser.lua differ
Files <tag>/LibKa0s/IconBrowserSources.lua and libs/LibKa0s/IconBrowserSources.lua differ
Files <tag>/LibKa0s/LibKa0s.xml and libs/LibKa0s/LibKa0s.xml differ
Files <tag>/LibKa0s/Options.lua and libs/LibKa0s/Options.lua differ
Files <tag>/LibKa0s/OptionsMedia.lua and libs/LibKa0s/OptionsMedia.lua differ
Files <tag>/LibKa0s/OptionsScroll.lua and libs/LibKa0s/OptionsScroll.lua differ
Files <tag>/LibKa0s/OptionsSkinPicker.lua and libs/LibKa0s/OptionsSkinPicker.lua differ
Files <tag>/LibKa0s/OptionsSkinPickerQueue.lua and libs/LibKa0s/OptionsSkinPickerQueue.lua differ
Files <tag>/LibKa0s/OptionsTabbed.lua and libs/LibKa0s/OptionsTabbed.lua differ
Files <tag>/LibKa0s/Skin.lua and libs/LibKa0s/Skin.lua differ
Only in <tag>/LibKa0s: Stepper.lua
Files <tag>/LibKa0s/VerdictGear.lua and libs/LibKa0s/VerdictGear.lua differ
Files <tag>/LibKa0s/VerdictScore.lua and libs/LibKa0s/VerdictScore.lua differ
Files <tag>/LibKa0s/Widgets.lua and libs/LibKa0s/Widgets.lua differ
Only in <tag>/LibKa0s: WidgetsLoading.lua
Only in <tag>/LibKa0s: WidgetsSearchBox.lua
Only in <tag>/LibKa0s: WidgetsVirtualList.lua
Only in <tag>/LibKa0s/media/sounds: callout
Files <tag>/testkit/README.md and tests/_kit/README.md differ
Only in <tag>/testkit: foreverdb_loads.lua
Files <tag>/testkit/framework.lua and tests/_kit/framework.lua differ
Files <tag>/testkit/inventory.lua and tests/_kit/inventory.lua differ
Files <tag>/testkit/mock_foreverdb.lua and tests/_kit/mock_foreverdb.lua differ
Only in <tag>/testkit: perf_budget.lua
Files <tag>/testkit/run-automated-tests.sh and tests/_kit/run-automated-tests.sh differ
Files <tag>/testkit/skin_switch.lua and tests/_kit/skin_switch.lua differ
Only in <tag>/testkit: test_foreverdb_loads.lua
```

## 3e, consumption map

`grep -rnoE 'LibStub\("LibKa0s-[A-Za-z]+-1\.0", true\)' --include='*.lua'` outside `libs/` and `tests/`: Compat,
Core, DebugLog, Env, Launcher, Lifecycle, Media, Skin (`core/SkinSetup.lua`, `modules/Diagnostics.lua`), Widgets,
Tooltip (`modules/PanelRows.lua`), Options, Schema, Slash. Moved majors this addon looks up: DebugLog, Skin, Widgets,
Options. Not consumed: Stepper (new), ForeverDB, Verdict, IconBrowser, Feed (Retail-only addon, no ForeverDB reads).

## 3f, kit revision

`grep -n 'Kit.VERSION'`: 76 -> 78. Both payloads copied together (the pairing rule is met by construction). The kit
brings `perf_budget.lua`, `foreverdb_loads.lua` and the suite `test_foreverdb_loads.lua`.

## 3g, contract delta

Read from the tag's `CHANGELOG.md` v1.137.0 block (*What a consumer owes* per section) and the moved majors' API
documents.

- **`W.SearchBox` debounces `onChange` (WidgetsSearchBox 1)**: the addon builds no search box
  (`grep -rn 'SearchBox' --include='*.lua' --exclude-dir=libs --exclude-dir=_kit .` hits only a comment in
  `core/PGFBridge.lua` naming Blizzard's `LFGListFrame.SearchPanel.SearchBox`). Nothing owed.
- **`Skin:Repaint` paints only shown frames (Skin 20)**: the addon calls no `Repaint`/`PaintPending` and measures no
  hidden text in `OnLooksChanged`; whether a suite reads a hidden frame's paint after a switch is settled by the gate.
- **DebugLog 26: a console degradation stub gains `CancelReport`** (CHANGELOG v1.137.0, *A long report fills a step a
  frame*, "moved the DebugLog stub-parity case of ... PremadeGroupsFilterExtension"). The stub in
  `core/DebugLogSetup.lua` (library-absent branch) owes a `CancelReport` no-op answering 0.
- **Kit 78: `{ name = "test_foreverdb_loads", dir = "tests/_kit/" }` in `tests/run.lua`** (the suite inventory goes
  red without it).
- **Options 42 / OptionsTabbed 4 (`keep`, `ViewSwitch`, `ForgetTabs`)**: a degraded Options stub checked by
  `Kit.assertSurfaceParity` owes `ViewSwitch` and `ForgetTabs`; settled by the gate.
- **ForeverDB 8 `vendorInfo`**, **Verdict judge TTL**: not consumed.
- No `__Attach*` call outside `libs/` (`grep -rn '__Attach[A-Za-z]*' --include='*.lua' --exclude-dir=libs --exclude-dir=_kit .`),
  so no host-supplied member's call site can have moved.

### Blockers

Found before the copy: the `CancelReport` stub member and the `test_foreverdb_loads` inventory row (above). Found by
the gate after the copy (the 3g read did not catch them, so they are listed here and in `05_SUMMARY.md`):

1. `tests/loader.lua`'s explicit LibKa0s file list must match `LibKa0s.xml` in XML order (harness case, anti-pattern
   #48): seven new files added in place (`Stepper.lua`, `ForeverDBCreatures.lua`, `ForeverDBLoad.lua`,
   `WidgetsSearchBox.lua`, `WidgetsLoading.lua`, `WidgetsVirtualList.lua`, `DebugLogTiming.lua`).
2. The DebugLog degradation stub (`core/DebugLogSetup.lua`) owes DebugLogTiming's five members too: `OpenTimer`
   (a timer whose `Mark`/`Done` do nothing), `TimingNote`, `Timings` (empty list), `TimingSection`,
   `WatchLongFrames`, beside `CancelReport`.
3. The Options degradation stub (`settings/OptionsSetup.lua`) owes `ViewSwitch` (runs the switch) and `ForgetTabs`
   (no-op), OptionsTabbed 4.
4. `tests/test_disabled.lua` counted every live registration as the addon's: ForeverDBLoad 1 makes one library
   frame at file load that hears `PLAYER_ENTERING_WORLD` until it first fires, so "nothing registered" read
   `PLAYER_ENTERING_WORLD` and a fired PEW reached two handlers. The helpers now leave the library's own frames
   (`ForeverDB.__loadFrame`, `Stepper.__idleFrame`) out of `registered` and the new `fireOurs`, the same reasoning
   the suite already applied to OptionsCombat's frame. No addon code changed for it: the frame is the library's,
   present in game for every consumer.

## 3h, tags vendored and never recorded

None (the audit walk, provenance rolls included, lists nothing outside the recorded set).

## 3i, the icon declaration

Kept unchanged (fourteen names, `CLAUDE.md` line under the provenance line); the range draws no new library-drawn
icon this addon wires. No provenance split needed.

## 3j, tests assuming the whole icon folder

`grep -rn "media/icons\|lib.ICONS\|\.ICONS)" tests --include='*.lua' | grep -v '/_kit/'` hits only a prose waiver
comment (`tests/prose_waivers.lua:14`). Nothing to fix.
