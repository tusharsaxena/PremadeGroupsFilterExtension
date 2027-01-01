# Premade Groups Filter Extension: debug coverage, fix list, 2026-12-30

Twelve rows, three of them blocking, and one for the library. All are for Retail, the only client. No earlier bundle exists.

**Already in the audit, not asked again.** PGE-57 of `docs/audits/2026-12-30/` lists the filter options changed on the panel
(F7), the level Smart picks (F4), a blocklist note, a refused block (F12) and the reason for a refused test mode (F16). F7 is a main
flow with no line, so releasing-§2.B18 counts PGE-57 as open, and blocking, until it is fixed or ruled out in
`docs/debug.md`. The audit's own grade for it is Low, not blocking.

## Blocks a release

| Row | Stable id | Flow | Where | Rule |
|---|---|---|---|---|
| DC-1 | `DEBUG:unsafe:modules/EnvInject.lua:RefreshPlayer` | F5, F10, F12, F14 | `modules/EnvInject.lua:52`, `modules/Apply.lua:34`, `:88`, `modules/Blocklist.lua:103`, `core/PGFE.lua:80` | debug-logging-§4 |
| DC-2 | `DEBUG:missing:modules/Panel.lua:UpdateVisibility` | F3 | `modules/Panel.lua:566`, `:632`, `:657`, `:668` | debug-logging-§8 |
| DC-3 | `DEBUG:missing:modules/Season.lua:GetDungeons` | F4 | `modules/Season.lua:36`, `:46`, `:52`, `modules/Panel.lua:692`, `:708` | debug-logging-§8 |

| Row | Before | After, with an example | Fires | Test |
|---|---|---|---|---|
| DC-1 | Five lines turn their values to text before the debug check, and one of them counts the whole blocklist | The values are passed as they are, since the console turns them to text itself and safely. The blocklist is counted only while logging is on. The lines do not change | as today | logging off: 100 spec events, an Apply, a refused Apply, a block and a profile switch build no text and count nothing; logging on, the same lines |
| DC-2 | `[Panel] hidden`, and nothing at all until the panel has been shown once | `[Panel] hidden: Premade Groups Filter's window is closed`, `hidden: another category`, `hidden: minimized`, also before the panel was built | on change | each reason played before and after the first show; 100 repeats write nothing more; logging off builds nothing |
| DC-3 | Nothing | `[Season] data requested`, `[Season] waiting for data`, `[Season] 8 dungeons, best timed 13 to 14` | the request once per send, the rest on change | the data late, then there, then empty at a new season; 100 updates write nothing more; a loading screen that sends again is one line |

- **DC-1.** The spec line is the one that costs: it runs on every spec event and stand-up. A person would not notice it. The rule
  has no smaller size.
- **DC-2.** The three checks are folded into one answer in `dialogShowsPanel`. The line can ask them again behind the debug check,
  so what the panel does is unchanged. The stand-down keeps its library line.
- **DC-3.** The panel asks for the data on every refresh, so "waiting" and "arrived" go through the console's change gate.

## Does not block

| Row | Stable id | Flow | Where | Rule |
|---|---|---|---|---|
| DC-4 | `DEBUG:missing:modules/Apply.lua:Run` | F5, F6 | `modules/Apply.lua:30`, `:88`, `:91`, `:115` | debug-logging-§8 |
| DC-5 | `DEBUG:noise:modules/Apply.lua:OnFiltersToggled` | F8, F16 | `modules/Apply.lua:126`, `modules/Panel.lua:543`, `:596` | debug-logging-§10 |
| DC-6 | `DEBUG:missing:settings/Schema.lua:New:regionColors` | F9, F16 | `settings/Schema.lua:95` | debug-logging-§10 |
| DC-7 | `DEBUG:missing:core/PGFBridge.lua:Refilter` | F12, F13 | `core/PGFBridge.lua:243`, `modules/Blocklist.lua:104`, `modules/EnvInject.lua:64` | debug-logging-§8 |
| DC-8 | `DEBUG:missing:modules/Presets.lua:PruneSelection` | F1 | `modules/Presets.lua:46`, `modules/EnvInject.lua:99` | debug-logging-§8 |
| DC-9 | `DEBUG:missing:core/SkinSetup.lua:MaybeShowSkinPicker` | F17 | `core/SkinSetup.lua:336`, `:376`, `:380`, `:410` | debug-logging-§8 |
| DC-10 | `DEBUG:missing:diagnostics:pgf` | F3, F4, F5, F11, F14, F16 | `modules/Diagnostics.lua:25`, `:85` | debug-logging-§14 |
| DC-11 | `DEBUG:missing:settings/Slash.lua:runTest` | F19, F20 | `settings/Slash.lua:189`, `:209`, `:244`, `:262`, `:282`, `modules/PanelRows.lua:306`, `:730` | debug-logging-§8 |
| DC-12 | `DEBUG:missing:modules/EnvInject.lua:Apply` | F13, F15 | `modules/EnvInject.lua:64`, `modules/RegionTags.lua:89`, `:97`, `modules/Blocklist.lua:223`, `:244` | debug-logging-§8 |

| Row | Before | After, with an example | Fires | Test |
|---|---|---|---|---|
| DC-4 | `[Apply] wrote 4 dungeon rows, 161 expr chars, range 14-14`, `[Apply] search`, `[Apply] ok: MSG_APPLIED`; and `refused: MSG_ALL_TIMED` with no level | One line: `[Apply] ok: 4 dungeon rows, range 14-14, filters: ( oce ) and ( learning ) and not pgfe_blocked, 161 expr chars, searched`; `[Apply] refused: MSG_ALL_TIMED (level 2)`; one line for Clear too | one per press | each end played, one line each with its values; the player's own filter text is never in it |
| DC-5 | `[Apply] filters toggled off` right after `[Set] filtersActive = false`, and `[Panel] test mode on` beside `[Set] state.testMode = true` | The `[Set]` line alone. A line stays only where it adds a reason: `[Apply] filters switch: nothing written, the Dungeons panel is not open`, `[Panel] test mode ended: combat started` | takes 5 of the 85 lines | one act, one line; both reasons are there |
| DC-6 | `[Set] regionColors.oce = table: 0x5e70d9b53a70`, and `[Set] state.testMode = true` when test mode was refused | `[Set] regionColors.oce = 1.00 0.00 0.00`, `[Set] state.testMode = true (refused, still false)` | the same lines as today | a color set by command and by picker; test mode refused in combat; logging off formats nothing |
| DC-7 | `[Blocklist] blocked Leader-Testrealm (1 listed)` whether or not the shown groups were filtered again, and nothing when a leader's name cannot be read | The same line with `; shown groups not filtered again: in combat` (or `: Premade Groups Filter's filter is missing`). `[Env] a leader's name could not be read: no region, never blocked` | per block; the second once per logging session | each reason played; 100 protected names write one line |
| DC-8 | Both lines are written while the addon loads, when logging is always off, so neither can ever appear | They wait and appear when logging is turned on: `[Preset] selection 'Keys' pruned: gone from the registry`, `[Env] env hook not installed: <reason>` | once per login that has one | logging off at login, then on: the line is there once |
| DC-9 | Nothing | `[Skin] picker held: in combat`, `[Skin] picker shown (first run)`, `[Skin] picker queued behind another addon's`, and the same for the notice | a few per session at most | each played |
| DC-10 | Test mode is not in the report, and nothing says what PGF's window is on or whether the filter is in it | `test mode=false`, and a new section, `pgf`: `window shown=true category=dungeons minimized=false; panel shown=true folded=false`, `our filter in PGF=yes, own dungeon picks kept=yes, last range 14-14`, `season: 586=14, 587=14, 250=14, ...`, `portal=US, spec=beastmastery_hunters, preset='Keys'` | in the report; about five lines more | the section running, stood down, with PGF absent and with no season data; nothing is written, asked for or refocused |
| DC-11 | Chat only, or nothing | `[Cmd] refused test: unknown word 'maybe'`, `[Cmd] refused block: no name`, `[Panel] key level '99' refused: 14 kept`, `[Panel] search box focus refused: <the client's words>` | per event | each played, one line each |
| DC-12 | These flows have no line, and `docs/debug.md` says so in passing, with no reason and no date | The flows below stand in `docs/debug.md` under `## Not traced on purpose`, with their reasons and the date | never | none; words only |

- **DC-4** quotes only the addon's own conditions, never the player's expression.
- **DC-10** needs its own quiet reads. Three functions that look right act: `Season.GetDungeons` asks the server,
  `Bridge.GetExpression` takes the focus from the box, and `Bridge.GetDungeonState` makes a missing table. debug-logging-§14 names test
  mode as part of the header.
- **DC-5, DC-6 and DC-11** touch the same places as PGE-57. Whichever is built second reads the first one's lines before adding any.

### Better left untraced (DC-12)

| Flow | Why |
|---|---|
| What each search result was given for the filter | It runs for every group on every search. The spec line, the block line and the report give all its inputs. PGF decides what is hidden. |
| The region tag drawn on a group or an applicant | It runs on every repaint. The report gives the switch, the hooks, PremadeRegions and, with DC-10, the portal. |
| The blocked line in a tooltip, and the right-click entry | Pointing at a group is not an event worth a line. A block or unblock has its line. |
| A confirmation the player declines | Nothing happened, and the accepted one has its line. |

## What the fixes would add

By count of the measured session: DC-4 takes 5 lines away and DC-5 takes 5. DC-2, DC-3, DC-9 and DC-11 add about 15.
The rest make lines longer. The steady state stays at 0.

## For LibKa0s

- **L-1** `DEBUG:unsafe:LibKa0s/Schema.lua:ResetCounted` (`libs/LibKa0s/Schema.lua:739`): a profile reset compares every
  setting with its default to count the rows for one log line, with logging off too. It runs once per reset. Low severity.
- Two more reach this addon and are already asked about by other addons' bundles of today:
  `DEBUG:unsafe:LibKa0s/DebugLogTiming.lua:OpenTimer` (BankLedger, AbsorbTracker) and
  `DEBUG:noise:LibKa0s/OptionsWidgets.lua:throttledCommit` (AbsorbTracker). Not asked again here.

## Side findings

None.
