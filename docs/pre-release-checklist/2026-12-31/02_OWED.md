# PremadeGroupsFilterExtension: owed before the release, 2026-12-31

## The owner, in game

- **FADE-13** (B8), docs/smoke-tests.md:421, blank, new since 2.2.0-release: hover *Tool window scale* and check that it names the debug console, copy and skin picker windows, and only those. Write the result at :426.

The addon is Retail only, so no load check per client is owed (B7), and no capture is owed (B11).

## The owner, a decision

35 questions are open; 34 of them hold the verdict because they change files. Answers go in through `/dev-copilot:wow-pre-release`.

### Blocks the release (B18, and the battery B4 waits for them)

| Id | Question | Evidence | Recommendation |
|---|---|---|---|
| `DEBUG:unsafe:modules/EnvInject.lua:RefreshPlayer` | DC-1: should five log lines stop preparing their text while logging is off? | modules/EnvInject.lua:52 | Yes. A player would not notice the cost, but the release rule allows no exception for this kind. |
| `DEBUG:missing:modules/Panel.lua:UpdateVisibility` | DC-2: should the log say why the filter panel is hidden? | modules/Panel.lua:668 | Yes. The log cannot explain a panel that does not show today. |
| `DEBUG:missing:modules/Season.lua:GetDungeons` | DC-3: should the log follow the season's dungeon data? | modules/Season.lua:52 | Yes. Best levels that never loaded were a real bug (#6), and the log still could not show it. |

### Audit, all Low (B13, B18, W6)

| Id | Question | Evidence | Recommendation |
|---|---|---|---|
| `PGE-53` | Low, documentation-§5 MUST (plan step S1): should the live docs stop naming old LibKa0s versions, and should CLAUDE.md's re-vendor history become a short pointer? | docs/ARCHITECTURE.md:34 | Yes. Documents only, and it stops the same drift at the next re-vendor. |
| `PGE-54` | Low, documentation-§3 MUST (plan step S2): should the documentation map name docs/pre-release-checklist/ and drop docs/investigations/, which does not exist? | docs/ARCHITECTURE.md:370 | Yes. One sentence in one document. |
| `PGE-55` | Low, toc-file-§5 MUST (plan step S4): should the TOC mark settings\Blocklist.lua as load-bearing and correct the comment on core\Compat.lua? | PremadeGroupsFilterExtension.toc:137 | Yes. Comments only. |
| `PGE-56` | Low, library-stack-§8 MUST (plan step S6): should the filter panel's four dropdowns draw the Ka0s chevron-down arrow, or should Blizzard's arrow stay as a recorded deviation? | modules/PanelRows.lua:56 | Yes, use the library's arrow. The icon already ships with the addon. It changes how the panel looks, so it needs one new smoke check. |
| `PGE-57` | Low, debug-logging-§8 and §10 MUST (plan step S5): should filter option changes, blocklist note edits, refused blocks and refused test mode each write a debug line? | modules/Filters.lua:12 | Yes. A bug report's log would then show which filters the player changed. Any flow you want silent goes on a dated list in docs/debug.md instead. |
| `PGE-58` | Low, architecture-§5 MUST (plan step S3): should the docs name loading a preset as the second writer of the saved dungeon ticks? | docs/ARCHITECTURE.md:141 | Yes. Two sentences; the behavior is right as it is. |

### Docs and unused code (B13)

| Id | Question | Evidence | Recommendation |
|---|---|---|---|
| `DOCS:core/WidgetsSetup.lua:modules/Panel.lua` | Should the comment on the no-library dropdowns name the file that really builds them? | core/WidgetsSetup.lua:16 | Correct the comment. No code runs differently. |
| `DOCS:PremadeGroupsFilterExtension.toc:modules\Panel.lua calls NS.MakeDropdown` | Should the TOC comment on core\WidgetsSetup.lua name both files that use it? | PremadeGroupsFilterExtension.toc:53 | Correct the comment. No code runs differently. |
| `DOCS:settings/Schema.lua:EllesmereUI skin row` | Should the header of settings/Schema.lua list the settings rows that exist today? | settings/Schema.lua:8 | Correct the comment. No code runs differently. |
| `DOCS:settings/Panel.lua:four tabs` | Should the header of settings/Panel.lua name the Window tab and say five tabs? | settings/Panel.lua:6 | Correct the comment. No code runs differently. |
| `DOCS:core/SkinSetup.lua:ONE-SHOT PRIVATE FRAME` | Should the comment on the skin picker's wait for the end of combat describe how it works today? | core/SkinSetup.lua:239 | Correct the comment. No code runs differently. |
| `DEAD:modules/Blocklist.lua:Blocklist.Store` | Should the unused Blocklist.Store be removed? | modules/Blocklist.lua:33 | Remove it. Nothing calls it, and the function behind it stays. |
| `DEAD:modules/Blocklist.lua:Blocklist.ForgetEntries` | Should the unused Blocklist.ForgetEntries be removed? | modules/Blocklist.lua:98 | Remove it. Nothing calls it, and the function behind it stays. |
| `DEAD:modules/Presets.lua:Presets.PGF_PART_VERSION` | Should the unused Presets.PGF_PART_VERSION be removed? | modules/Presets.lua:76 | Remove it. Nothing calls it, and the function behind it stays. |
| `DEAD:core/SkinSetup.lua:NS.SkinPaintAce` | Should the unused NS.SkinPaintAce be removed? | core/SkinSetup.lua:580 | Remove it. Nothing calls it, and the Profiles page uses NS.SkinPaintAceTree. |

### README (B16)

| Id | Question | Evidence | Recommendation |
|---|---|---|---|
| `README:Tool window scale` | Should the README mention the Tool window scale setting, which it never names? | README.md:125 | Yes. It is new in this release, and the sub-section stays under its 300-word cap. |

### Settings

| Id | Question | Evidence | Recommendation |
|---|---|---|---|
| `SETTINGS:gap:docs/settings-panel.md:fixed-by-design` | Should the fifteen things that stay fixed be written down, each with its reason, in a Fixed by design table (D-1)? | docs/settings-panel.md:1 | Yes, all fifteen. Name any row you would rather have as a setting. |
| `SETTINGS:words:General/Master controls` | Should the addon's on/off switch on General > Master controls drop Ka0s from its label (D-2)? | settings/Panel.lua:56 | Yes. Wording only; several other Ka0s addons leave the brand out here. |
| `SETTINGS:words:General/Filters` | Should the filters switch be renamed to Enable the extension's filters, and its tooltip corrected (D-3)? | locales/enUS.lua:149 | Yes, both. If you prefer the old name, answer: tooltip only. The name is then recorded as a deviation. |
| `SETTINGS:words:General/Region tags` | Should the Show region tags in the Group Finder tooltip say its default (D-4)? | locales/enUS.lua:153 | Yes. Wording only. |
| `SETTINGS:words:Blocked Leaders/General` | Should two tooltips on the Blocked Leaders page be completed (D-5)? | locales/enUS.lua:100 | Yes. Wording only. |

### Debug output (W7)

| Id | Question | Evidence | Recommendation |
|---|---|---|---|
| `DEBUG:missing:modules/Apply.lua:Run` | DC-4: should one press of Apply write one line that says which filters were used? | modules/Apply.lua:88 | Yes. Fewer lines that say more. The player's own filter text is never logged. |
| `DEBUG:noise:modules/Apply.lua:OnFiltersToggled` | DC-5: should the filters switch and test mode stop being logged twice? | modules/Apply.lua:126 | Yes. It removes 5 of the 85 lines in the measured session and adds two missing reasons. |
| `DEBUG:missing:settings/Schema.lua:New:regionColors` | DC-6: should the [Set] line print colors, and stop claiming that a refused test mode is on? | settings/Schema.lua:95 | Yes. The second one misleads whoever reads the log. |
| `DEBUG:missing:core/PGFBridge.lua:Refilter` | DC-7: should the log say why a blocked leader's group can still be listed? | core/PGFBridge.lua:243 | Yes. |
| `DEBUG:missing:modules/Presets.lua:PruneSelection` | DC-8: should two lines that can never appear wait until logging is turned on? | modules/Presets.lua:46 | Yes. The addon already does this for its upgrade line. |
| `DEBUG:missing:core/SkinSetup.lua:MaybeShowSkinPicker` | DC-9: should the log say when the first-run skin picker waits, shows or queues? | core/SkinSetup.lua:376 | Yes. A few lines per session at most. |
| `DEBUG:missing:diagnostics:pgf` | DC-10: should /pgfe diagnostics show test mode and what Premade Groups Filter is doing? | modules/Diagnostics.lua:25 | Yes. It answers the first questions of most bug reports. |
| `DEBUG:missing:settings/Slash.lua:runTest` | DC-11: should refused commands and rejected typed values leave a line? | settings/Slash.lua:244 | Yes. One line per event. |
| `DEBUG:missing:modules/EnvInject.lua:Apply` | DC-12: may four flows stay out of the log on purpose, with their reasons written down? | modules/EnvInject.lua:64 | Yes, all four. They run per group or per repaint, and the other lines and the report cover them. |
| `DEBUG:unsafe:LibKa0s/Schema.lua:ResetCounted` | Report on LibKa0s that a profile reset counts the changed settings for one log line even while logging is off? | libs/LibKa0s/Schema.lua:739 | Yes, as a low-severity issue. A yes files a public issue on LibKa0s; nothing changes in this addon. |

### Test mode

| Id | Question | Evidence | Recommendation |
|---|---|---|---|
| `SIM:2026-12-14:TS-9` | Should /pgfe test gain four words that show rare panel states on demand: season data loading, dungeon names too long to fit, a region the addon does not support, and Premade Groups Filter changed in a way the addon cannot work with? | docs/test-sim/2026-12-30/03_FIX_LIST.md:33 | No. The states are brief or rare, and it goes against your earlier ruling that the test mode shows the panel as it is. A no ends this row, which has been carried since 2026-12-14. |

`DEBUG:unsafe:LibKa0s/Schema.lua:ResetCounted` changes nothing here and does not hold the release. PGE-57 is marked as not
blocking, but B18 counts it as open until it is built or ruled out in docs/debug.md.

### The version

- Confirm 2.3.0 (minor), or name another number. The battery and the record then have to name it.

### Warnings to read

- W1: 5 older smoke checks are still blank: PANEL-6 :108, APPLY-27 :577, APPLY-28 :592, APPLY-29 :604, APPLY-30 :611.
- W2: 3 open enhancements (#29, #2, #1), no medium or low bug.
- W3: the captures date from 2026-12-13 and the Window tab has a new row. `/dev-copilot:wow-screenshot-showcase` refreshes them.
- W6 and W7: the audit and debug questions above.

## A command

- `/dev-copilot:wow-pre-release` runs the rest once the questions are answered:
  - B18: `/dev-copilot:wow-debug-coverage fix` for DC-1, DC-2 and DC-3, and the other debug rows the owner accepts
  - B18, B13, W6: `/dev-copilot:wow-apply-fixes` for the accepted ids of PGE-53 to PGE-58, and for the accepted unused exports
  - B13: `/dev-copilot:sync-docs` for the accepted comment corrections
  - B16: `/dev-copilot:wow-readme apply` for README.md:125
  - B4, B15: `/dev-copilot:wow-automated-tests release=2.3.0 commit`, last, on the finished tree

## The bump

- B12: `/dev-copilot:bump-version 2.3.0`, once the record reads ready (`/dev-copilot:wow-release` runs it).

## After the bump is merged and pushed

- B14: `/dev-copilot:wow-update-curseforge-project apply`, then `/dev-copilot:wow-release-checklist after-bump`.
