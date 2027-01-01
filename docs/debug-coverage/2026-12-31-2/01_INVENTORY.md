# Premade Groups Filter Extension: debug coverage, inventory, 2026-12-31, second check

- **Standard:** v2.154.0
- **Evaluated:** fc6b77aab400452a78f368f817964ee71b17c6d7
- **Clients:** Retail only (`standards/ADDONS.md`). Nothing here is for WoW Forever.
- **LibKa0s:** v1.152.0, vendored
- **The standard's text** was read from the sibling checkout, clean and at the head of `master`. Its `debug-logging` section has
  not changed since the last check.
- **Why again:** the one row of `docs/debug-coverage/2026-12-31/` is built. Since that check the save box for a leader's note
  also went out again, two unused functions went, and LibKa0s moved to v1.152.0.

`main` marks a class debug-logging-§8 names. The rest is `minor`. PGF is Premade Groups Filter.

## The flows

| # | Flow | Where | Kind |
|---|---|---|---|
| F1 | Login: saved data, upgrade, a stale preset choice dropped, which parts of PGF were found, which hooks went in | `core/PGFE.lua:100`, `:166`, `core/Database.lua:94`, `modules/Presets.lua:42`, `modules/EnvInject.lua:112` | main |
| F2 | Turned off and on, by the switch or by a profile | `core/PGFE.lua:68`, `core/LifecycleSetup.lua:57` | main |
| F3 | The filter panel shown or hidden with PGF's window: window closed, another category, minimized | `modules/Panel.lua:567`, `:639`, `:665` | main |
| F4 | Season data: asked for, not there yet, arrived, and the key level Smart picks from it | `modules/Season.lua:36`, `:67`, `modules/Filters.lua:203` | main |
| F5 | Apply: every refusal, what was written, the search | `modules/Apply.lua:63`, `:85` | main |
| F6 | Clear | `modules/Apply.lua:120` | main |
| F7 | A filter option changed on the panel | `modules/Filters.lua:28-136` | main |
| F8 | The switch for the extension's filters | `modules/Apply.lua:142` | main |
| F9 | Settings changes | `settings/Schema.lua:98`, `:109` | main |
| F10 | The profile switched, copied, reset | `core/PGFE.lua:51`, `:79`, `:84`, `:89` | main |
| F11 | Presets saved, loaded, deleted, and PGF's own part skipped | `modules/Presets.lua:116`, `:133`, `:158` | main |
| F12 | A leader blocked or unblocked, a note changed, and PGF asked to filter the shown groups again | `modules/Blocklist.lua:113-180`, `core/PGFBridge.lua:265` | main |
| F13 | What each search result is given for the filter: region, same spec, blocked | `modules/EnvInject.lua:75` | main |
| F14 | The player's spec read again | `modules/EnvInject.lua:46` | minor |
| F15 | Region tags, the blocked line in a tooltip, the right-click entry | `modules/RegionTags.lua:89`, `:97`, `modules/Blocklist.lua:252`, `:273` | minor |
| F16 | Test mode: on, off, refused, ended by combat | `modules/Panel.lua:543`, `:580`, `:588` | main |
| F17 | The first-run skin picker and the skin notice: due, held by combat, shown, queued | `core/SkinSetup.lua:367`, `:380`, `:411` | minor |
| F18 | Settings pages opened, and the Blocked Leaders list redrawn | `settings/Blocklist.lua:318`, `:331` | main |
| F19 | A command or a typed value refused by the addon itself | `settings/Slash.lua:186-292`, `modules/PanelRows.lua:306` | minor |
| F20 | Errors a `pcall` of the addon caught | `modules/PanelRows.lua:733`, `core/Compat.lua:49`, `settings/Panel.lua:251` | minor |

Combat matters to F12, F16 and F17. A loading screen matters to F3 and F4. There is no simulator.

## The lines

| Tag | Where | What it says | How often |
|---|---|---|---|
| `[Init]` | `core/PGFE.lua:156` | the parts of PGF, PremadeRegions, four hooks | once, when logging starts |
| `[Migrate]` | `core/Database.lua:94` | from and to version | once, when it ran |
| `[Profile]` | `core/PGFE.lua:80` | switched | an event |
| `[Set]` | `core/PGFE.lua:85`, `:93`, `:95`, `settings/Schema.lua:186` | profile copied, reset | an event |
| `[Set]` | `modules/Filters.lua:14` | a filter option and its new value | on change |
| `[Apply]` | `modules/Apply.lua:41`, `:43`, `:55`, `:58`, `:147` | refused and why; what was written; the switch moved with nothing to write to | one per press |
| `[Clear]` | `modules/Apply.lua:41`, `:43`, `:133` | refused and why; what was written | one per press |
| `[Season]` | `modules/Season.lua:42`, `:50`, `:56` | requested, waiting, arrived with its best levels | the request once per send while the data is missing; the rest on change |
| `[Panel]` | `modules/Panel.lua:545`, `:581`, `:652`, `modules/PanelRows.lua:312`, `:734` | shown, hidden and why; test mode refused or ended; a typed number put back; a refused jump to the search box | on change, or an event |
| `[Preset]` | `modules/Presets.lua:47`, `:119`, `:127`, `:137`, `:149`, `:162`, `:166` | saved, loaded, deleted, refused, pruned | an event |
| `[Blocklist]` | `modules/Blocklist.lua:105`, `:108`, `:124`, `:126`, `:179`, `settings/Slash.lua:292` | blocked, unblocked, refused, note changed; the list on request | an event |
| `[Env]` | `modules/EnvInject.lua:56`, `:71`, `:112` | the player's spec; a leader name that cannot be read; the filter hook not installed | on change; once per logging session; at load |
| `[Skin]` | `core/SkinSetup.lua:369`, `:371`, `:373` | the picker or the notice shown, queued, held | an event |
| `[Cmd]` | `settings/Slash.lua:190`, `:215`, `:248`, `:267`, `:289` | the refusals the addon decides | an event |

Written by the library, through the sink the addon hands it: `[Set]` from the write seam (`settings/Schema.lua:113`), `[Cmd]`
(`settings/Slash.lua:173`), `[Cfg]` (`settings/OptionsSetup.lua:167`), `[Launcher]` (`core/LauncherSetup.lua:65`), `[Lifecycle]`
(`core/LifecycleSetup.lua:57`), `[TIMING]` (`modules/Panel.lua:246`, `settings/Blocklist.lua:318`, `:331`) and the `[Init]`
summary (`core/DebugLogSetup.lua:129`). No `[Cmd]` line of the addon repeats one of the library's: each names a refusal the
addon's own handler decides.

## The report's sections (`modules/Diagnostics.lua`)

| Section | What it prints |
|---|---|
| `identity` | schema, profile, enabled, stood down, test mode, the holds |
| `settings` | what differs from the defaults |
| `filters` | every filter option of the character |
| `dependencies` | PGF's version and parts, the hooks, the blocklist, PremadeRegions and its version |
| `pgf` | PGF's window, the panel, whether our filter is in PGF, the season's best levels, region, spec, preset |
| `skin` | applied and stored, EllesmereUI |
| `registration` | the events, and any the client refused |
| `launcher` | registered, shown |
| `timing` | the library's timed opens |
