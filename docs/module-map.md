# Module map — Ka0s Premade Groups Filter Extension

Every non-vendored file, in TOC load order, with its one responsibility. Vendored: `libs/` (Ace3,
LibStub, CallbackHandler, LibSharedMedia, LibDataBroker, LibDBIcon, LibKa0s; its version is the
provenance line in `CLAUDE.md`) and `tests/_kit/` (the LibKa0s test kit) — never edited here.

## Load order and why

Libraries load first (the `# Libraries` block, LibKa0s last after Ace3). Then `locales/enUS.lua`
(publishes `NS.L` and `NS.BRAND`, the brand string typed once, PGE-52), the `core/` setup files, `core/PGFBridge.lua`, `defaults/`, `modules/`, and
`settings/` last. Every addon file's TOC line is annotated: `# LOAD-BEARING:` names what the file
needs at load, `# Conventional` says it reads its neighbors at call time only, and `# LAST` marks the
Profiles page. The constraints that fix the order:

- `core/CoreSetup.lua` first in core: every later file captures `NS.Print` / `NS.Util.print`.
- `core/SkinSetup.lua` right under it: it registers the skin owner at file load (so LibKa0s's
  EllesmereUI provider offers it before EllesmereUI dispatches; `## OptionalDeps: EllesmereUI` loads
  EllesmereUI first when present) and publishes `NS.SKIN_OPTIONS`, which `settings/Panel.lua` reads
  at load; its degraded facade routes `Shell` to CoreSetup's `NS.ApplySkin`.
- `core/Constants.lua` before `modules/`: `modules/Panel.lua` takes `NS.Constants.LAYERS` as a
  file-scope upvalue.
- `modules/PanelRows.lua` before `modules/Panel.lua`: Panel takes the row builders and helpers off
  `NS.PanelRows` as file-scope upvalues.
- `modules/PanelAccent.lua` after `core/Constants.lua` (it reads `NS.Constants.LAYERS` at load);
  `modules/Panel.lua` calls `NS.PanelAccent.Sync` at Refresh time only.
- `core/MediaSetup.lua` before `core/PGFE.lua`: `NS.FONT_MONO` is resolved from `NS.MediaFont` at load.
- `core/PGFE.lua` before every other addon file below it: it promotes `NS` to the AceAddon object
  and publishes `NS.PREFIX`, `NS.State`, `NS.FONT_MONO`, `NS.FEATURE_EVENTS`, `NS.STAND_DOWN` and
  `NS.STAND_UP`.
  `modules/EnvInject.lua`, `modules/Panel.lua` and every `settings/` file read `NS.addon` at load.
- `core/PGFE.lua` and `core/PGFBridge.lua` before `modules/EnvInject.lua` and `modules/Panel.lua`:
  both append to `NS.FEATURE_EVENTS` / `NS.STAND_UP` (Panel also to `NS.STAND_DOWN`) and install
  their hook through the bridge (`NS.Bridge.InstallEnvHook`, `NS.Bridge.HookDialog`) at file load.
- `core/DebugLogSetup.lua` after `core/PGFE.lua` (font, flag) and before any `NS.Debug` call.
- `defaults/Profile.lua` before `settings/Schema.lua` (`NS.C` is a file-scope upvalue there).
- `settings/SchemaSetup.lua` → `settings/Schema.lua` → `settings/OptionsSetup.lua` →
  `settings/Panel.lua`: each consumes what the previous publishes at file scope.
- `settings/Schema.lua` before `settings/Slash.lua`: Slash captures `NS.SchemaRuntime.Get` / `Set`
  / `FindRow` / `ApplyDefault` into its descriptor at load.
- `core/Compat.lua` before `settings/Panel.lua`, which takes `NS.Compat.IsAddOnLoaded` at file scope.
- `settings/Blocklist.lua` after `settings/Schema.lua`, `settings/OptionsSetup.lua` and
  `settings/Panel.lua`: it adds its row and takes `Settings.Helpers` at file scope, and its page queues
  after General's and before Profiles'.
- `settings/Profiles.lua` last, so the Profiles page is the last subcategory.

## Files

| File | Responsibility |
|---|---|
| `PremadeGroupsFilterExtension.toc` | Metadata and the load order |
| `locales/enUS.lua` | `NS.L` with the key-is-English metatable fallback; `NS.BRAND`, the only place the brand literal is typed (PGE-52); `NS.BRAND_SHORT`, the bare name the panel and the debug console title bars read (WT-PGFE) |
| `core/CoreSetup.lua` | `LibKa0s-Core-1.0`: the `[PGFE]` printer, `SafeRegister*`, skin, close-button wrapper, the pixel stop (`NS.PixelStop`, `NS.RefreshPixels`) and `NS.PixelSize` |
| `core/SkinSetup.lua` | `LibKa0s-Skin-1.0`: the skin owner (the folder) registered at file load, `NS.Skin` (the facade, or a degraded one answering Ka0s Default), the `skin.*` read and write seams and apply functions, `NS.SkinColor` / `NS.SkinEscape`, EllesmereUI's status as the `eui` provider sees it, the owner-bound AceGUI painters, and the first-run skin picker |
| `core/Constants.lua` | `NS.Constants.LAYERS`: the one layers table, every strata and level offset the addon sets, with the whole stack in its header comment (frame-layering-§5) |
| `core/MediaSetup.lua` | `LibKa0s-Media-1.0`: `NS.Icon`, `NS.MediaFont`, the LSM registration |
| `core/WidgetsSetup.lua` | `LibKa0s-Widgets-1.0`: `NS.MakeDropdown`, `NS.CloseMenu`, `NS.HeaderButtons`, `NS.HEADER`, `NS.TestStrip`, the attached panel's flat dropdowns, the shared menu, its title-bar mark strip (LibKa0s#86) and the test strip the panel alone carries (TS-1 of `docs/test-sim/2026-12-09/`); the fade's seam, `NS.RegisterFade`, `NS.FadeSetShown`, `NS.FadeHide` and `NS.FadeShown` (WidgetsFade minor 1, LibKa0s v1.134.0, LibKa0s#98). The menu's selected row paints the library's `W.SelectedColor` (WidgetsDropdown minor 4, LibKa0s v1.113.0); the addon paints no row color of its own (`tests/test_menu_selected.lua`) |
| `core/Compat.lua` | `LibKa0s-Compat-1.0`: the spec readers and the identity readers; plus the addon's own `Compat.IsAddOnLoaded` (PGFE-28), read by the Skin tab's advisory and `modules/PanelAccent.lua` |
| `core/EnvSetup.lua` | `LibKa0s-Env-1.0`: `NS.Meta`, `NS.Version` |
| `core/PGFE.lua` | The AceAddon object, lifecycle (`OnInitialize`, which also registers the fade's config, `profile.window`; `OnEnable`), `NS.StandDown` / `NS.StandUp`, the `[Init]` summary |
| `core/Database.lua` | The schemaVersion migration runner |
| `core/DebugLogSetup.lua` | `LibKa0s-DebugLog-1.0`: the console, `NS.Debug` and its gates, the diagnostics hook-up |
| `core/LauncherSetup.lua` | `LibKa0s-Launcher-1.0`: the LDB launcher and minimap button |
| `core/LifecycleSetup.lua` | `LibKa0s-Lifecycle-1.0`: the stand-down latch, `NS.IsStoodDown()` |
| `core/Popup.lua` | `NS.ShowPopup` / `NS.RestorePopupStrata`: every PGFE StaticPopup, lifted over the attached panel while it is visible and put back on hide |
| `core/PGFBridge.lua` | The only file that touches PGF internals: seam check, dungeon state and expression read/write, commit, search, the env and dialog hooks |
| `defaults/Profile.lua` | `NS.C`: profile, char and global default values |
| `defaults/Realms.lua` | `NS.RealmLists`: realm display names per portal and region bucket |
| `modules/Regions.lua` | Portal detection, realm normalization, leader name → region key |
| `modules/Season.lua` | Season dungeons, their short keywords and the player's best timed levels |
| `modules/Targeting.lua` | Pure: untimed dungeons at a level, the Smart level, level validation, the `N-N` range text |
| `modules/Expression.lua` | Pure: options → PGF expression block, merge and strip |
| `modules/Filters.lua` | The per-character filter options: get/set, region, playstyle and composition toggles (all ticked = Any), validation, clause options, the Smart level write |
| `modules/Presets.lua` | Named presets, account-wide: list, save, load in place, delete |
| `modules/Blocklist.lua` | The leader blocklist (PGFE-3): `global.blocklist`, name normalization, add/remove/note, `pgfe_blocked`'s value, the search entry menu entry (`Menu.ModifyMenu`) and tooltip line, both installed at load |
| `modules/EnvInject.lua` | The PGF env post-hook body and the player's cached spec keywords; installs the hook at load |
| `modules/RegionTags.lua` | The region tag on Group Finder rows and applicants; installs its two Blizzard hooks at load |
| `modules/Apply.lua` | Apply / Clear orchestration: prechecks, validation, targeting, expression merge, bridge writes, search |
| `modules/PanelRows.lua` | The panel's rows: widgets, tooltips, dropdowns, the presets row, the action row and the copy box; publishes `NS.PanelRows` (the builders, in order, and the helpers `modules/Panel.lua` calls) |
| `modules/PanelAccent.lua` | The accent ring and solid accent square on the panel's checkboxes, drawn only while EllesmereUI paints the owner and `PremadeGroupsFilter_EllesmereUI` is loaded, so the boxes match PGF's skinned dialog (PGFE-28); publishes `NS.PanelAccent` (`Sync`, run at the end of `Panel.Refresh`) |
| `modules/Panel.lua` | The panel attached under PGF's dialog, one frame painted through the skin under every skin and EllesmereUI; the session-only test mode that shows it alone (`Panel.SetTestMode`, R7-PG); every show and hide through the fader (`NS.FadeSetShown`, LibKa0s#98), an alone panel docking once its fade-out has hidden it; installs the dialog hook at load |
| `modules/Diagnostics.lua` | The sections of `/pgfe diagnostics` (`NS.Diagnostics.Sections()`, wired as the DebugLog descriptor's `diagnostics` hook in `core/DebugLogSetup.lua`) |
| `settings/SchemaSetup.lua` | `LibKa0s-Schema-1.0` or its host stub |
| `settings/Schema.lua` | The write seam (`NS.SchemaRuntime`), the closure stamping for session and global rows (`Settings.StampClosureRows`), schema validation, defaults assembly and the reset. Declares no rows: `settings/Panel.lua` and `settings/Blocklist.lua` add theirs at load |
| `settings/OptionsSetup.lua` | `LibKa0s-Options-1.0`: the settings panel descriptor, with the `getLSM` the Skin tab's pickers and the panel's font preload read |
| `settings/Panel.lua` | Landing page body and the General page, in five tabs: Master controls, Filters (`filtersActive` and a line pointing at the attached panel), Region tags (`showRegionTags`, then `regionColors.<key>`, `REGION_ROWS`), Window (the library's fade rows and Tool window scale, `window.*`, `WINDOW_ROWS`, LibKa0s#98, #167) and Skin (the library's tab over the `skin.*` rows, its entry copied with the render wrapped so that, while EllesmereUI is loaded, a pointer to Premade Groups Filter's own EllesmereUI skin follows the library's rows) |
| `settings/Blocklist.lua` | The Blocked Leaders page (PGFE-3): the `hideBlockedLeaders` row on its General tab and the list editor tab, whose notes are save boxes (options-ui-§36) |
| `settings/Slash.lua` | `NS.COMMANDS` and `LibKa0s-Slash-1.0` |
| `settings/Profiles.lua` | The Profiles page |
| `tests/run.lua` | Suite list, factories, surface source, diagnostics facts |
| `tests/loader.lua` | Per-case isolated instance factory |
| `tests/wow_mock.lua` | Mock extender (client APIs this addon reads, AceDB `char`, LDB fakes, the opt-in EllesmereUI fake) |
| `tests/pgf_fake.lua` | Premade Groups Filter stand-in |
| `tests/prose_waivers.lua` | Per-file, per-word waivers for the kit's prose gate (realm names) |
| `tests/perf.lua` | The offline performance scenarios (`lua tests/perf.lua`): env hook, row painters, stood-down hook, `combatEvents`. Outside the green gate; ships under the performance-§12 exemption ([`performance.md`](performance.md)) |
| `tests/save_box_bench.lua` | AceGUI EditBoxes that behave as the client's do (typing, Enter, Escape, the Save button, focus, release), for `test_save_boxes.lua`. Not a suite |
| `tests/panel_helpers.lua` | What `test_panel.lua` and `test_panel_layout.lua` share: the season seed, a dropdown's menu entries, typing into a box. Not a suite |
| `tests/skin_surfaces.lua` | The painted surfaces the kit's `test_skin_switch` flips, one instance of the addon of their own. Not a suite |
| `tests/test_*.lua` | One suite per module plus the standard's named suites; the attached panel has two, `test_panel.lua` and `test_panel_layout.lua` |
| `tools/realm_map_diff.py` | Diffs `defaults/Realms.lua` against an installed PremadeRegions ([`realm-map-maintenance.md`](realm-map-maintenance.md)) |
