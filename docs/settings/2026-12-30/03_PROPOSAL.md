# Settings review 2026-12-30: proposal

## The target panel

No row is added or moved, and no stored value changes. Two labels and four tooltips change.

| Page > tab | Rows, in order | Change |
|---|---|---|
| Landing page | logo, notes, *Slash Commands* | none (options-ui-§5) |
| General > Master controls | Enable, Debug console, Minimap button, Test mode, Reset all settings | the Enable label gets shorter (D-2) |
| General > Filters | the filters switch, the note | new label and tooltip (D-3) |
| General > Region tags | the switch, two sections of colors, the reset button | one tooltip (D-4) |
| General > Window, Skin | the library's | none (options-ui-§24, skinning-§3) |
| Blocked Leaders > General | *Hide blocked leaders*, the preview, the note | one tooltip, and the page's **Defaults** tooltip (D-5) |
| Blocked Leaders > Blocked leaders | the add line, the list | none |
| Profiles | AceDBOptions | none (options-ui-§3) |

No tab gains or loses a row, so there is no mockup.

## Decisions

The decisions do not depend on one another.

### D-1: write down what stays fixed (SC-1)

- **Question id:** `SETTINGS:gap:docs/settings-panel.md:fixed-by-design`
- **Now:** nothing says which fixed values are deliberate.
- **Proposed:** `docs/settings-panel.md` ends with a `## Fixed by design` section holding the fifteen rows below.
- **Consequences:** documents only. From then on, anything that is neither a setting nor on that list is a violation
  (anti-pattern #141).
- **Recommendation:** fixed, all fifteen. Any row can be named as a setting instead.

### D-2: a shorter Enable label (SR-1)

- **Question id:** `SETTINGS:words:General/Master controls`
- **Now:** *Enable Ka0s Premade Groups Filter Extension*, 43 characters.
- **Proposed:** *Enable Premade Groups Filter Extension*, 38 characters.
- **Consequences:** one line in `settings/Panel.lua`. `docs/settings-panel.md` and any smoke step that quotes the label
  follow.
- **Recommendation:** fix.

### D-3: the filters switch (SR-2, SR-3, SR-4)

- **Question id:** `SETTINGS:words:General/Filters`
- **Now:** *Use the extension's filters*, with a tooltip that is wrong about the dungeon checkboxes.
- **Proposed label:** *Enable the extension's filters*.
- **Proposed tooltip:** "Turn the extension's filters on. While they are off, Apply is unavailable and this addon's block is out
  of Premade Groups Filter's advanced filter; your own text there is kept. Turning them off with the Dungeons filters open
  also puts the dungeon checkboxes back the way they were before you pressed Apply, and turning them on there writes the
  filters again. The same box is on the filter panel and on the General page > Filters. It does not turn the addon itself
  off. Default: on."
- **Consequences:**
  - The filter panel's first box has the same label and tooltip, so it changes too. So does the line `/pgfe apply` prints
    while the filters are off.
  - `README.md`, several documents, several tests, APPLY-21 and the PANEL smoke rows name the old label and follow.
  - The published gallery pictures show the panel with the old label until they are taken again.
- **The other choice:** keep the label, which you asked for before the shared names existed, and fix only the tooltip. The
  label then needs a row in `## Documented deviations`, or the next audit reports it.
- **Recommendation:** fix both.

### D-4: the region tags switch (SR-5)

- **Question id:** `SETTINGS:words:General/Region tags`
- **Proposed:** the tooltip gains "Default: on." at its end.
- **Recommendation:** fix.

### D-5: the Blocked Leaders page (SR-6, SR-7)

- **Question id:** `SETTINGS:words:Blocked Leaders/General`
- **Proposed tooltip for *Hide blocked leaders*:** "Hide every group whose leader is on your blocklist. The filter is part of
  this addon's block in Premade Groups Filter's Dungeons filter, so Apply once on the Dungeons panel; after that, blocking or
  unblocking a leader takes effect at once. Off: blocked leaders' groups show again, still marked Blocked by PGFE in their
  tooltip. They also show while the filters are off on the General page > Filters. The list itself is kept. Default: on."
- **Proposed **Defaults** tooltip:** "Restore every Blocked Leaders setting on this profile to its default: Hide blocked leaders.
  The blocklist itself is kept."
- **Consequences:** wording only. One locale key is replaced.
- **Recommendation:** fix.

## The standards check

| Rule | Result |
|---|---|
| options-ui-§25, §27 (coverage, the register) | SC-1 |
| options-ui-§3, §4, §5 (Profiles, page count, landing page) | met: three sub-pages |
| options-ui-§13, §7 (tab strip, headings) | met |
| options-ui-§15 (*Master controls*) | met, with the ratified row for no visibility control; SR-1 |
| options-ui-§17 (class color) | met: the region colors tell regions apart, the palette exemption |
| options-ui-§20 (*Keybindings*) | does not apply: no bindings |
| options-ui-§21, §32, §33 (words) | SR-2 to SR-7 |
| options-ui-§24, skinning-§3 (*Window*, then *Skin* last) | met |
| options-ui-§29 (hot paths) | met: one table read each |
| options-ui-§30 (*Advanced*, scope) | not used; every setting is in the profile, except the minimap button |
| options-ui-§31, §34 (names, density) | met |
| preview-mode, launcher | met |

## Trade-offs

- **The register against new switches.** Tags on listings only, or no menu entry, could each be a checkbox. Each would add a
  row to a short panel for something nobody has asked for, and each has a trigger that brings it back.
- **A familiar label against the shared names.** D-3 renames the first thing a player sees on the panel. The new word means
  the same, and the box does not move.
- **A long tooltip.** The filters switch has more side effects than most rows, so its tooltip stays long.
- **Test churn.** The case in `tests/test_settings_layout.lua` that pins these sentences moves with D-3, D-4 and D-5.

## Fixed-by-design draft

| Element | Where | Fixed value | Why | Re-open when | Ruled |
|---|---|---|---|---|---|
| The panel's place, width and scale | `modules/Panel.lua:408` | under Premade Groups Filter's window, at its width and scale | It is an extension of that window. A size or place of its own would leave a gap or an overlap | the panel can be moved off that window | pending |
| Which rows the panel draws, and their order | `modules/PanelRows.lua:806` | all nine | Each row is a filter with its own switch. A hidden row could keep filtering with nothing on screen to say so | a new filter makes the panel taller than the screen, or raids or PvP get a panel of their own | pending |
| Row height, box sizes, gaps, dropdown width and when a dropdown says "3 selected" | `modules/PanelRows.lua:30`, `modules/PanelRows.lua:417` | 26 px rows, 225 px dropdowns, 30 characters | Geometry inside a complex window (options-ui-§25) | text is cut off in a skin or a language | pending |
| The line of dungeon names and best levels | `modules/PanelRows.lua:219` | always drawn, one line | It is the only thing that shows which dungeons Apply will tick | a season has more dungeons than fit on the line | pending |
| The accent ring and square on the checkboxes | `modules/PanelAccent.lua:53` | only while EllesmereUI paints the panel and Premade Groups Filter's EllesmereUI skin is loaded | It matches the boxes in the window above. Anywhere else it would match nothing | that skin changes its checkboxes | pending |
| Region tags on listings and on applicants share one switch | `modules/RegionTags.lua:97` | both or neither | A player sees one or the other, listings when searching and applicants when leading, so one switch answers the same question in both places | a player asks for tags in only one of them | pending |
| The tag's letters, and its place before the name | `modules/Regions.lua`, `modules/RegionTags.lua:81` | OCE, LA, ENG and so on, in front | The same letters are used in the panel's dropdown, and the client cuts long names at the end, where a tag would be lost | the client leaves room at the end of the line | pending |
| The *Blocked by PGFE* line and the *Block leader (PGFE)* menu entry | `modules/Blocklist.lua:244`, `modules/Blocklist.lua:223` | always | The line shows only for a leader the player blocked. The entry is the only way to block from the list itself | the game's menu gets crowded, or a player asks for either to go | pending |
| Test mode: the middle of the screen, and ending when combat starts | `modules/Panel.lua:431`, `modules/Panel.lua:543` | always | It is a look at the panel, not a place for it. In combat the panel can apply nothing and would only cover the fight | the panel can be moved | pending |
| The Blocked leaders list: ten lines, line height, column widths, date form | `settings/Blocklist.lua:141`, `modules/Blocklist.lua:173` | 10 lines of 32 px, dates as 2026-12-30 | Geometry inside a complex window. The date form reads the same in every language and cannot be mistaken | the list gains sorting or more columns | pending |
| Which chat lines the addon prints | `modules/Apply.lua:134`, `modules/Blocklist.lua`, `settings/Slash.lua` | one line for each act | Each answers something the player just did, or says why it was refused | a line is added that prints without the player doing something | pending |
| The first-run skin picker | `core/SkinSetup.lua:368` | once per profile, never in combat | A switch for it could only be reached after it had shown. `/pgfe skin` opens it again | it shows more than once on a profile | pending |
| The level *Smart* picks, and the level *Experienced leader* asks for | `modules/Targeting.lua:41`, `modules/Expression.lua` | the lowest best timed level plus 1; the panel's key level | The panel is set up around one key level. A second one would make two rows disagree. Unticking Smart lets the player type any level | a player asks for a leader level apart from the key level | pending |
| Accepted ranges and the longest preset name | `modules/Targeting.lua:10`, `modules/Filters.lua:102`, `modules/PanelRows.lua:668` | key level 2 to 40, age 1 to 240 minutes, 32 characters | They only stop a typing mistake: no key is below 2, and no real choice lies past the others | keys pass level 40, or a listing can stand for more than four hours | pending |
| The click sound when the panel folds | `modules/Panel.lua:262` | the game's checkbox sound | It is the sound the game's own controls make, and the game's Sound Effects volume already governs it | the addon gains a sound of its own | pending |
