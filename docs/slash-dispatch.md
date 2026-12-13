# Slash dispatch — Ka0s Premade Groups Filter Extension

`/pgfe` and `/premadegroupsfilterextension` are registered with AceConsole in `OnInitialize` and
route to `LibKa0s-Slash-1.0`'s dispatcher (`settings/Slash.lua`), which owns parsing, help rendering,
the `key = value` formatting and the disabled refusal. `NS.COMMANDS` is the addon's ordered table of
positional triples `{name, desc, fn}`, passed in.

| Verb | Does | Answers while disabled |
|---|---|---|
| *(bare)* | Opens the settings panel | yes |
| `help` | Prints the command list | yes |
| `config` | Opens the settings panel | yes |
| `skin` | Opens the skin picker a new profile shows, whatever `skin.pickerSeen` says (`NS.RunSkinVerb`, the library's `O.SkinVerb`, LibKa0s v1.82.0); in combat the library's gray line on every call | no |
| `test` | Toggles the test mode, `test on|off` sets it: `state.testMode` through the write seam, the row the Master controls box, the launcher's Test mode entry and the skin picker's preview write. The attached panel shows alone, centered on the screen with the current filters, while PGF's dialog does not show it; Apply and Clear are disabled then. Alone it carries the library's amber test strip under its title band (`TEST_STRIP`; its right-click entry `TEST_STRIP_END` ends the mode through the same row), and collapsed alone its title reads `PANEL_TITLE_TEST` (TS-1 of `docs/test-sim/2026-12-09/`). Prints `TEST_MODE_ON` / `TEST_MODE_OFF` after a change; a refused start prints why (`TEST_MODE_COMBAT`, `TEST_MODE_NO_DIALOG`) | no |
| `enable` / `disable` | Writes `enabled` through the write seam (the latch follows) | yes |
| `version` | Prints the version | yes |
| `list` / `get` / `set` / `reset` / `resetall` | The schema CLI | yes |
| `profile` | Lists profiles, or switches to one | yes (added to the live verbs) |
| `debug` | `debug` toggles the console window; `debug on|off` the logging flag; `debug diagnostics` the report | yes |
| `diagnostics` | Writes the diagnostics report to the console | yes |
| `apply` | `NS.Apply.Run{ search = true }`, then prints its message (a typed command is a hardware event, so it may search) | no |
| `clear` | `NS.Apply.Clear()`, then prints its message | no |
| `block` | `block Name-Realm [note]`: adds the leader to the account's blocklist (`NS.Blocklist.Block`, PGFE-3); the first word is the name, the rest of the line the note. Prints `MSG_BLOCKED`, `MSG_BLOCK_ALREADY` or `MSG_BLOCK_BAD_NAME`; with no name, one usage line | no |
| `unblock` | `unblock Name-Realm`: takes the leader off (`NS.Blocklist.Unblock`). Prints `MSG_UNBLOCKED`, `MSG_BLOCK_NOT_LISTED` or `MSG_BLOCK_BAD_NAME` | no |
| `blocklist` | A report (debug-logging-§15): every blocked leader with the date added and the note, through `NS.DebugLog:Report`, with one chat pointer line. An empty list is one chat line, `MSG_BLOCKLIST_EMPTY`, and writes no report | no |

`perf` is a reserved verb (slash-commands-§2) that this addon does not register: it holds the
performance-§12 no-combat-path exemption, so no perf harness is wired. `/pgfe perf` answers with the
library's unknown-command line and the index, the same enabled and disabled.

`skin`, `test`, `apply`, `clear`, `block`, `unblock` and `blocklist` are feature verbs, refused with the library's disabled line while the
addon is off. The line is chosen by the `disabled` hold (the descriptor's `isEnabled` reads
`NS.Lifecycle:IsHeld(NS.HOLD_DISABLED)`), never by the bare stood-down latch (slash-commands-§7, *Which
refusal, by hold*; PGE-12): under a `perf` hold alone each prints the collection's one line, `Not
available during a performance capture.`, through `settings/Slash.lua`'s `feature` wrapper, and under
both holds the disabled line wins. Production takes no perf hold (the performance-§12 exemption), so the
perf line is reached only by `tests/test_disabled.lua`'s step-7 cases. The apply and clear messages are
the `MSG_*` keys in `locales/enUS.lua`, printed by `NS.Apply.Report`.

With LibKa0s absent the host stub routes the verbs itself, the schema CLI names the missing library,
and `enable` / `disable` / `profile` / `skin` print the library-absent line without writing. The stub's dispatcher has no `isEnabled`, so under the `disabled` hold the
`feature` wrapper itself answers each feature verb with the disabled line and runs nothing (PGE-46).
