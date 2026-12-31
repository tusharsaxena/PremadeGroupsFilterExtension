# Settings review 2026-12-31, second bundle: inventory

- **Addon:** Ka0s Premade Groups Filter Extension 2.2.0 at `c5e99a5`, branch `feat/2026-12-30-pre-release`
- **Standard:** v2.154.0
- **Vendored LibKa0s:** v1.152.0
- **Clients:** Retail only
- **Follows:** `docs/settings/2026-12-31/`, closed with nothing to decide. This inventory starts from that one.
- **Read again:** what changed since it at `590f0dc`: LibKa0s v1.152.0, which takes the save box off settings pages, the
  note box that went back to a plain box with it, the debug coverage fixes DC-1 to DC-12, the comment fixes, the removal of
  `Blocklist.Store` and `Blocklist.Note`, and options-ui-§36, new in v2.154.0. Every row was compared again with the running
  schema: no label, tooltip, default, range or place differs from the last inventory.

## Rows

Pages, tabs and rows in the order a player sees them. Tooltips are the resolved English text.

| Page | Tab | Section | Path | Type | Label | Chars | Tooltip | Default | min/max/step | Flags | Composed by | Read by | Surface |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| General | Master controls |  | `enabled` | bool | Enable Premade Groups Filter Extension | 38 | Turn the addon off without unloading it. Default: on. | on |  |  | `O.MasterControls` | `core/PGFE.lua` | the whole addon |
| General | Master controls |  | `state.debugConsole` | bool | Debug console | 13 | Show this session's developer log window. Default: off. | off |  | session only | `O.MasterControls` | `core/DebugLogSetup.lua` | the debug console |
| General | Master controls |  | `global.minimap.shown` | bool | Minimap button | 14 | Show this addon's button on the minimap. Default: on. | on |  |  | `O.MasterControls` | `core/LauncherSetup.lua` | the minimap button |
| General | Master controls |  | `state.testMode` | bool | Test mode | 9 | Show placeholder content, so the display can be seen and placed without waiting for the real thing. Here it shows the filter panel on its own in the middle of the screen, with your current filters. Apply and Clear need Premade Groups Filter's window, so they wait until you open it. Default: off. | off |  | session only | `O.MasterControls` | `modules/Panel.lua` | the filter panel |
| General | Filters |  | `filtersActive` | bool | Enable the extension's filters | 30 | Turn the extension's filters on. While they are off, Apply is unavailable and this addon's block is out of Premade Groups Filter's advanced filter; your own text there is kept. Turning them off with the Dungeons filters open also puts the dungeon checkboxes back the way they were before you pressed Apply, and turning them on there writes the filters again. The same box is on the filter panel and on the General page > Filters. It does not turn the addon itself off. Default: on. | on |  |  | host | `modules/Filters.lua`, `modules/Apply.lua`, `modules/EnvInject.lua` | the filter block in Premade Groups Filter |
| General | Filters |  | none | note | (note) | 6 | The filter options are on the panel under Premade Groups Filter's window: open the Group Finder, choose Dungeons, and it appears below PGF's filters. | n/a |  |  | host |  |  |
| General | Region tags |  | `showRegionTags` | bool | Show region tags in the Group Finder | 36 | Put the group leader's region tag (OCE, LA, CHI, ENG, GER, ...) in front of each Group Finder listing, and each applicant's tag in front of their name. Does nothing while PremadeRegions is loaded, which shows the same tag. Default: on. | on |  |  | host | `modules/RegionTags.lua` | Group Finder listings and applicants |
| General | Region tags | Americas and Oceania (US realms) | `regionColors.oce` | color | OCE — Oceanic | 13 | Oceanic realms, in the Sydney data center. The color of this region's tag in the Group Finder. Click the swatch to change it. Needs Show region tags in the Group Finder. | #a330c9 |  |  | host | `modules/RegionTags.lua` | the tags on listings and applicants |
| General | Region tags | Americas and Oceania (US realms) | `regionColors.la` | color | LA — Los Angeles | 16 | US realms in the Los Angeles data center. The color of this region's tag in the Group Finder. Click the swatch to change it. Needs Show region tags in the Group Finder. | #3399ff |  |  | host | `modules/RegionTags.lua` | the tags on listings and applicants |
| General | Region tags | Americas and Oceania (US realms) | `regionColors.chi` | color | CHI — Chicago | 13 | US realms in the Chicago data center. The color of this region's tag in the Group Finder. Click the swatch to change it. Needs Show region tags in the Group Finder. | #ff4040 |  |  | host | `modules/RegionTags.lua` | the tags on listings and applicants |
| General | Region tags | Americas and Oceania (US realms) | `regionColors.mex` | color | MEX — Latin America | 19 | The Latin American (Spanish) realms. The color of this region's tag in the Group Finder. Click the swatch to change it. Needs Show region tags in the Group Finder. | #ff9f1c |  |  | host | `modules/RegionTags.lua` | the tags on listings and applicants |
| General | Region tags | Americas and Oceania (US realms) | `regionColors.bzl` | color | BZL — Brazil | 12 | The Brazilian (Portuguese) realms. The color of this region's tag in the Group Finder. Click the swatch to change it. Needs Show region tags in the Group Finder. | #00ff98 |  |  | host | `modules/RegionTags.lua` | the tags on listings and applicants |
| General | Region tags | Europe (EU realms) | `regionColors.eng` | color | ENG — English | 13 | English-language realms. The color of this region's tag in the Group Finder. Click the swatch to change it. Needs Show region tags in the Group Finder. | #ff4040 |  |  | host | `modules/RegionTags.lua` | the tags on listings and applicants |
| General | Region tags | Europe (EU realms) | `regionColors.ger` | color | GER — German | 12 | German-language realms. The color of this region's tag in the Group Finder. Click the swatch to change it. Needs Show region tags in the Group Finder. | #ff7c0a |  |  | host | `modules/RegionTags.lua` | the tags on listings and applicants |
| General | Region tags | Europe (EU realms) | `regionColors.fra` | color | FRA — French | 12 | French-language realms. The color of this region's tag in the Group Finder. Click the swatch to change it. Needs Show region tags in the Group Finder. | #ffff00 |  |  | host | `modules/RegionTags.lua` | the tags on listings and applicants |
| General | Region tags | Europe (EU realms) | `regionColors.ita` | color | ITA — Italian | 13 | Italian-language realms. The color of this region's tag in the Group Finder. Click the swatch to change it. Needs Show region tags in the Group Finder. | #00ff98 |  |  | host | `modules/RegionTags.lua` | the tags on listings and applicants |
| General | Region tags | Europe (EU realms) | `regionColors.spa` | color | SPA — Spanish | 13 | Spanish-language realms. The color of this region's tag in the Group Finder. Click the swatch to change it. Needs Show region tags in the Group Finder. | #3399ff |  |  | host | `modules/RegionTags.lua` | the tags on listings and applicants |
| General | Region tags | Europe (EU realms) | `regionColors.por` | color | POR — Portuguese | 16 | Portuguese-language realms. The color of this region's tag in the Group Finder. Click the swatch to change it. Needs Show region tags in the Group Finder. | #8788ee |  |  | host | `modules/RegionTags.lua` | the tags on listings and applicants |
| General | Region tags | Europe (EU realms) | `regionColors.rus` | color | RUS — Russian | 13 | Russian-language realms. The color of this region's tag in the Group Finder. Click the swatch to change it. Needs Show region tags in the Group Finder. | #a330c9 |  |  | host | `modules/RegionTags.lua` | the tags on listings and applicants |
| General | Window |  | `window.fade` | bool | Fade windows and displays | 25 | Fade this addon's windows and displays in when they open and out when they close, instead of showing and hiding them at once. Default: on. | on |  |  | `O.FadeRows` | `core/PGFE.lua` to LibKa0s Widgets | the filter panel and the library's windows |
| General | Window |  | `window.fadeIn` | number | Fade-in duration (s) | 20 | How long a window or display takes to fade in, in seconds. 0 shows it at once. Default: 0.2 seconds. | 0.2 | 0/1/0.05 | disabledIf | `O.FadeRows` | `core/PGFE.lua` to LibKa0s Widgets | the filter panel and the library's windows |
| General | Window |  | `window.fadeOut` | number | Fade-out duration (s) | 21 | How long a window or display takes to fade out, in seconds. 0 hides it at once. Default: 0.2 seconds. | 0.2 | 0/1/0.05 | disabledIf | `O.FadeRows` | `core/PGFE.lua` to LibKa0s Widgets | the filter panel and the library's windows |
| General | Window |  | `window.toolScale` | number | Tool window scale | 17 | Scales this addon's debug console, copy and skin picker windows. Default: 1. | 1 | 0.5/2/0.05 |  | `O.FadeRows` | `core/PGFE.lua` to LibKa0s Widgets | the filter panel and the library's windows |
| General | Skin (`Appearance`) |  | `skin.source` | string | Skin source | 11 | Where this addon's look comes from: the Ka0s skin chosen below, or EllesmereUI. | ka0s |  | skipRender | host row, drawn by `O.AppearanceTab` | `core/SkinSetup.lua` | every window and page |
| General | Skin (`Appearance`) |  | `skin.skin` | string | Skin | 4 | The Ka0s skin this addon wears. Changes every window and panel right away. | the client's default skin |  | skipRender | host row, drawn by `O.AppearanceTab` | `core/SkinSetup.lua` | every window and page |
| General | Skin (`Appearance`) |  | `skin.ignorePanel` | bool | Ignore settings panel | 21 | Keep this addon's settings panel in the game's own look. Its windows still wear the skin. | on |  | skipRender | host row, drawn by `O.AppearanceTab` | `core/SkinSetup.lua` | every window and page |
| General | Skin (`Appearance`) |  | `skin.ignoreFonts` | bool | Ignore fonts | 12 | Keep every font in this addon as the game draws it. The skin still colors the text. | off |  | skipRender | host row, drawn by `O.AppearanceTab` | `core/SkinSetup.lua` | every window and page |
| General | Skin (`Appearance`) |  | `skin.font` | string | Font | 4 | The font this addon's text uses, over the skin's own. Empty keeps the skin's. | empty |  | skipRender | host row, drawn by `O.AppearanceTab` | `core/SkinSetup.lua` | every window and page |
| General | Skin (`Appearance`) |  | `skin.texture` | string | Texture | 7 | The texture this addon's bars use, over the skin's own. Empty keeps the skin's. | empty |  | skipRender | host row, drawn by `O.AppearanceTab` | `core/SkinSetup.lua` | every window and page |
| General | Skin (`Appearance`) |  | `skin.outline` | string | Font outline | 12 | Where the skin outlines this addon's text: all of it, its HUD text only, or nowhere. | hud |  | skipRender | host row, drawn by `O.AppearanceTab` | `core/SkinSetup.lua` | every window and page |
| General | Skin (`Appearance`) |  | `skin.pickerSeen` | bool | Skin picker seen | 16 | Whether the first-run skin picker was closed on this profile. | off |  | skipRender | host row, drawn by `O.AppearanceTab` | `core/SkinSetup.lua` | every window and page |
| Blocked Leaders | General |  | `hideBlockedLeaders` | bool | Hide blocked leaders | 20 | Hide every group whose leader is on your blocklist. The filter is part of this addon's block in Premade Groups Filter's Dungeons filter, so Apply once on the Dungeons panel; after that, blocking or unblocking a leader takes effect at once. Off: blocked leaders' groups show again, still marked Blocked by PGFE in their tooltip. They also show while the filters are off on the General page > Filters. The list itself is kept. Default: on. | on |  |  | host | `modules/Blocklist.lua` | which groups are listed |
| Blocked Leaders | General |  | none | note | (note) | 6 | The blocklist is shared by every character on your account. Right-click a group in the Group Finder and choose Block leader (PGFE) to add its leader, or add one on the Blocked leaders tab. On a category other than Dungeons, add not pgfe_blocked to Premade Groups Filter's Advanced filter yourself to hide them there too. | n/a |  |  | host |  |  |

Controls with no schema row:

| Page > tab | Control | Drawn by |
|---|---|---|
| Landing page | logo, notes, *Slash Commands* | `BuildLandingPage` |
| General > Master controls | *Reset all settings* | `O.MasterControls` |
| General > Region tags | a preview line for each portal, *Reset region tag colors* | `settings/Panel.lua` |
| General > Skin | everything on the tab; while EllesmereUI is loaded, a line about Premade Groups Filter's own EllesmereUI skin, with a link box while that skin is missing | the library, then `settings/Panel.lua` |
| Blocked Leaders > General | a preview of the *Blocked by PGFE* line, between the switch and the note | `settings/Blocklist.lua` |
| Blocked Leaders > Blocked leaders | *Name-Realm*, *Note*, *Block*, then the list with a note box and *Remove* for each leader | `settings/Blocklist.lua` |
| Profiles | switch, copy, delete, reset | AceDBOptions |

*Skin picker seen* (`skin.pickerSeen`) is a stored flag that no tab draws.

## Elements

The last column says what reaches it. `R` is a settings row, `T` a skin token, `P` a control on the filter panel itself,
`F` a row of `## Fixed by design` in `docs/settings-panel.md`, and `n/a` something the client or Premade Groups Filter
owns. Nothing is left without a control or a reason.

| # | Element | Where | Today | Control |
|---|---|---|---|---|
| E1 | Filter panel: colors, border, fonts, buttons, boxes | `modules/Panel.lua:375` | the skin | `T`, with *Font*, *Texture*, *Font outline*, *Ignore fonts* |
| E2 | Filter panel: fade in and out | `modules/Panel.lua:684` | 0.2 seconds each | `R:window.fade`, `fadeIn`, `fadeOut` |
| E3 | Filter panel: folded or open | `modules/Panel.lua:229` | open, stored per profile | `P` (the collapse mark, a click on the title) |
| E4 | Filter panel: place, width and scale | `modules/Panel.lua:408` | under the dialog, at its width and scale | `F` |
| E5 | Filter panel: which rows it draws, and in what order | `modules/PanelRows.lua:810` | all nine | `F` |
| E6 | Filter panel: row pitch, box sizes, gaps, dropdown widths and the length of a dropdown's summary | `modules/PanelRows.lua:30` | 26 px rows, 225 px dropdowns, 30 characters | `F` (geometry) |
| E7 | Dungeon readout: short names, best level, two colors | `modules/PanelRows.lua:217` | one line, always | colors `T:text.accent`, `T:text.disabled`; the line `F` |
| E8 | Accent ring and square on the checkboxes beside Premade Groups Filter's EllesmereUI skin | `modules/PanelAccent.lua:53` | automatic | color `T:text.accent`; the rule and sizes `F` |
| E9 | Region tag on a listing and on an applicant | `modules/RegionTags.lua:97` | on both | `R:showRegionTags`; *which of the two* `F` |
| E10 | Region tag colors | `modules/RegionTags.lua:32` | twelve defaults | `R:regionColors.<key>` |
| E11 | The `?` of an unknown realm | `modules/RegionTags.lua:56` | gray | `T:pg.regionUnknown` |
| E12 | Region tag text and place | `modules/Regions.lua`, `modules/RegionTags.lua:81` | *OCE*, before the name | `F` |
| E13 | *Blocked by PGFE* line in a listing's tooltip | `modules/Blocklist.lua:273` | always, for a blocked leader | color `T:sem.bad`; the line `F` |
| E14 | *Block leader (PGFE)* entry in the right-click menu | `modules/Blocklist.lua:252` | always | `F` |
| E15 | Tooltips on the panel | `modules/PanelRows.lua:118` | every option | colors `T:pg.tipName`, `T:gtip.line`; the rest is the client's |
| E16 | Test mode: the strip, the panel in the middle of the screen, ending in combat | `modules/Panel.lua:431` | session only | `R:state.testMode`; the place and the rule `F` |
| E17 | Debug console, copy window and skin picker: scale | the library | 1 | `R:window.toolScale` |
| E18 | Blocked leaders list: ten lines, line height, column widths, date form | `settings/Blocklist.lua:141` | 10 lines of 32 px, 2026-12-30 | `F` (geometry) |
| E19 | Which chat lines the addon prints | `modules/Apply.lua:153`, `modules/Blocklist.lua` | one for each act | `F` |
| E20 | Minimap button | the library | shown | `R:global.minimap.shown` |
| E21 | First-run skin picker | `core/SkinSetup.lua:380` | once per profile | `/:skin` reopens it; the first showing `F` |
| E22 | A leader's note box, stored on Enter or its *Okay* button | `settings/Blocklist.lua:164` | AceGUI's own box | look: the skin, once *Ignore settings panel* (`R:skin.ignorePanel`) is off; how it stores: `n/a`, fixed by options-ui-§36 |

## Behavior

| # | Knob | Where | Today | Control |
|---|---|---|---|---|
| K1 | The filter options: key level, Smart, regions, playstyle, composition, experienced leader, maximum age | `modules/Filters.lua` | per character | `P`. Ratified in `docs/ARCHITECTURE.md` (architecture-§5) |
| K2 | Named presets | `modules/Presets.lua` | shared by the account | `P` |
| K3 | Filters on or off | `modules/Filters.lua` | on | `R:filtersActive` and `P` |
| K4 | Blocked leaders hidden or shown | `modules/Blocklist.lua:83` | hidden | `R:hideBlockedLeaders` |
| K5 | The level Smart picks | `modules/Targeting.lua:41` | lowest best timed level plus 1 | `P` turns it off; the rule `F` |
| K6 | The level *Experienced leader* asks for | `modules/Expression.lua` | the panel's key level | `P`; a level of its own `F` |
| K7 | Accepted ranges | `modules/Targeting.lua:10`, `modules/Filters.lua:148` | level 2 to 40, age 1 to 240 minutes | `F` |
| K8 | Longest filter text | `modules/Expression.lua:13` | 2000 characters | `n/a`, Premade Groups Filter's own limit |
| K9 | Longest preset name | `modules/PanelRows.lua:670` | 32 characters | `F` |
| K10 | Sound of the fold | `modules/Panel.lua:262` | the game's checkbox click | `F` |
| K11 | How often a dragged color is stored | the library, through `settings/OptionsSetup.lua:143` | the library's 50 ms | `n/a`, the library's |
| K12 | Applying is refused in combat | `modules/Apply.lua:63` | always | `n/a`, the client's combat rule |

Hot paths: `showRegionTags`, `regionColors` and `hideBlockedLeaders` are read for each listing or applicant that is
drawn or filtered. Each is one table read, the color text is cached, and the perf budgets hold.

## Density

| Page > tab | Sections | Most rows in one |
|---|---|---|
| General > Master controls | 1 | 5 with the reset button |
| General > Filters | 1 | 1, and a note |
| General > Region tags | 2, after the unheaded switch | 7 |
| General > Window | 1 | 4 |
| Blocked Leaders > General | 1 | 1, and a note |
| Blocked Leaders > Blocked leaders | 2 | a list editor, no schema rows |

The ceilings are 12 rows and 6 sections. The *Skin* tab is the library's, the same in every addon.

## The renderer's rules, as vendored

- Tabs follow `group` in declaration order, across every row of the page. Host tabs replace the group they are keyed
  by and otherwise land after the schema's (`OptionsTabbed.lua`).
- A section heading is drawn whenever `subgroup` changes, so a split subgroup draws twice. A row without one draws no
  heading (`OptionsFlow.lua`).
- `afterGroup` fires once after a group's last row. A `skipRender` row draws nothing.
- The library adds "Default: ..." to the rows it composes, when the tooltip is shown (`OptionsDefaultLine.lua`). A row
  this addon writes gets no such sentence.

## Baseline

Measured before this bundle was written.

- `luacheck`: 0 warnings, 0 errors in 84 files.
- `lua tests/run.lua`: 743 passed, 0 failed, 1 skipped, with 1 job and with 4.
- `lua tests/perf.lua`: exit 0, no budget over.

## What players asked for

- No CurseForge comment is on record for this addon.
- GitHub: #1 raid support, #2 PvP support, #29 blocklist import and export. All three are new features, not a control for
  something the addon draws today, so none is a coverage gap.
