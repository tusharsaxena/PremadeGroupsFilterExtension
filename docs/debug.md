# Debug — Ka0s Premade Groups Filter Extension

## The console

`LibKa0s-DebugLog-1.0` (`core/DebugLogSetup.lua`). `/pgfe debug` toggles the window;
`/pgfe debug on|off` toggles logging. The logging flag is session-only (`NS.State.debug`, off after
every `/reload`) and independent of the window, so a bug can be reproduced with the window closed.
Lines are written with `NS.Debug(tag, fmt, ...)`; the library writes its own `[Cmd]`, `[Cfg]`,
`[Launcher]` and `[Lifecycle]` lines. The skin, EllesmereUI's
included, is LibKa0s-Skin-1.0's and writes nothing here of its own; the addon writes only when its
first-run picker or the skin notice is held, shown or queued, and `/pgfe diagnostics`' `skin`
section reports the skin. The `[Init]` summary (name, version from `NS.Version()`, the TOC's
`## Version` first, schema, profile, enabled, PremadeRegions) lands when logging is turned on.

## Tag vocabulary

The addon's own feature lines, by tag. Each flow writes one line per outcome; a flow that writes
nothing on purpose is under [Not traced on purpose](#not-traced-on-purpose).

| Tag | Written by | Lines |
|---|---|---|
| `Apply` | `modules/Apply.lua` `Run`, `OnFiltersToggled` | One line per press. A refusal is `refused: MSG_X`, with the value it turned on where there is one: `(missing <seam>)`, `(level <n>)`, `(age <n>)`. A success is `ok: <n> dungeon rows, range <N-N>, filters: <this addon's own conditions>, <n> expr chars[, searched]`, or `ok: dungeon rows untouched, filters: ...` with key targeting off. The player's own expression text is never in a line. `filters switch: nothing written, the Dungeons panel is not open` when the switch moved with nothing to write to; the switch itself is the `[Set]` line |
| `Clear` | `modules/Apply.lua` `Clear` | `refused: MSG_X`; on success `ok: <n> expr chars, dungeon rows <restored\|untouched>` |
| `Panel` | `modules/Panel.lua` `UpdateVisibility`, `SetTestMode` | `shown` / `shown alone (test mode)` / `hidden: <why>`, where the reason is `Premade Groups Filter's window is closed`, `another category`, `minimized` or `the addon is off`; written before the panel was ever built too, and on a change only (`DebugChanged` key `panel.vis`); the stand-down re-arms the key, so the stand-up's `shown` is written; `test mode ended: combat started`; `test mode refused: stoodDown\|inCombat\|noDialog`; the mode going on or off is the `[Set]` line. From `modules/PanelRows.lua`: `key level\|max age '<typed>' refused: <n> kept` when a number box puts the stored value back, and `search box focus refused: <error>` when the client refuses the jump from the copy box |
| `Cmd` | `settings/Slash.lua`, beside the library's own `[Cmd]` lines | The refusals this addon decides: `refused test: unknown word '<word>'`, `refused block\|unblock: no name`, `refused reset: no setting path`, `refused blocklist: the list is empty`, `refused config: the settings panel is not available` |
| `Preset` | `modules/Presets.lua` | `saved '<name>' (pgf ok\|<MSG_PRESET_PGF_X>)`, `loaded '<name>' (pgf ok\|<MSG_PRESET_PGF_X>)`, `deleted '<name>'`, `delete '<name>': absent`, `save refused: badName`, `load '<name>' refused: missing`; `selection '<name>' pruned: gone from the registry`, found at login (`DebugAtEnable`: held until logging is turned on) |
| `Blocklist` | `modules/Blocklist.lua` | `blocked <Name-Realm> (<n> listed)`, `unblocked <Name-Realm> (<n> listed)` on every list change (PGFE-3), ending `; shown groups not filtered again: in combat` (or `: Premade Groups Filter's filter is missing`) when they were not; `add refused: badName`, `add '<Name-Realm>' refused: already`, `remove refused: badName`, `remove '<Name-Realm>' refused: notListed`; `note changed for <Name-Realm>`, never the note's text; `/pgfe blocklist`'s report lands under this tag too |
| `Env` | `modules/EnvInject.lua` `RefreshPlayer`, `Apply` | `spec=<keyword> classRole=<keyword>`, on a change only (`DebugChanged` key `env.spec`); `a leader's name could not be read: no region, never blocked`, once per logging session (`DebugOnce` key `env.leader`), when the client protects a name; `env hook not installed: <reason>`, found at load (`DebugAtEnable`: held until logging is turned on) |
| `Init` | `core/PGFE.lua` `OnEnable` | `PGF seams ok\|missing <seam>; PremadeRegions loaded\|absent; hooks env= dialog= searchRow= applicantRow=` (`DebugAtEnable`: held until logging is turned on), beside the library's session summary |
| `Migrate` | `core/Database.lua` `RunMigrations` | `v<from> -> v<to>`, only when the stored schema version moved (`DebugAtEnable`: held until logging is turned on) |
| `Profile` | `core/PGFE.lua` `OnProfileChanged` | `switched to '<name>'` |
| `Season` | `modules/Season.lua` `RequestOnce`, `GetDungeons` | `data requested` when the server is asked while the data is missing (a resend with the data there is routine and says nothing); `waiting for data`, then `<n> dungeons, best timed <lowest> to <highest>`, on a change only (`DebugChanged` key `season.data`) |
| `Skin` | `core/SkinSetup.lua` `MaybeShowSkinPicker`, `MaybeShowSkinNotice` | `picker held: in combat`, `picker shown (first run)`, `picker queued behind another addon's`; the same for the one-time notice (`notice held: in combat`, `notice shown`, `notice queued behind another addon's`) |
| `Set` | `modules/Filters.lua`, the functions that change a filter option | `filters.<key> = <value>`, on a change only, from the panel or from Smart moving the key level. `filters.regions` and `filters.playstyles` list the ticked keys, or `Any`; clearing Composition writes `filters.composition = Any`. A preset load writes its own `Preset` line instead |
| `Set` | the write seam (`settings/Schema.lua`, LibKa0s-Schema-1.0) | `<path> = <value>` for every setting. A color reads as its three channels (`regionColors.oce = 1.00 0.00 0.00`), and a refused test mode start reads `state.testMode = true (refused, still false)` |
| `Set` | `core/PGFE.lua` `OnProfileCopied` / `OnProfileReset`; `settings/Schema.lua` `Settings.ResetProfileCounted` | `copied profile '<src>' → '<dst>'`; `reset profile '<name>' to defaults (<n> rows)` (without the count when none was taken); `reset profile '<name>' to defaults (stopped by an error)` |

## Not traced on purpose

Ruled by the owner on 2026-12-31 (DC-12 of `docs/debug-coverage/2026-12-30/`).

| Flow | Why it writes no line | Ruled |
|---|---|---|
| What each search result is given for the filter (`modules/EnvInject.lua` `Apply`) | It runs for every group on every search. The spec line, the block line and the report give all its inputs, and Premade Groups Filter decides what is hidden. The one exception is a leader name the client protects, said once per logging session | 2026-12-31 |
| The region tag drawn on a group or an applicant (`modules/RegionTags.lua`) | It runs on every repaint. The report gives the switch, the hooks, PremadeRegions and the portal | 2026-12-31 |
| The *Blocked by PGFE* line in a tooltip, and the right-click entry (`modules/Blocklist.lua`) | Pointing at a group is not an event worth a line. A block or unblock has its line | 2026-12-31 |
| A confirmation the player declines | Nothing happened, and the accepted one has its line | 2026-12-31 |

## The diagnostics report (debug-logging-§14)

Two forms and no third: `/pgfe diagnostics` and `/pgfe debug diagnostics` (also the console's orange
**Diagnostics** link). Both run while the addon is disabled. A run **turns debug logging on for the
session** when it is off (the library does it; the descriptor does not opt out), **appends** after
whatever the console already holds and never clears, and is capped by the library.

The library writes the markers (`Ka0s Premade Groups Filter Extension`), the identity header's
library half and a `pcall` per section. The addon's sections (`modules/Diagnostics.lua`):

| Section | Reports |
|---|---|
| `identity` | Stored and code schema version, profile, `enabled`, stood down, whether the test mode is on, the latch's holds |
| `settings` | Every schema row that differs from its default (`enabled` always) |
| `filters` | The character's filter options: the scalars as one sorted `key=value` list, then each set (`regions`, `playstyles`) as its sorted keys, an empty set reading `Any` |
| `dependencies` | The installed version of PGF (`none` when it cannot be read); whether PGF's namespace, dialog and dungeon panel exist; the PGF seams `Bridge.Check` reads (`ok`, and the first one `missing`); which hooks went in (`env`, `dialog`, `searchRow`, `applicantRow`); the blocklist line (`entries`, `hide`, and whether its `menu` and `tooltip` hooks went in); whether PremadeRegions is loaded, and its version (`none` when it is not installed) |
| `pgf` | What PGF's window is on (`shown`, `category`: `dungeons`, another category's id or `none`, `minimized`), whether the panel shows and is folded; whether our filter is in PGF (`unknown` with no dungeon state to read), whether the player's own dungeon picks are kept, the last range; the season's dungeons with their best timed level (`<cmID>=<level>`, or `no data`); the portal, the two spec keywords and the chosen preset. Quiet reads: it asks the server for nothing, takes no focus from PGF's box and makes no state table |
| `skin` | The skin applied (`source:skin`) and stored, the key the library draws the owner by (`drawsKey`: `eui`, `ka0s` or the skin's own), whether a reload is pending (`pendingReload`), and EllesmereUI as LibKa0s's provider sees it: its four conditions (`eui`, `master`, `own`, `facade`), `ok`, `painted` and the reason it was refused |
| `registration` | The feature events this build declares (`feature events (declared)`, printed even while stood down), whether they are registered right now (`registered=false` while stood down), and any the client rejected |
| `launcher` | Whether the launcher is registered and the minimap button shown |
| `timing` | Each timed open and transition this session (LibKa0s DebugLogTiming 1, `D.TimingSection`): `<label>: <n>x, first, last and largest ms`, or `no timed opens this session` (PL-R-PremadeGroupsFilterExtension, 2026-12-20) |

## Timing lines (performance-§13)

Since 2026-12-20 (PL-R-PremadeGroupsFilterExtension, MEASURE) every open and transition of this
addon's own surfaces is timed through `NS.DebugLog:OpenTimer(label, kind)`. With logging on, each
writes one `[TIMING]` line, `<label>[ (first)]: <ms> ms heap <+MB> MB`, saying `(over the <N> ms
budget)` when it is: the open budget is 50 ms, a transition's 16 ms. The counts are kept with
logging off too, and the diagnostics' `timing` section lists them.

| Label | Kind | What it brackets |
|---|---|---|
| `panel open` | open | The filter panel's first open: `Panel.Create` (the build) and the first `Refresh` |
| `panel show` | transition | A later show of the panel from hidden (the dialog's hook, `PLAYER_ENTERING_WORLD`, the stand-up) |
| `panel fold` | transition | The collapse toggle (the chevron or the header strip) |
| `panel test mode` | transition | `/pgfe test` and the other test-mode switches, the build included when it is the first |
| `blocklist page` | open, then transition | Each show of the Blocked Leaders settings page |
| `blocklist redraw` | transition | The page's redraw after an add or remove while it is on screen |

The long-frame watch (`D:WatchLongFrames(true)`) adds a `long frame: <ms> ms (last work: <label>,
...)` line for any frame over 100 ms while logging is on. It is let go of at the stand-down and
taken back at the stand-up, so a disabled addon runs nothing per frame.

A report longer than 100 lines (`/pgfe blocklist` past 99 leaders) fills the console a step at a
time (`stepReports = true`, DebugLog minor 26): its header lands in the verb's frame, the pointer line
says how many lines are still to come, and the stand-down cancels a fill under way with one
`<n> report line(s) not written: stopped` line. Since LibKa0s v1.138.0 (DebugLogDiagnostics 19,
LibKa0s#154) `/pgfe diagnostics` goes through the same fill: a run made while a report still fills
queues behind it, never interleaves with it, and its chat line reads *Diagnostic report: N lines
written to the debug console, M to come.* (the console's `DIAG_QUEUED`) until it lands.

What it does not do: it reads state only. It takes no hold, registers no event, starts no timer,
writes no SavedVariable and calls no PGF function.
