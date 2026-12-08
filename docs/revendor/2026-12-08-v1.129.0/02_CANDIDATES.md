# 02 Candidates: PremadeGroupsFilterExtension, LibKa0s v1.124.1 -> v1.129.0

Sources: `git -C ../LibKa0s log --oneline v1.124.1..v1.129.0` (69 commits), the CHANGELOG blocks v1.125.0 to
v1.129.0 at the tag, and each block's *What a consumer owes* line. The 3g read found no contract blocker beyond the
three stub mirrors fixed in the re-vendor commit (`01_DELTA.md`, *Blockers*). The sweep's plan pre-decides two
adoptions (Ka0sAddonsCommonTasks `docs/2026-12-08-COLLECTION_SWEEP/01_SPEC.md` §6): `stopAt` for this addon, and
the #127 sites its `inputs/issue-LK-127.md` names.

## A. Delivered on the copy (no host change)

- LKA-7: every unread colon receiver in Core, Lifecycle, Schema, Skin/SkinAce, WidgetsDragHandle, WidgetsCopyWindow,
  DebugLog, Slash, Launcher, Options is `_`; no member, argument or string moved (CHANGELOG v1.129.0, *No top-level
  lint ignore*).
- LKA-25: `MakeResizable`'s and `dhNumber`'s size readers ask `issecretvalue` first (CHANGELOG v1.129.0, *Three more
  number readers*).
- OptionsAppearance minor 8: one `ROW_VSPACER` spacer after the Skin tab's skin note, above its radio group, 8 px,
  library-drawn and owner-visible (CHANGELOG v1.129.0, *A note's gap below it*).
- Kit 69 to 72: the cheaper `M.__fire`, `Kit.run{ afterSuite }`, `Kit.flushNotes` (used by the #127 adoption).

## B. Host change required (candidates)

| # | Surface | Evidence | Files here | Blast radius | Recommendation |
|---|---|---|---|---|---|
| B1 | `Core.PixelStop(root)`, `Core.RefreshPixels()` (CorePixel 3) | CHANGELOG v1.129.0 *The pixel watch stops where the host says*; LibKa0s `LibKa0s/CorePixel.lua` `lib.PixelStop` | `core/CoreSetup.lua`, `modules/Panel.lua` | Additive (a registration and a compare) | **Adopt** (mandated, ISS-LK132): today the flat dropdowns post-hook `SetScale` on PGF's dialog and PVEFrame |
| B2 | `O.TextRow(ctx, text, { gapBelow })`, `O.Section(ctx, label, { gapAbove })` (OptionsWidgets 47) | *A note's gap below it*; `inputs/issue-LK-127.md:178`, `:232` | `settings/Panel.lua` | Replaces two hand-set `ctx.lastGroup` lines and one `AddSpacer(scroll, 6)`; 6 -> 8 px visible | **Adopt** (mandated) for the Tier A site and the 6 and lastGroup; the two `12`s are the owner's |
| B3 | `O.SkinNoticeArm` (OptionsSkinPickerQueue 2) | *The skin notice's combat retry, owned by the library* | `core/SkinSetup.lua` | Replaces the PGE-30 edge with a timer | Decline: no `NOTICE_RETRY` left (`grep -rn NOTICE_RETRY --exclude-dir=libs --exclude-dir=tests .` is empty) |
| B4 | Slash `isPerfHeld`, `Sl:PerfHeldLine()` (Slash 24) | *The perf-hold refusal* | `settings/Slash.lua` | Equivalent refusal moved into the descriptor | Decline: retires nothing (the stub keeps the branch), no perf hold in production |
| B5 | Function tooltips (OptionsWidgets 47) | *Function tooltips* | `settings/Panel.lua` | Additive | Decline: every tooltip is a fixed string |
| B6 | `S.Escape(token, text)` (Skin 19) | *A color token's inline escape* | `core/SkinSetup.lua`, `modules/PanelRows.lua`, `modules/RegionTags.lua` | Replaces `NS.SkinEscape`, rewrites the readout builder | Decline: different shape (prefix composed across segments) |
| B7 | `Footer{ pixelStopAt }` (Widgets 32) | *The pixel watch stops where the host says* | none | n/a | Decline: no Footer; B1 covers the panel |
| B8 | `place.width` (WidgetsDragPlace 3) | *The width a placed handle takes* | none | n/a | Decline: no placed handle |
| B9 | DebugLog `unchangedSuffix` (DebugLogGates 2) | *The change gate counts what it held back* | `core/DebugLogSetup.lua` | Additive wording | Decline: no hand-counted suffix to retire |
| B10 | `btn:SetTint` (WidgetsHeader 4, v1.126.0) | CHANGELOG v1.126.0 *A header mark's rest tint* | `modules/Panel.lua` | Additive | Decline: no hand tint |
| B11 | Sim `panel.onShown` / `close = false` (Sim 7) | *The step window says when it is shown*; *A pinned step panel* | none | n/a | Decline: no sim |
| B12 | `O.CreateMediaPicker` (OptionsMedia 5) | *A public media picker* | none | n/a | Decline: no host picker |
| B13 | IconBrowser `fileIdOnly`, `onPickerOpen` (IconBrowser 4) | *The icon browser: a FileDataID-only request* | none | n/a | Decline: not consumed |
| B14 | Kit `M.__hooks` / `M.__fireHooks` (kit 72) | *Test kit: a cheaper M.__fire* | `tests/wow_mock.lua` | Test-only | Decline: the addon's own call-through `hooksecurefunc` replaces the recorder |

## C. Whole-module adoption

| # | Major | Recommendation |
|---|---|---|
| C1 | `LibKa0s-Export-1.0` (new, v1.129.0) | Decline: no table view to export |
| C2 | `LibKa0s-Recipes-1.0` (new, v1.127.0) | Decline: WoW Forever data; the addon is Retail-only |

The other unconsumed majors (Bus, Verdict, Charts, Toast, Feed, Callout, ForeverDB, TooltipBlock, Perf, Sim) moved
minors in this range without a new surface this addon has a use for; Perf is the recorded performance-§12
exemption (`docs/ARCHITECTURE.md`, Documented deviations).
