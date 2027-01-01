# Premade Groups Filter Extension: debug coverage, inventory, 2026-12-30

- **Standard:** v2.153.1
- **Evaluated:** aaec964dca4225d3b6c4696524f9b2eeed3d895d
- **Clients:** Retail only (`standards/ADDONS.md`). Nothing here is for WoW Forever.
- **LibKa0s:** v1.150.0, vendored
- **The standard's text** was fetched from `master` on the day of the check.

`main` marks a class debug-logging-§8 names. The rest is `minor`. PGF is Premade Groups Filter.

## The flows

| # | Flow | Where | Kind |
|---|---|---|---|
| F1 | Login: saved data, upgrade, a stale preset choice dropped, which parts of PGF were found, which hooks went in | `core/PGFE.lua:101`, `:151`, `core/Database.lua:78`, `modules/Presets.lua:42`, `modules/EnvInject.lua:94` | main |
| F2 | Turned off and on, by the switch or by a profile | `core/PGFE.lua:138`, `core/LifecycleSetup.lua` | main |
| F3 | The filter panel shown or hidden with PGF's window: window closed, another category, minimized | `modules/Panel.lua:566`, `:607`, `:647` | main |
| F4 | Season data: asked for, not there yet, arrived, and the key level Smart picks from it | `modules/Season.lua:36`, `:52`, `modules/Filters.lua:157`, `modules/Panel.lua:692` | main |
| F5 | Apply: every refusal, what was written, the search | `modules/Apply.lua:42`, `:64` | main |
| F6 | Clear | `modules/Apply.lua:102` | main |
| F7 | A filter option changed on the panel | `modules/Filters.lua:12-90` | main |
| F8 | The switch for the extension's filters | `modules/Apply.lua:124` | main |
| F9 | Settings changes | `settings/Schema.lua:94` | main |
| F10 | The profile switched, copied, reset | `core/PGFE.lua:79`, `:84`, `:89` | main |
| F11 | Presets saved, loaded, deleted, and PGF's own part skipped | `modules/Presets.lua:116`, `:133`, `:158` | main |
| F12 | A leader blocked or unblocked, and PGF asked to filter the shown groups again | `modules/Blocklist.lua:101`, `core/PGFBridge.lua:241` | main |
| F13 | What each search result is given for the filter: region, same spec, blocked | `modules/EnvInject.lua:64` | main |
| F14 | The player's spec read again | `modules/EnvInject.lua:43` | minor |
| F15 | Region tags, the blocked line in a tooltip, the right-click entry | `modules/RegionTags.lua:89`, `:97`, `modules/Blocklist.lua:223`, `:244` | minor |
| F16 | Test mode: on, off, refused, ended by combat | `modules/Panel.lua:543`, `:581` | main |
| F17 | The first-run skin picker and the skin notice: due, held by combat, shown, queued | `core/SkinSetup.lua:336`, `:368`, `:399` | minor |
| F18 | Settings pages opened, and the Blocked Leaders list redrawn | `settings/Blocklist.lua:318`, `:331` | main |
| F19 | A command or a typed value refused by the addon itself | `settings/Slash.lua:186-291`, `modules/PanelRows.lua:306` | minor |
| F20 | Errors a `pcall` of the addon caught | `modules/PanelRows.lua:730`, `core/Compat.lua:49`, `settings/Panel.lua:250` | minor |

Combat matters only to F16 and F17. A loading screen matters to F3 and F4. There is no simulator.

## The lines

| Tag | Where | What it says | How often |
|---|---|---|---|
| `[Init]` | `core/PGFE.lua:156` | the parts of PGF, PremadeRegions, four hooks | once, when logging starts |
| `[Migrate]` | `core/Database.lua:94` | from and to version | once, when it ran |
| `[Profile]` | `core/PGFE.lua:80` | switched | an event |
| `[Set]` | `core/PGFE.lua:85`, `:93`, `:95`, `settings/Schema.lua:171` | profile copied, reset | an event |
| `[Apply]` | `modules/Apply.lua:32`, `:34`, `:36`, `:88`, `:91`, `:126` | written, searched, ok, refused, switched | up to three per press |
| `[Clear]` | `modules/Apply.lua:32`, `:34`, `:36`, `:115` | written, ok, refused | up to two per press |
| `[Panel]` | `modules/Panel.lua:596`, `:668` | test mode on or off; shown, hidden, shown alone | on change |
| `[Preset]` | `modules/Presets.lua:46`, `:119`, `:127`, `:137`, `:149`, `:162`, `:166` | saved, loaded, deleted, refused, pruned | an event |
| `[Blocklist]` | `modules/Blocklist.lua:103`, `settings/Slash.lua:283` | blocked, unblocked; the list on request | an event |
| `[Env]` | `modules/EnvInject.lua:52`, `:99` | the player's spec; the filter hook not installed | on change; at load |

Written by the library, through the sink the addon hands it: `[Set]` from the write seam (`settings/Schema.lua:99`),
`[Cmd]` (`settings/Slash.lua:173`), `[Cfg]` (`settings/OptionsSetup.lua:167`), `[Launcher]` (`core/LauncherSetup.lua:65`),
`[Lifecycle]` (`core/LifecycleSetup.lua:57`), `[TIMING]` (`modules/Panel.lua:246`, `settings/Blocklist.lua:318`, `:331`)
and the `[Init]` summary (`core/DebugLogSetup.lua:129`).

## The report's sections (`modules/Diagnostics.lua`)

| Section | What it prints |
|---|---|
| `identity` | schema, profile, enabled, stood down, the holds |
| `settings` | what differs from the defaults |
| `filters` | every filter option of the character |
| `dependencies` | PGF's parts, the hooks, the blocklist, PremadeRegions |
| `skin` | applied and stored, EllesmereUI |
| `registration` | the events, and any the client refused |
| `launcher` | registered, shown |
| `timing` | the library's timed opens |
