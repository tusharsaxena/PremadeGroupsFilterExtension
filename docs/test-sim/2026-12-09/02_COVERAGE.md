# 02 Coverage: PremadeGroupsFilterExtension test mode and sim data, 2026-12-09

Standard v2.128.0. The client is Retail only, so there is one column per source. Row IDs are
`01_INVENTORY.md`'s.

**Columns.**

- `T`: the test mode, the panel alone. It holds **no data set**: it draws the player's live state, so
  `T` means the player can produce the state from the panel alone (change a filter, collapse, pick
  a skin), not that the mode shows it on demand.
- `U`: the unlock preview. It is `n/a` for every row, because the panel is not movable (ratified).
- `S`: a scenario. It is `n/a` for every row, because the addon ships no simulator.
- `P`: a one-shot preview: the picker's eye (the test mode) or the Region tags tab's preview line.
- `K`: a headless case.
- `M`: a smoke row.

## The filter panel

| # | Row | T | P | K | M |
|---|---|---|---|---|---|
| P1 | Docked under PGF | T (TEST-2's transition) | — | `K:test_testmode:188`, `:259` | M:APPLY-1, M:TEST-2 |
| P2 | Alone, centered | T | P (picker eye) | `K:test_testmode:64`, `:236-330` | M:TEST-1, M:TEST-5 |
| P3 | Expanded / collapsed | T | — | `K:test_panel:452`, `:552`, `:574` | M:APPLY-14, M:TEST-5 |
| P4 | Header marks | T | — | `K:test_titlebar` | M:SKIN-57, M:SKIN-59 |
| P5 | Every skin, the `eui` source | T | P (picker eye) | `K:test_skin`, `K:test_skin_eui` | M:SKIN-52..54 |
| P6 | Filters on / off | T | — | `K:test_panel` | M:APPLY-21 |
| P7 | Key level, Smart on / off | T | — | `K:test_panel` | M:APPLY-20 |
| P8 | Readout **loading** | — | — | `K:test_panel:239`, `:310` | M:APPLY-25 |
| P9 | Readout typical, two colors | T (live season) | — | `K:test_targeting`, `K:test_season` | M:APPLY-2.. |
| P10 | Readout **overflow** (spacing closes) | — (only on a season with long names) | — | `K:test_panel_layout` | — |
| P11 | Copy box enabled / disabled | T | — | `K:test_panel` | M:APPLY-.. |
| P12 | Regions: Any, few, count summary | T | — | `K:test_panel:133` | M:APPLY-.. |
| P13 | Regions on an **unsupported portal** | n/a on a US or EU account | — | `K:test_panel:142` | — |
| P14 | Playstyle, composition | T | — | `K:test_panel` | M:APPLY-.. |
| P15 | Leader, maximum age | T | — | `K:test_panel` | M:APPLY-.. |
| P16 | Presets: **none**, unselected, selected | T (as the player's presets stand) | — | `K:test_panel_layout` | M:APPLY-.. |
| P17 | Save-as and delete popups over the panel | T | — | `K:test_layers` | M:LAYER-2 (docked) |
| P18 | Apply / Clear disabled alone, tooltips | T | P | `K:test_testmode:151`, `:166` | M:TEST-1 |
| P19 | **PGF unsupported** line | — | — | `K:test_panel:447` | — |
| P20 | Row tooltips beside the panel | T | — | `K:test_tooltips` | M:APPLY-27, M:APPLY-28 |
| P21 | Stood down: hidden, mode ended | n/a (refused) | — | `K:test_testmode:368`, `K:test_disabled` | M:STATE-1, M:TEST-4 |
| P22 | **Test-mode marker** | **—** | **—** | **—** | **—** (TEST-1 records the grayed Apply and Clear as the mode's sign) |
| P23 | Combat: refused, ended; docked Apply refused | n/a (combat-only) | — | `K:test_testmode:344`, `K:test_apply` | M:TEST-4, M:COMBAT-1, M:COMBAT-3 |

## Region tags

| # | Row | T | P | K | M |
|---|---|---|---|---|---|
| R1 | Colored tag per bucket, both portals | n/a (Blizzard's rows) | P (the tab's preview line) | `K:test_regiontags:21`, `:49`, `:148` | M:APPLY-24, M:APPLY-26 |
| R2 | **Unknown realm `?`** | n/a | **—** (not on the preview line) | `K:test_regiontags:30`, `:38` | M:SKIN-46 |
| R3 | Unsupported portal | n/a | — | `K:test_regiontags:30` | — |
| R4 | Off, PremadeRegions, stood down | n/a | — | `K:test_regiontags:75` | M:APPLY-26 |
| R5 | **Protected (secret) name** | n/a (combat-only) | — | `K:test_regiontags:97`, `K:test_regions:51` (stubbed `IsConcatSafe`, see 01 §1.5) | — |
| R6 | A changed color repaints | n/a | P (the line refreshes) | `K:test_regiontags:127` | M:APPLY-26 |

## Other surfaces

| # | Row | T | P | K | M |
|---|---|---|---|---|---|
| O1 | Region tags preview line | — | P | `K:test_regiontags:148`, `K:test_settings_layout` | M:APPLY-26 |
| O2 | Master controls *Test mode* box | T | — | `K:test_testmode:108`, `K:test_setup:58` | M:TEST-3, M:PANEL-6 (owed) |
| O3 | Launcher entry and tooltip | T | — | `K:test_testmode:381` | M:TEST-3 |
| O4 | Skin picker eye | T | P | `K:test_testmode:409-474` | M:SKIN-53, M:SKIN-54 |
| O5 | Chat lines | T | — | `K:test_testmode:81`, `:344` | M:TEST-1, M:TEST-4 |
| O6 | `[Panel] shown alone (test mode)` | T | — | `K:test_testmode:259` | — |

## Totals

| Rows | Covered by T/U/S/P | K only (with or without M) | — (no coverage at all) | n/a everywhere visible |
|---|---|---|---|---|
| 35 | 24 | 10 (P8, P10, P13, P19, P21, P23, R2, R3, R4, R5) | 1 (P22) | 0 |

`K`-only rows split as follows:

- **P8, P13, P19 and R3** are error or locale states the player cannot produce on purpose. Each has
  a case, and P8 also has a smoke row.
- **P21, P23 and R4** are the stood-down, combat and switched-off states that test mode refuses or
  ends by design. Each has a case and a smoke row.
- **P10** depends on the season's dungeon names.
- **R2** is the one a cheap preview could show (TS-2).
- **R5** is combat-only and cannot be shown in either mode.

## Event-driven features with no scenario step

No simulator exists, so no feature has a step. Here is why not, per feature (preview-mode,
*Kept current at every release*, *Coverage*: "or the scenario list says why it is not"):

| Feature | The step that would exercise it, or why a scenario cannot |
|---|---|
| E1 season data arrives, Smart moves | Cannot through a seam. `modules/Season.lua` reads `C_ChallengeMode` / `C_MythicPlus` directly, not through `NS.Compat` (`core/Compat.lua` wraps the spec and identity readers only), so a `Sim:NewSeam` over `NS.Compat` answers nothing here. Moving those reads behind Compat to feed a scenario changes no player-visible behavior beyond the readout the test mode already draws live. |
| E2 a loading screen re-asks and re-places | The player already sees it on every `/reload`. A scenario adds nothing. |
| E3 spec change | Its effect is a PGF expression variable (`pgfe_*`) evaluated inside PGF's per-result environment, which draws nothing of the addon's. There is nothing for a player to watch. |
| E4 PGF's dialog docks and undocks the panel | The player drives it directly, and TEST-2 covers it. |
| E5 region tags on Blizzard's search and applicant rows | Cannot. The tags ride Blizzard's protected Group Finder painters (`LFGListSearchEntry_Update`, `LFGListApplicationViewer_UpdateApplicantMember`). Fabricating search results or applicants means feeding `C_LFGList`-owned frames, which no addon can do without taint, and the simulator's MUST NOT list forbids acting on a real player (preview-mode, *The in-game simulator*). The Region tags tab's preview line is the static stand-in (R1, and R2 once TS-2 lands). |
| E6 combat ends test mode | A combat-only transition. `K` and `M` (TEST-4) cover it, and preview-mode's refusals keep a simulator out of combat. |

Nothing in the repo records these reasons today (01, group H). TS-3 gives them one home.

## 1.6 The standards check

Every citation is to v2.128.0 as fetched.

### preview-mode, test mode

- **Applies?** preview-mode binds "addons with a positionable on-screen display". The panel is not
  positionable (ratified row: "not movable and persists no geometry"), so the MUST to ship a test mode
  arguably does not reach this addon. It has one anyway, by owner ruling R7-PG (2026-11-04), as the
  skin picker's preview (skinning-§10). skinning's *no-preview case* says "No roster addon is one
  today". Once shipped, the mode is held to preview-mode's test-mode bullets.
- **Lifetime: compliant.**
  - Session-only (`settings/Schema.lua:42-49`, `tests/test_setup.lua:58-60`).
  - Ended by combat and refused in it (`modules/Panel.lua:442-458`, `:485`).
  - Ended by *Reset all settings* (`tests/test_testmode.lua:130`) and by the stand-down.
  - Not tied to a lock, because there is none.
- **Master controls row: compliant** (options-ui-§15). Composed from `testModePath`, its words the
  composer's plus `notes.testMode` (`settings/Panel.lua:63-64`). No *Sim mode* row, correctly, since
  there is no simulator.
- **Launcher entry: compliant** (launcher-§2). `isTestMode` / `toggleTestMode` run the verb's toggle
  (`core/LauncherSetup.lua:61-62`) and are grayed while disabled (`docs/audits/2026-12-08/02_DEVIATIONS.md`,
  *Disabled state*).
- **Skin picker: compliant** (skinning-§10). `spec.preview` mode `test`, through the same seam, and
  every close puts the mode back (`core/SkinSetup.lua:289-300`; `tests/test_testmode.lua:426-474`).
- **Same render path: compliant.** `Panel.Refresh` is the one path, docked or alone.
- **Marker and strip: NOT MET, conditional on the reading. TS-1.**
  - preview-mode's marker bullet binds "every display drawing **placeholder data**", and *Where the
    strip sits* binds "every window … that draws **test or simulated data**" (MUST from the re-vendor
    of `LibKa0s v1.103.0`; the addon vendors v1.129.0).
  - The panel alone is a window: it has a title bar (standalone-windows; preview-mode, *Where the
    strip sits*, "A **window** is a frame with a title bar or header").
  - It draws the player's live options, not placeholder data, and carries no `TestStrip`, no title
    word and no badge (discovery grep: no `TestStrip` outside `libs/`).
  - The mode's only sign is the grayed Apply and Clear, which smoke round 7 recorded as the marker
    (R7-PG2, `docs/smoke-tests.md:136-138`), eleven days before v2.110.0's strip rule. preview-mode's
    *What is not a marker* excludes anything that is not readable text on the display.
  - Read one way, no placeholder data means no marker is owed. Read the other way, the window *is*
    the test mode's output and owes the amber strip under its title bar, plus a title-bar word or
    badge while collapsed (*A minimized window … keeps a marker*), else anti-pattern #97.
  - The standard does not say which reading holds for a test mode that draws live data. That gap is
    filed for P4 (Ka0sAddonsCommonTasks `docs/2026-12-09-ADDON_POLISH/plan-data/gaps/PremadeGroupsFilterExtension.md`).
- **One marker per mode: compliant** today, vacuously (no strip, no title word). TS-1 must keep the
  title plain while the strip shows.

### preview-mode, simulator

**Not applicable.** No simulator exists, so anti-patterns #112 and #126 cannot fire. The Sim major is
vendored whole as part of LibKa0s, never looked up.

### preview-mode, sample characters

- **Rules 1-5: not applicable.** No sample identity is drawn.
- **Rule 6 and anti-pattern #128: compliant.** It binds from the re-vendor of v1.113.0, and the addon
  is at v1.129.0. There is no `Sample…`/`Mock…` literal outside `tests/`, and the SHOULD guard is
  shipped (`tests/test_sample_names.lua:67`).

### preview-mode, *Kept current at every release*

- **Coverage:** the matrix above. The one display element without preview coverage that a static
  preview could show is R2 (TS-2). The event-driven features' "why not" is not recorded anywhere
  (TS-3).
- **Currency: nothing to age.** No preview names game content, and the season is read live (01, §1.4).
- **Fidelity: compliant.** The mode feeds `Panel.Refresh` and sets no option. There is no step.
  Every case in `tests/test_testmode.lua` asserts on the live frame.
- **Release record:** the first release after v2.87.0 (the next `/dev-copilot:bump-version`) owes
  `## Preview and simulation data`. Nothing is owed today (automated-tests-§5).

### Neighbors

- **slash-commands: compliant.** `test` is a feature verb refused while disabled, with the perf-hold
  line by hold (slash-commands-§7, *Which refusal, by hold*; `docs/slash-dispatch.md`). There is no
  `sim` verb.
- **events-frames-taint: compliant.** The combat watch is on `NS.addon` (events-frames-taint-§1), and
  nothing is sent under the mode (§11).
- **localization: compliant.** Every test-mode line is an `L` key (`locales/enUS.lua:85-91`). TS-1's
  strip text must be one too.
- **savedvariables: compliant.** The mode is held in `modules/Panel.lua`'s upvalue and never stored.
- **testing: compliant.** The case inventory and badge match (`docs/test-cases.md`, the README badge;
  the 2026-12-08 audit, *Tests*).
- **documentation:** the test mode is documented in the slash, ARCHITECTURE, module-map, README and
  smoke docs. `docs/scope.md` does not name it, and no doc says why there is no simulator (TS-3).
  `docs/test-sim/` is not yet in the Documentation map. Phase 2b registers it once, as a directory
  (documentation's Documentation-map section).
