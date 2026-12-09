# 01 Inventory: PremadeGroupsFilterExtension test mode and sim data, 2026-12-09

Run: `/dev-copilot:wow-test-sim-mode-data`, Phase 1 and Phase 2a (whole addon, no focus area), on
branch `feat/2026-12-09-addon-polish` at `913f5eb`'s child state (tree clean at start).

Inputs:

- **Standard:** Ka0s WoW Addon Standard **v2.128.0 (2026-12-08)**, fetched from raw GitHub `master`
  (`standards/STANDARDS.md`, then by its Sections list: preview-mode, options-ui, launcher,
  slash-commands, skinning, standalone-windows, frame-layering, compat, clients, client-quirks,
  forever-quirks, events-frames-taint, localization, savedvariables, library-stack, testing,
  automated-tests, documentation, anti-patterns).
- **Library:** `CLAUDE.md` provenance `LibKa0s v1.129.0`. Vendored `libs/LibKa0s/Sim.lua` is
  `LibKa0s-Sim-1.0` minor 7 (panel 12, render 5, timeline 3), whose document at the tag is
  `docs/api/Sim/version-7.3.12.5-docs.md`. **The addon does not use the Sim major**: no file outside
  `libs/` names `LibKa0s-Sim-1.0`, `NewSeam`, `RunVerb`, `Sim.Sample` or `SampleCrowd` (discovery grep,
  below), so the host contract H1-H10 and the descriptor table bind nothing here.
- **Clients:** `roster_clients.py PremadeGroupsFilterExtension` → `retail`. One client column.
- **Deviations read:** `docs/ARCHITECTURE.md` → `## Documented deviations` (seven rows). The two
  that touch the test mode are the standalone-windows / library-stack-§8 / options-ui-§15 row (the
  panel reparented to UIParent in the session-only test mode, still unmovable, storing nothing) and
  the standalone-windows *Which marks a window owes* waiver (no close mark; in test mode the panel is
  dismissed by ending the mode). Neither ratifies a missing test-mode marker.
- **Earlier records:** no `docs/test-sim/` bundle before this one. No `docs/automated-tests/<run>/
  ANALYSIS.md` carries `## Preview and simulation data`: the only release, `1.0.0`
  (`20261010-195814`), predates v2.87.0, so it owes none (the 2026-12-08 audit,
  `docs/audits/2026-12-08/02_DEVIATIONS.md`, *Automated tests*). Nothing deferred is carried forward.
- **Newest audit:** `docs/audits/2026-12-08/` graded the test mode's wiring (PGE-32, its combat watch,
  since fixed onto `NS.addon`) and recorded *Sample names: none typed*; it made no marker finding.

## 1.1 What the addon draws

The addon draws **one window of its own**, the filter panel (`modules/Panel.lua`, rows in
`modules/PanelRows.lua`), docked under Premade Groups Filter's dialog. It is **not positionable**
(no drag, no stored geometry, ratified row above). It also writes **region tags** into Blizzard's
Group Finder rows and applicant rows (`modules/RegionTags.lua`), prints chat lines, and adds the
standard settings pages, launcher and console. There is no HUD display, no toast and no nameplate
widget.

### The filter panel (window)

| # | Feature or state | Source |
|---|---|---|
| P1 | Docked under PGF's dialog, PGF's width and strata | `modules/Panel.lua:317-325` `dock` |
| P2 | Alone, centered on UIParent, docked width and scale (the test mode) | `modules/Panel.lua:339-347` `standAlone` |
| P3 | Expanded / collapsed to the title band (`profile.panelCollapsed`) | `modules/Panel.lua:146-158`, `:160-165` |
| P4 | Header marks: collapse chevron up/down, settings; no close (waiver) | `modules/Panel.lua:192-207` `buildMarks` |
| P5 | Every skin: Ka0s Default, WoW Default, the other Ka0s skins, the `eui` source | `modules/Panel.lua:284-305` `paint`; `core/SkinSetup.lua` |
| P6 | *Use the extension's filters* row on / off (Apply enabled only when on) | `modules/PanelRows.lua:336`; `modules/Panel.lua:156` |
| P7 | Key targeting row, level box, Smart on (box locked) / off | `modules/PanelRows.lua:321-371` |
| P8 | Readout: **loading** (no season data yet) | `modules/PanelRows.lua:219-223` |
| P9 | Readout: typical, targeted vs not-targeted colors per dungeon | `modules/PanelRows.lua:225-230` |
| P10 | Readout: **overflow**, names too wide close two spaces to one | `modules/PanelRows.lua:231-235` |
| P11 | Copy box enabled / disabled (key targeting off) | `modules/PanelRows.lua:771` |
| P12 | Server regions dropdown: Any, a few, a long selection summed as a count (`SELECT_COUNT`) | `modules/PanelRows.lua:426-432` |
| P13 | Server regions on an **unsupported portal** (KR, TW, CN): the *Not available here* note | `modules/PanelRows.lua:522-526` |
| P14 | Playstyle and composition dropdowns (Any, some, all) | `modules/PanelRows.lua:540-571` |
| P15 | Experienced leader, maximum age rows | `modules/PanelRows.lua:574-590` |
| P16 | Presets: **none saved** (`PRESET_EMPTY`), none selected, one selected (Save / Delete enabled) | `modules/PanelRows.lua:607-615` |
| P17 | Save-as prompt, delete confirm popups, lifted over the panel | `modules/PanelRows.lua:663-690`; `core/Popup.lua` |
| P18 | Apply / Clear: enabled docked, **disabled alone** with the test-mode tooltips | `modules/Panel.lua:156-157`; `modules/PanelRows.lua:781-790` |
| P19 | **PGF unsupported** (a seam missing): the body replaced by `PGF_UNSUPPORTED` | `modules/Panel.lua:153-155` |
| P20 | Every row's tooltip, placed beside the panel | `modules/PanelRows.lua:85-163` |
| P21 | Stood down: hidden, test mode ended | `modules/Panel.lua:589-611` |
| P22 | **Test-mode marker** on the panel alone | none: no `TestStrip`, no title word (discovery grep); the grayed Apply and Clear are the mode's only sign (`docs/smoke-tests.md:136-138`, R7-PG2) |
| P23 | Combat: test mode refused and ended; the docked panel in combat (Apply and Clear refuse) | `modules/Panel.lua:442-446`, `:485`; `modules/Apply.lua` |

### Region tags (Blizzard's Group Finder rows and applicants)

| # | Feature or state | Source |
|---|---|---|
| R1 | Colored tag per bucket (US: OCE, LA, CHI, MEX, BZL; EU: ENG, GER, FRA, ITA, SPA, POR, RUS) | `modules/RegionTags.lua:47-49`, `:66-75` |
| R2 | **Unknown realm** on a supported portal: the skin's `?` mark | `modules/RegionTags.lua:53-55` |
| R3 | Unsupported portal: no tag | `modules/RegionTags.lua:66-67` |
| R4 | Setting off, PremadeRegions loaded, or stood down: no tag | `modules/RegionTags.lua:57-61` |
| R5 | A **protected (secret) leader or applicant name**: no tag, nothing raised | `modules/RegionTags.lua:64`; `modules/Regions.lua:72` |
| R6 | A changed color paints the next row | `modules/RegionTags.lua:31-45` |

### Other surfaces

| # | Feature or state | Source |
|---|---|---|
| O1 | Region tags tab: a **preview line** per portal of every tag in its current color | `settings/Panel.lua:151-155`, `:180-184` |
| O2 | Master controls *Test mode* box (session row `state.testMode`, composed, `notes.testMode`) | `settings/Panel.lua:63-65`; `settings/Schema.lua:33-49` |
| O3 | Launcher right-click *Test mode* entry and tooltip `Test mode: On/Off`, grayed while disabled | `core/LauncherSetup.lua:61-62` |
| O4 | Skin picker preview: its eye is the test mode | `core/SkinSetup.lua:251-307` |
| O5 | Chat lines `TEST_MODE_ON`, `_OFF`, `_COMBAT`, `_COMBAT_END`, `_NO_DIALOG` | `locales/enUS.lua:85-89`; `settings/Slash.lua:226-240` |
| O6 | Debug line `[Panel] shown alone (test mode)` | `modules/Panel.lua:518-521` |

### Event-driven features

In the player's words:

- **E1.** Season data arrives (or a key is completed, or the affix rotates) and the readout fills in.
  With Smart on, the key level moves. `CHALLENGE_MODE_MAPS_UPDATE`, `CHALLENGE_MODE_COMPLETED`,
  `MYTHIC_PLUS_CURRENT_AFFIX_UPDATE` → `OnPanelSeasonData` (`modules/Panel.lua:564-578`, `:585-587`).
- **E2.** A loading screen asks for season data again and puts the panel where it belongs.
  `PLAYER_ENTERING_WORLD` → `OnPanelEnteringWorld` (`modules/Panel.lua:580-583`, `:588`).
- **E3.** The player changes spec and the *same spec* / *same class in role* exclusions follow it.
  `ACTIVE_PLAYER_SPECIALIZATION_CHANGED`, `PLAYER_SPECIALIZATION_CHANGED` (`modules/EnvInject.lua:85-86`).
- **E4.** Opening PGF's dialog on Dungeons docks the panel, and closing it hides the panel (or shows it
  alone in test mode). This runs through PGF's dialog hook (`modules/Panel.lua:617-620`).
- **E5.** Group Finder search rows and applicants get their region tag as Blizzard paints them
  (`modules/RegionTags.lua:103-114`).
- **E6.** Combat starts and test mode ends (`modules/Panel.lua:442-458`).

## 1.2 Inventory of test and sim data

Discovery (tracked files outside `libs/`, `Libs/`, `tests/_kit/`, `docs/`):

- The name pattern lists only `tests/test_sample_names.lua`, `tests/test_testmode.lua` and
  `tests/wow_mock.lua`, which are all suites or mocks.
- The switch-and-builder grep hits only the test-mode wiring: `core/LauncherSetup.lua:61-62`,
  `core/SkinSetup.lua:251-306`, `modules/Panel.lua:432-607`, `settings/Panel.lua:63-65`,
  `settings/Schema.lua:36-48`, `settings/Slash.lua:41`, `:224-243`, and the suites.
- No `Mock*` data file exists. No builder, no `SAMPLE`, no `PLACEHOLDER` and no showcase exists either.

### A. Test mode

- **Switch and handler.** The schema session row `state.testMode`, whose set is `Panel.SetTestMode`
  (`settings/Schema.lua:33-49`; `modules/Panel.lua:480-493`). Every surface reaches it through
  `NS.SchemaRuntime.Set("state.testMode", …)`:
  - `/pgfe test [on|off]` (`settings/Slash.lua:226-240`);
  - the Master controls box, composed from `testModePath` (`settings/Panel.lua:63`);
  - the launcher's `isTestMode` / `toggleTestMode`, which run the verb's own toggle
    (`core/LauncherSetup.lua:61-62`, `settings/Slash.lua:243`);
  - the skin picker's `spec.preview` `enter` / `exit` (`core/SkinSetup.lua:289-300`).
- **What turns it off.** Its own switch. Combat start: `PLAYER_REGEN_DISABLED` on `NS.addon`,
  registered only while the mode is on (`modules/Panel.lua:442-458`). *Reset all settings*, through
  the row's default (`settings/Panel.lua:65`). The stand-down (`modules/Panel.lua:601-607`). A
  `/reload`, because it is session-only.
- **Refused.** While stood down (silent), in combat (`TEST_MODE_COMBAT`), and with no PGF dialog
  (`TEST_MODE_NO_DIALOG`) (`modules/Panel.lua:484-486`).
- **Surface it fills.** The filter panel alone (P2), centered at the docked width and scale, at
  `STRATA.ALONE` (`modules/Panel.lua:339-347`).
- **Data set.** **None.** The mode draws the player's **live** filter options, presets and season
  readout through `Panel.Refresh` (`modules/Panel.lua:406-426`), the same render path as docked.
  Because nothing is built, there is no size, nothing to seed and no store.
  `tests/test_testmode.lua:180-186` pins "alone, the panel shows the current filters". State words:
  only `on` and `off`. No held state exists.

### B. Unlock preview

**None.** The panel is not movable and has no lock (ratified row). The preview-mode exception (unlock
as the preview) does not apply.

### C. Simulator

**None.** There is no setup file wrapping `NS.Compat`, no descriptor, no `sim` verb, no launcher
*Sim mode* entry and no Master controls *Sim mode* box (`settings/Panel.lua:53-66` passes no
`isSimMode` / `toggleSim`). The simulator is a MAY (preview-mode, *The in-game simulator*).

### D. One-shot previews and showcases

- The skin picker's preview is the test mode (A), not a separate draw (`core/SkinSetup.lua:294-300`).
- The Region tags tab's preview line draws every bucket's tag in its current color, per portal, and
  refreshes on a color change (`settings/Panel.lua:151-155`, `:180-184`). It does **not** draw the
  unknown realm's `?` mark (R2).
- The Skin tab's Font and Texture rows are the library's preview pickers (library-owned).
- There is no `debug hold` verb.

### E. Sample people

**None.** The test mode draws the panel, which names no person. The region tags tab's preview line
draws bucket labels only. `tests/test_sample_names.lua:67` guards that no `Sample…`/`Mock…` person
literal lives outside `tests/`, `libs/` and the frozen bundles. No real realm or `Name-Realm` pair
is drawn by any preview. `defaults/Realms.lua` is lookup seed data, never drawn as a sample.

### F. Suites

- **`tests/test_testmode.lua`, 24 cases.** Each asserts on the frame or the schema row, so each goes
  red if the mode stops reaching the panel. The cases cover:
  - placement alone vs docked (`:64`, `:188`, `:259`);
  - on/off and repeat calls (`:81`);
  - the disabled refusal (`:89`) and the help order (`:97`);
  - the session row (`:108`) and Reset all (`:130`);
  - Apply and Clear disabled, with their tooltips (`:151`, `:166`);
  - the current filters (`:180`);
  - width, scale and header (`:236-330`);
  - the dialog open (`:332`);
  - combat refused and ended, with nothing registered at rest (`:344`);
  - the stand-down (`:368`);
  - the launcher pair (`:381`);
  - the picker preview, the eye and the close (`:409-474`).
- **`tests/test_sample_names.lua`, 2 cases.** The guard and its falsifier (`:59`, `:67`).
- **`tests/test_setup.lua:58-73`.** `state.testMode` is a session row, composed from `testModePath`.
- **`tests/test_disabled.lua:233`.** Test mode on under the disabled walk.
- **`tests/test_settings_layout.lua:19`.** The `state.testMode` row's type and default.
- **Panel states reached headless only:**
  - loading (`tests/test_panel.lua:239`, `:310`);
  - the unsupported portal (`:142`);
  - the selection count (`:133`);
  - PGF unsupported (`:447`);
  - collapse (`:452`, `:552`, `:574`);
  - the empty preset list and the readout's width close-up (`tests/test_panel_layout.lua`).
- **Region tags:**
  - the unknown mark and the unsupported portal (`tests/test_regiontags.lua:30`, `:38`);
  - a protected name (`:97`; `tests/test_regions.lua:51-57`);
  - the preview line (`tests/test_regiontags.lua:148`; `tests/test_settings_layout.lua`).

### G. Smoke rows

| ID | What | Client | Result |
|---|---|---|---|
| TEST-1 | The panel alone, Apply and Clear grayed, on/off, reload | Retail | Passed (owner, 2026-11-04) |
| TEST-2 | PGF's dialog docks it | Retail | Passed (owner, 2026-11-04) |
| TEST-3 | The box and the launcher | Retail | Passed (owner, 2026-11-04) |
| TEST-4 | Combat and the off switch | Retail | Passed (owner, 2026-11-04) |
| TEST-5 | Alone, it looks like the docked panel (R7-PG2) | Retail | Passed (owner, 2026-11-04) |
| TEST-6 | Reset all settings is the library's reset | Retail | blank (owed) |
| SKIN-52..54 | The skin picker's preview is the test mode | Retail | SKIN-53 Passed (owner, 2026-11-04); SKIN-54 per its line |
| PANEL-6 | Master controls with the Test mode box | Retail | owed (`docs/smoke-tests.md:964`) |

### H. Docs

- `docs/slash-dispatch.md`, the `test` row.
- `docs/ARCHITECTURE.md`: the Skin seam and Panel module rows, the slash table (`:165`) and the
  combat-watch paragraph (`:194-196`).
- `docs/module-map.md`, the Panel row.
- `README.md:42-44` (usage) and `:62-63` (the picker).
- `docs/testing.md:53-56`, the sample-names note: "the test mode shows the panel with nobody in it".
- `docs/smoke-tests.md` *Test mode*.
- **Not in `docs/scope.md`**, whose feature list never names the test mode.
- **No doc says why the addon ships no simulator**, or which event-driven features a scenario could
  not exercise.

## 1.4 The client split

Clients `retail`: one column. There is no Forever TOC, no `NS.Compat.ForClient` gate in the panel or
the tags, and no per-client sample. **Currency:** the test mode and the previews name no game
content. The season's dungeons, best levels and names are read live from `C_ChallengeMode` /
`C_MythicPlus` (`modules/Season.lua:51-74`), so no id can go stale. The only seed data is
`defaults/Realms.lua`, maintained under `docs/realm-map-maintenance.md`, and no preview draws it.

## 1.5 Secret values and combat

- **The test mode cannot show a combat state.** It is refused in combat and ends at combat start
  (`modules/Panel.lua:442-458`, `:485`; `tests/test_testmode.lua:344`; TEST-4).
- **The docked panel in combat.** It renders values the client does not hand out secret:
  `C_MythicPlus` best levels and the player's own filter options. Apply and Clear refuse in combat
  (`modules/Apply.lua`; COMBAT-1, COMBAT-3).
- **Region tags in Retail combat.** A leader or applicant name may arrive protected. `RegionTags.Tag`
  and `Regions.GetRegion` gate on `NS.IsConcatSafe` before any `..` or `:match`
  (`modules/RegionTags.lua:64`; `modules/Regions.lua:72`). The headless cases stub
  `NS.IsConcatSafe` to answer false (`tests/test_regiontags.lua:97-104`,
  `tests/test_regions.lua:51-57`). They are the faithful shape here: the kit's `Kit.secret` wrapper is
  a table, so the `type(name) ~= "string"` guard would refuse it before the concat probe ran, while a
  client secret string answers `type() == "string"` (the kit header,
  `tests/_kit/secrets.lua:31-41`, lists what Lua 5.1 cannot model). The state is marked `K`, not `—`.
- **Combat transition.** Test mode ending on combat start is covered by `K` and `M`. No simulator
  exists, so no simulated combat edge exists either.
- **Restriction model.** None. The addon sends nothing: there are no chat senders
  (events-frames-taint-§11; `docs/audits/2026-12-08/02_DEVIATIONS.md`, *Chat sends*).

## 1.7 Baseline

Run on 2026-12-09 through `~/.claude/dev-copilot/bin/ka0s-bounded`, output to the session
scratchpad:

| Gate | Result |
|---|---|
| `luacheck .` | **0 warnings / 0 errors** in 78 files |
| `lua tests/run.lua` (Retail) | **633 passed, 0 failed, 1 skipped** (634). The skip is the kit's diagnostics-contract opt-out case, which does not apply to this addon |

The addon is Retail only, so there is no Forever run. The baseline is **green**.
