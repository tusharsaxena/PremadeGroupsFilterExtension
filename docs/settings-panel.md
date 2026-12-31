# Settings panel — Ka0s Premade Groups Filter Extension

Registered eagerly as **Settings → AddOns → Ka0s Premade Groups Filter Extension**; page bodies
build on first show (`LibKa0s-Options-1.0`, options-ui-§1/§5). The filter options are **not** here:
they live on the panel attached under PGF's dialog (`modules/Panel.lua`, described in
[`data-flow.md`](data-flow.md#the-attached-panel)), which is a feature surface, not a settings page.

| Page | Covers |
|---|---|
| Ka0s Premade Groups Filter Extension (landing) | Logo, the TOC notes, and the slash command list from `NS.COMMANDS` |
| General | Master controls: enable, debug console, minimap button, test mode, reset all settings. Filters: Enable the extension's filters, and a line saying where the filter options are. Region tags: Show region tags in the Group Finder, then every region tag's color, with a picker each. Window: Fade windows and displays, Fade-in duration (s), Fade-out duration (s), Tool window scale. Skin: the library's Skin tab (source, skin, font and texture, font outline, scope, copy to every Ka0s addon), then, while EllesmereUI is loaded, a line on Premade Groups Filter's own EllesmereUI skin |
| Blocked Leaders | General: Hide blocked leaders, a preview of the *Blocked by PGFE* tooltip line, and a note. Blocked leaders: add a leader with a note, and the list with each name's date, note and Remove |
| Profiles | AceDB profiles: switch, copy, delete, reset |

## Page → tab → row

### Landing page

Untabbed by rule (options-ui-§13): the host's `buildMain` (`Helpers.BuildMainContent` in
`settings/Panel.lua`) hands the logo, the TOC notes line and the `NS.COMMANDS` rows to the library's
`BuildLandingPage`, which owns the clear and the logo's lifecycle. Never draw on a pooled AceGUI
frame here: a private copy that did left a second logo under the Slash Commands heading after a
re-render.

### General

- **Master controls** (the first tab), composed by `Helpers.MasterControls` with `frameless = true`
  and no visibility row (the attached panel's visibility is PGF's dialog and category):
  - *Enable Premade Groups Filter Extension* → `enabled` (profile). Drives the `disabled` hold.
  - *Debug console* → `state.debugConsole` (session-only; the console window).
  - *Minimap button* → `global.minimap.shown`, inverted onto LibDBIcon's `global.minimap.hide`.
    Vetoed out of both resets (launcher-§3).
  - *Test mode* → `state.testMode` (session-only; `modules/Panel.lua`'s switch, the one `/pgfe test`,
    the launcher's Test mode entry and the skin picker's preview write; R7-PG). On its own line (the
    frameless packing), with a note saying it shows the filter panel alone. *Reset all settings*
    turns it off (its session sweep); the reset profile then shows the first-run picker fresh, whose
    preview turns it on again until the picker closes.
  - *Reset all settings* (button) → confirmation popup → LibKa0s-Options' `O.RestoreAllDefaults`:
    the session rows, then the profile reset (the descriptor's `resetProfile`,
    `Settings.ResetProfileCounted`), then one panel refresh. The popup's Yes is refused in combat
    through `Helpers.RefuseInCombat` (options-ui-§2, LibKa0s v1.130.0); `/pgfe resetall` marks its
    popup `Settings.RESET_FROM_SLASH` and keeps the slash rule. The host's helper copy fills only names
    the library does not define, so it never shadows this (anti-pattern #47, PGE-41).

  Master controls holds only those mandated rows (options-ui-§15); the two feature switches lead
  their own tabs.

- **Filters** (the second tab; its own group, `FILTER_ROWS` in `settings/Panel.lua`, rendered by the
  library's default tab body):
  - *Enable the extension's filters* → `filtersActive` (profile). The attached panel's first box
    writes the same path. Off removes the managed block from PGF's expression; on writes it back.
    Separate from *Enable*: the addon stays up and the panel stays shown.
  - A schema `note` row, drawn dim at full width, with no path, so `/pgfe list` and both resets skip
    it: "The filter options are on the panel under Premade Groups Filter's window: open the Group
    Finder, choose Dungeons, and it appears below PGF's filters." It is the tab's last line: the
    EllesmereUI skin advice moved to the Skin tab (settings rework 2026-12-09, D1).

- **Region tags** (the third tab; one group, drawn by a host tab in `settings/Panel.lua`):
  - *Show region tags in the Group Finder* → `showRegionTags` (profile), first and unheaded, as the
    tab's leading switch (options-ui-§7): the colored region tag on Group Finder rows and applicants
    (`modules/RegionTags.lua`). Its own row list (`TAG_SWITCH_ROWS`), added before `REGION_ROWS` and
    never inside it, so *Reset region tag colors* does not reset it and `/pgfe list` keeps it
    between `filtersActive` and the colors.
  - Per portal, *Americas and Oceania (US realms)* then *Europe (EU realms)*: a heading, a preview
    line with every region tag of that portal in its current color, then the unknown realm's `?` in
    the skin's mark (`RegionTags.UnknownTag`, the row painter's own; TS-2 of `docs/test-sim/2026-12-09/`)
    (re-read on every write), then
    one color picker per region (`regionColors.<key>`, profile, no alpha, `REGION_ROWS`), three to
    a line, labeled with the tag and what it stands for (*OCE — Oceanic* ... *RUS — Russian*, the
    `REGION_PICKER_*` locale keys) and tooltipped with the region's description, then
    `L.REGION_COLOR_TOOLTIP`, which ends with the dependent-row tail "Needs Show region tags in the
    Group Finder." (options-ui-§21): every color goes unread while the switch is off. The pickers
    are not dimmed while it is off (a MAY, options-ui-§17), so a player can set the colors first and
    see them in the preview line. The tag text the Group Finder and the attached panel draw
    (`NS.Regions.LABELS`) is unchanged.
  - *Reset region tag colors* (button): the twelve region colors back to their defaults, as one bulk
    act. The page's Defaults button and Reset all settings reset them too, as profile rows.
  - A change shows on the Group Finder's next search or list refresh.

- **Window** (the fourth tab; FF-2, LibKa0s#98, LibKa0s v1.134.0): the library's three fade rows
  and Tool window scale (LibKa0s#167; `O.FadeRows{ base = "window", toolScale = TOOL_SCALE }`,
  OptionsWindowTab minor 2), drawn by the schema renderer:
  *Fade windows and displays* → `window.fade`, *Fade-in duration (s)* → `window.fadeIn` and
  *Fade-out duration (s)* → `window.fadeOut` (profile; sliders 0 to 1 s in 0.05 steps, 0 = no fade;
  dimmed while the fade is off). The library reads them live through `NS.RegisterFade`
  (`core/PGFE.lua`), so no row has an `onChange` of this addon's. The filter panel, docked and alone, and the
  library's own windows (the debug console, its copy window, the skin picker) follow them. Placed
  after the addon's schema-drawn tabs and before Skin (options-ui, standard v2.133.0).

  | Row | Path | Range | What it does |
  |---|---|---|---|
  | Tool window scale | `window.toolScale` | 0.5 to 2, step 0.05, default 1 | Scales the debug console, copy and skin picker windows. |

  Its tooltip is the library's, composed from the windows `settings/Panel.lua`'s `TOOL_SCALE` names
  (LibKa0s#179): "Scales this addon's debug console, copy and skin picker windows." A change resizes the open windows at once, each around its own center.

- **Skin** (the last tab): the library's `O.AppearanceTab`, drawn over the skip-render `skin.*` rows
  (`core/SkinSetup.lua` is the write seam): the source (Ka0s skins or EllesmereUI, with EllesmereUI's
  four conditions and their fixes), the nine skins, the font and texture overrides with their two
  reset buttons (preview pickers, each led by *Skin's default*: font rows in their own face, texture
  rows with their bar, through the Options descriptor's `getLSM`), the *Font outline* (`skin.outline`: All text, HUD text only, the default, Off; LibKa0s
  v1.82.0), the scope and *Copy to every Ka0s addon* under its own heading. *Ignore settings panel* is on in a new profile, so these pages stay
  the client's until the player unticks it; the attached panel and the debug console follow the
  skin either way. The first-run skin picker (`NS.MaybeShowSkinPicker`, once per profile while
  `skin.pickerSeen` is false) offers the same choice at login, and its gear opens this tab;
  `/pgfe skin` opens it on demand, seen or not.
  - While EllesmereUI is loaded, the tab ends, under the library's rows, with a pointer to Premade
    Groups Filter's own EllesmereUI skin (`settings/Panel.lua` `renderPGFSkinAdvice`, after a 12px
    gap): it is loaded, or installed but disabled (enable it and reload), or not installed (a
    read-only box holds its CurseForge link to copy). Advice only, read from `C_AddOns` at render
    time; the EllesmereUI skin's own conditions are the library's rows above it (the retired
    *EllesmereUI skin* tab's `euiSkin` switch was carried to the Skin tab's source by schema step 2,
    PG-06). The host's Skin entry is a shallow copy of the library's `O.AppearanceTab` entry (same
    key `Appearance`, label, tooltip and `before`) with only `render` wrapped: the library's render,
    then the advice. It draws no picker and no heading, and changes none of the library's words
    (skinning-§3). Settings rework 2026-12-09, D1. Since standard v2.129.0 skinning-§3's *Host
    lines under the rows* rules this wrap as the route; LibKa0s adds no seam for it (G-42), so the
    wrap stays.

The header **Defaults** button runs the same confirmation, and its tooltip is the library's
`Helpers.ResetAllTooltip()`, the same words *Reset all settings* carries (options-ui-§12); the addon
has no key bindings, so no tail.

### Blocked Leaders

`settings/Blocklist.lua` (PGFE-3), registered after General and before Profiles. Two tabs:

- **General** (a host tab keyed by its own group, so the flow engine still draws both rows):
  *Hide blocked leaders* (`hideBlockedLeaders`, profile, default on), then a preview of the tooltip
  line, a lead-in (`L.BLOCKED_TOOLTIP_PREVIEW`) over *Blocked by PGFE* exactly as the hook adds it
  (`Blocklist.TooltipLine`, in the skin's `sem.bad`, re-read by a refresher; TS-1 of
  `docs/test-sim/2026-12-14/`), then a note row: the list is account-wide, how to add a leader, and that on a category other than Dungeons the player
  types `not pgfe_blocked` into PGF's Advanced filter. The switch's onChange asks PGF to filter the
  shown results again (`Bridge.Refilter`); no re-apply.
- **Blocked leaders** (host tab, key `list`; a list editor, U-06a): a *Block a leader* heading over one
  line (a *Name-Realm* box, a *Note* box, *Block*; Enter in either box blocks too), then a heading with
  the count and one line per leader, sorted by name: the name over the date added (in the skin's
  `text.disabled`), the note in a save box (`Blocklist.SetNote`; below), and *Remove*. An empty
  list draws one line saying how to add a leader. Every add or remove, from here, the Group Finder menu
  or a slash verb, redraws the page (`Settings.RefreshBlocklistPage`).
  Since 2026-12-20 (PL-R-PremadeGroupsFilterExtension, VIRT) the entries draw through
  LibKa0s-Widgets-1.0's `VirtualList`: a SimpleGroup as tall as the list up to ten 32 px lines, a
  longer list scrolling inside it (wheel or its own bar), so a draw builds the rows on screen and not
  one line a leader. The list is made once a session and lent to each draw's group (the group's
  release takes it back); each pooled row's Label, EditBox and Button come from the Options
  instance's AceGUI and are acquired again after a skin change. The list's bar follows the skin but
  not *Ignore settings panel* (`S.ScrollBar` has no `panel` option). Without a `VirtualList` (an
  older library copy) the Flow lines stay.
  **The note is a save box** (options-ui-§36, LibKa0s v1.151.0; `noteBox`, over `Helpers.SaveBox`): stored
  only on Enter or the *Save* button inside the box's right end. The edge is orange and *Save* lit while the text is
  not stored, green for two seconds after a save, then a check mark and *Saved*; Escape puts the stored
  note back. The rows are pooled, so every bind hands the box to the leader it now shows, and the draft
  key names that leader and the date added: unsaved text comes back with its leader after a scroll, a
  redraw, a tab click or the window closing, shows on no other line, and is gone when that leader is
  removed. `/reload` ends it, and so does a profile switch, copy or reset. The settings' combat lock
  refuses a save, and the text stays.
  **The add line's two boxes are not save boxes**: the line is a form, and *Block* is its save. No schema
  row here draws a text box. `tests/test_save_boxes.lua` drives all of this on the built page.

The header **Defaults** restores `hideBlockedLeaders` on this profile only (its tooltip says so). The list lives in
`global.blocklist`, not in a schema row, so neither this Defaults nor *Reset all settings* (a profile
reset) clears it.

### Profiles

Untabbed by rule: AceConfigDialog draws AceDBOptions' table (`settings/Profiles.lua`). The
renderer paints that tree for the skin owner after each `Open` (`NS.SkinPaintAceTree`), so it follows
the skin like the other pages, unless *Ignore settings panel* is on.

## Fixed by design

What a player sees or the addon decides, and that stays without a setting (options-ui-§27). The colors a
skin draws are not listed here. When something in *Re-open when* happens, the row goes back to the next
settings review.

| Element | Where | Fixed value | Why | Re-open when | Ruled |
|---|---|---|---|---|---|
| The panel's place, width and scale | `modules/Panel.lua`, `dock` | under Premade Groups Filter's window, at its width and scale | It is an extension of that window. A size or place of its own would leave a gap or an overlap | the panel can be moved off that window | 2026-12-31, `settings/2026-12-30` |
| Which rows the panel draws, and their order | `modules/PanelRows.lua`, `BUILDERS` | all nine | Each row is a filter with its own switch. A hidden row could keep filtering with nothing on screen to say so | a new filter makes the panel taller than the screen, or raids or PvP get a panel of their own | 2026-12-31, `settings/2026-12-30` |
| Row height, box sizes, gaps, dropdown width and when a dropdown says "3 selected" | `modules/PanelRows.lua`, `ROW_H`, `SELECT_W`, `SELECT_TEXT_MAX` | 26 px rows, 225 px dropdowns, 30 characters | Geometry inside a complex window (options-ui-§25) | text is cut off in a skin or a language | 2026-12-31, `settings/2026-12-30` |
| The line of dungeon names and best levels | `modules/PanelRows.lua`, `updateReadout` | always drawn, one line | It is the only thing that shows which dungeons Apply will tick | a season has more dungeons than fit on the line | 2026-12-31, `settings/2026-12-30` |
| The accent ring and square on the checkboxes | `modules/PanelAccent.lua`, `Accent.Active` | only while EllesmereUI paints the panel and Premade Groups Filter's EllesmereUI skin is loaded | It matches the boxes in the window above. Anywhere else it would match nothing | that skin changes its checkboxes | 2026-12-31, `settings/2026-12-30` |
| Region tags on listings and on applicants share one switch | `modules/RegionTags.lua`, `active` | both or neither | A player sees one or the other, listings when searching and applicants when leading, so one switch answers the same question in both places | a player asks for tags in only one of them | 2026-12-31, `settings/2026-12-30` |
| The tag's letters, and its place before the name | `modules/Regions.lua`, `LABELS`; `modules/RegionTags.lua`, `prefix` | OCE, LA, ENG and so on, in front | The same letters are used in the panel's dropdown, and the client cuts long names at the end, where a tag would be lost | the client leaves room at the end of the line | 2026-12-31, `settings/2026-12-30` |
| The *Blocked by PGFE* line and the *Block leader (PGFE)* menu entry | `modules/Blocklist.lua`, `TooltipLine`, `OnSearchEntryMenu` | always | The line shows only for a leader the player blocked. The entry is the only way to block from the list itself | the game's menu gets crowded, or a player asks for either to go | 2026-12-31, `settings/2026-12-30` |
| Test mode: the middle of the screen, and ending when combat starts | `modules/Panel.lua`, `standAlone`, `endOnCombat` | always | It is a look at the panel, not a place for it. In combat the panel can apply nothing and would only cover the fight | the panel can be moved | 2026-12-31, `settings/2026-12-30` |
| The Blocked leaders list: ten lines, line height, column widths, date form | `settings/Blocklist.lua`, `ROW_H`; `modules/Blocklist.lua` | 10 lines of 32 px, dates as 2026-12-30 | Geometry inside a complex window. The date form reads the same in every language and cannot be mistaken | the list gains sorting or more columns | 2026-12-31, `settings/2026-12-30` |
| Which chat lines the addon prints | `modules/Apply.lua`, `modules/Blocklist.lua`, `settings/Slash.lua` | one line for each act | Each answers something the player just did, or says why it was refused | a line is added that prints without the player doing something | 2026-12-31, `settings/2026-12-30` |
| The first-run skin picker | `core/SkinSetup.lua`, `NS.MaybeShowSkinPicker` | once per profile, never in combat | A switch for it could only be reached after it had shown. `/pgfe skin` opens it again | it shows more than once on a profile | 2026-12-31, `settings/2026-12-30` |
| The level *Smart* picks, and the level *Experienced leader* asks for | `modules/Targeting.lua`, `SmartLevel`; `modules/Expression.lua` | the lowest best timed level plus 1; the panel's key level | The panel is set up around one key level. A second one would make two rows disagree. Unticking Smart lets the player type any level | a player asks for a leader level apart from the key level | 2026-12-31, `settings/2026-12-30` |
| Accepted ranges and the longest preset name | `modules/Targeting.lua`, `modules/Filters.lua`, `modules/PanelRows.lua` | key level 2 to 40, age 1 to 240 minutes, 32 characters | They only stop a typing mistake: no key is below 2, and no real choice lies past the others | keys pass level 40, or a listing can stand for more than four hours | 2026-12-31, `settings/2026-12-30` |
| The click sound when the panel folds | `modules/Panel.lua`, `toggleCollapsed` | the game's checkbox sound | It is the sound the game's own controls make, and the game's Sound Effects volume already governs it | the addon gains a sound of its own | 2026-12-31, `settings/2026-12-30` |
