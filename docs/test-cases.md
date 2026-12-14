# Test Cases

The full inventory of every headless test case in this repo, grouped by the suite file it
lives in. The `## Totals` table below counts the cases that run: its **Total** is the
authoritative pass count, and the README test badge and any count quoted in the docs must equal
it. A declared skip is listed by name in its group and counted on the `Skipped` row, never in
Total.

**Generated — do not hand-edit.** Regenerate with `lua tests/run.lua --list > docs/test-cases.md`.

### test_harness.lua (10)

- harness: the load list is derived from the TOC, in TOC order
- harness: every factory returns (NS, env, mock) with env and mock the same table
- harness: the PGF fake is installed before the addon loads
- harness: factory opts seed the mock fields
- harness: client-data mock fields answer through their APIs
- harness: hooksecurefunc is a real post-hook on a table member
- harness: fireEvent dispatches to AceEvent handlers
- harness: the explicit LibKa0s list matches LibKa0s.xml, in XML order (anti-pattern #48)
- harness: every addon file in the TOC is annotated
- harness: AceTimer is not embedded

### test_surface_parity.lua (13)

- parity: the Core seam's namespace surface survives the library's absence
- parity: the DebugLog stub carries the whole live surface
- parity: the Slash stub carries the whole live surface
- parity: the Options helpers stub carries the whole live surface
- parity: the Schema host stub's instance carries the whole live instance surface
- parity: the Schema host stub carries the library's own members
- parity: the Launcher stub carries the whole live surface
- parity: the Lifecycle stub carries the whole live surface
- parity: the Compat arm carries every library member the addon wires
- parity: no module reads PGF outside the bridge
- parity: the register holds the ratified rows and the §5 row names every Filters writer
- parity: every locale key used is defined in enUS, and every enUS key is used
- parity: no enUS value starts with the abbreviation "Max "

### test_setup.lua (22)

- setup: NS is the AceAddon object, with the cyan [PGFE] tag
- setup: NS.Print is reclaimed from AceConsole and is NS.Util.print
- setup: per-character filter defaults (char.filters)
- setup: global defaults hold the presets store and LibDBIcon's table
- setup: profile defaults hold the master switch and the panel's collapsed state
- setup: migrations stamp the schema version
- setup: the Master controls rows are in the schema, frameless
- setup: Master controls holds only the canonical rows
- setup: the Minimap button row inverts onto LibDBIcon's hide
- setup: enable registers the settings category and the launcher, and stands up
- setup: the debug console is built with the addon's folder and brand
- setup: no perf harness is wired (performance-§12)
- setup: the Compat spec readers route through LibKa0s-Compat-1.0
- setup: the media seam names this addon's folder
- setup: the landing page lists every NS.COMMANDS row
- setup: the landing page is drawn by the library's BuildLandingPage, logo and commands
- setup: the TOC icon is the launcher icon and the folder-named 128 TGA
- setup: logo TGAs are uncompressed 32-bit at their sizes
- setup: no pgfe.logo file remains
- setup: the enable writes one [Init] PGF seams and hooks line
- setup: the [Init] summary names the TOC version, not the in-code literal (PGE-45)
- setup: the brand literal appears exactly once in the shipped Lua, as NS.BRAND

### test_slash.lua (10)

- slash: NS.COMMANDS is ordered positional triples with every reserved verb
- slash: /pgfe and /premadegroupsfilterextension are registered through AceConsole
- slash: disable and enable write the Enable row through the write seam
- slash: perf is reserved but not registered
- slash: the library-absent stub pins the library's disabled line
- slash: the library-absent stub's help rows are plain `cmd  desc`, no em dash
- slash: the library-absent stub still answers version and refuses enable honestly
- slash: the library-absent stub refuses feature verbs while disabled (PGE-46)
- slash: player-facing lines go through NS.L (LibKa0s absent, the stub paths)
- slash: player-facing lines go through NS.L (LibKa0s present)

### test_disabled.lua (22)

- disabled 1: enabled, the addon registers exactly the six events it declares
- disabled 2-5: through /pgfe disable, nothing is registered, scheduled or shown
- disabled 2-5: through the write seam, nothing is registered, scheduled or shown
- disabled 6: survivors reached anyway write, say and show nothing
- disabled 6: the test mode's combat edge, reached after the stand-down, writes and says nothing
- disabled 6: a skin notice held by combat leaves nothing armed past the stand-down
- disabled 6: a pending color-drag commit runs once at the stand-down, and nothing wakes after
- disabled 6: a color-drag commit that already fired is not run again at the stand-down
- disabled: no authored file makes a parentless frame (events go through NS.addon)
- disabled 6: the EllesmereUI callback, arriving while stood down, builds nothing and shows nothing
- disabled 7: every verb answers while disabled; apply and clear refuse with one line
- disabled 7: under the perf hold alone a feature verb prints the perf line, not the disabled line
- disabled 7: under both holds the disabled line wins
- disabled 7: the perf line is a locale key carrying the collection's wording verbatim
- disabled 7: bare /pgfe and /pgfe debug diagnostics answer while disabled
- disabled 7: /pgfe perf answers as an unknown command, the same as when enabled
- disabled 8: left-click opens settings; the menu keeps Enabled, which writes only enabled
- disabled 8: while another hold stands the addon down, the launcher reports the stored setting
- disabled 8: after /pgfe disable the launcher's Enabled line says No
- disabled 9: a setting changed while disabled is what the enable rebuilds from
- disabled 10: a perf hold then disable, and disable then a perf hold, share one latch
- disabled: a profile stored disabled stands down at the next enable

### test_regions.lua (14)

- regions: the module publishes its namespace table
- regions: normalize strips spaces, punctuation, case
- regions: suffixed leader resolves on US portal
- regions: leader without suffix uses the player's realm
- regions: EU realm with accent
- regions: unknown realm, nil/empty name, unsupported portal → nil
- regions: a non-string leader name → nil, no error
- regions: a protected leader name is not matched
- regions: the same realm name resolves per portal
- regions: key and label tables cover all twelve buckets
- regions: data integrity — no realm in two buckets, only known keys
- regions: every bucket is populated
- regions: the player's realm is read once for any number of suffix-less names
- regions: GetRegionUnchecked answers for a portal the caller already read

### test_targeting.lua (9)

- targeting: the module publishes its namespace table
- targeting: N=14 targets the four dungeons timed below 14
- targeting: N=15 targets all eight
- targeting: N=2 targets none
- targeting: never-timed counts as 0
- targeting: ToSet keys the targets by cmID
- targeting: level validation and range text
- targeting: SmartLevel is the lowest best timed level + 1
- targeting: SmartLevel counts never-timed as 0, clamps to 2..40, nil without rows

### test_season.lua (8)

- season: the module publishes its namespace table
- season: nil map table → nil (loading)
- season: empty map table → nil (loading)
- season: best timed from intimeInfo, untimed → 0, short from PGF keyword
- season: dungeon never run (GetSeasonBestForMap → nil) → best timed 0
- season: unknown mapID falls back to initials
- season: Apply with no panel still requests season data
- season: short names fall back to initials without PGF's keyword table

### test_expression.lua (22)

- expression: clauses in fixed order
- expression: empty user text → bare block
- expression: user text is parenthesized so its OR cannot leak
- expression: re-apply is idempotent and replaces the block
- expression: strip restores the user text exactly
- expression: no clauses → user text only (block removed)
- expression: comment-only user text treated as empty (no `and ( )`)
- expression: damaged block (begin without end) → error, text untouched
- expression: close marker without ')' → damaged
- expression: wrapped block, close marker deleted → damaged
- expression: deleting both close and ')' is refused (conservative)
- expression: unwrapped comment-only block strips ok without a close pair
- expression: strip keeps blank edge lines
- expression: clear keeps the user's blank edge lines
- expression: round trip keeps blank edge lines
- expression: user text with a trailing inline comment is refused, not wrapped
- expression: a -- inside a string literal or a whole-line comment is not an inline comment
- expression: an inline comment does not block Clear (nothing is wrapped)
- expression: the normalized form of an accepted merge never carries --
- expression: over 2000 chars → toolong
- expression: the block passes everything when the env hook did not run
- expression: without the hook, the user's own text still decides

### test_filters.lua (12)

- filters: clause opts honor enable flags and portal order
- filters: regions on with none selected for this portal filters on no region
- filters: every region of the portal ticked adds no region clause
- filters: playstyles on with some ticked filter on those, in the game's order
- filters: validation
- filters: set and region toggle write the live table
- filters: per-character defaults
- filters: ticking the last unticked option clears the set to Any
- filters: a stored all-ticked set is Any: no clause, and a tick selects that option alone
- filters: clearing empties this portal's regions and the playstyles
- filters: ApplySmartLevel sets the level from the season only when Smart is on
- filters: composition applies only while its box is on

### test_presets.lua (22)

- presets: save/load round-trip is a deep copy into the same table
- presets: list sorted, delete, bad names, missing
- presets: names are trimmed and saving overwrites
- presets: a preset missing keys loads over the current defaults
- presets: Smart travels with a preset; an older preset loads the default (on)
- presets: save, load, delete and refusals each write one [Preset] line
- presets: the selected preset survives a reload
- presets: Save and Load select; Delete of the selected one clears it
- presets: a selection whose preset is gone from the shared registry reads as none, and the read writes nothing
- presets: login drops a selection whose preset another character deleted
- presets: a preset saves and restores PGF's own Dungeons settings through the bridge
- presets: only the user's part of the advanced filter is stored, so a load never doubles the block
- presets: a damaged [pgfe] block leaves the advanced filter out of the preset, with one note
- presets: dungeon ticks are stored by challenge-mode id and follow a row move; a stale id ticks nothing
- presets: while an Apply holds the player's picks those are saved, and a load drops the snapshot
- presets: an older preset with no PGF part leaves PGF untouched and says so once
- presets: the PGF part never lands in the extension's filter options
- presets: PGF missing or changed saves and loads the extension's part with one note
- presets: off the Dungeons category the PGF part is skipped with one note
- presets: minimized on Dungeons, a load writes PGF's state for its next Init and does not Init now
- presets: in combat a load skips the PGF part with one note; a save still reads it
- presets: a PGF part survives a reload

### test_envinject.lua (14)

- envinject: the module publishes its namespace table
- envinject: keywords follow PGF's formula
- envinject: unknown spec / role / missing table → nil keywords, no error
- envinject: samespec / sameclassrole from env counts
- envinject: the spec is read through Compat when the deprecated globals are gone
- envinject: spec change is picked up without re-apply
- envinject: PLAYER_SPECIALIZATION_CHANGED refreshes for the player only
- envinject: regions injected only without PremadeRegions
- envinject: stood down → hook is a no-op
- envinject: the block's guard is off while Use the extension's filters is off
- envinject: the env hook's install result is stored
- envinject: a non-function PutPremadeRegionInfo leaves the hook off without raising
- envinject: a protected leader name injects no region
- envinject: a spec refresh logs the keywords once, and again only when they change

### test_blocklist.lua (18)

- blocklist: names normalize like the Regions module, with the player's realm by default
- blocklist: add, refuse a duplicate, remove; the list is account-wide with note and date
- blocklist: entries sort by name, case-insensitive
- blocklist: pgfe_blocked is set per result, with no re-apply, and only while hiding is on
- blocklist: the managed block carries `not pgfe_blocked`, last
- blocklist: a change asks PGF to filter the shown results again, never in combat
- blocklist: the search entry menu offers Block, then Unblock, for the listing's leader
- blocklist: no menu entry without a readable leader, or while stood down
- blocklist: a protected leader string (concat-unsafe) is never matched, menued or tooltipped
- blocklist: a blocked leader's tooltip says Blocked by PGFE, whether hiding is on or off
- blocklist: /pgfe block takes a name and a note; /pgfe unblock takes it off
- blocklist: /pgfe blocklist answers in chat when empty, else reports to the console
- blocklist page: a General tab with the switch, then the Blocked leaders list tab
- blocklist page: the General tab previews the tooltip line in the skin's bad color, the hook's own string
- blocklist page: the list tab adds, lists and removes leaders
- blocklist page: the list tab says when it is empty, and lists a long list sorted under its count
- blocklist page: Defaults restores the switch and keeps the list
- blocklist: diagnostics reports the list and both hooks

### test_regiontags.lua (16)

- regiontags: a search row gets the leader's colored region in front of its activity
- regiontags: a leader on the player's own realm, an unknown realm, an unsupported portal
- regiontags: the unknown realm's mark follows the skin, and keeps its bytes without the library
- regiontags: EU realms are tagged by language
- regiontags: an applicant gets their region in front of their name
- regiontags: a painter the client lacks is skipped, the other still installs
- regiontags: no tag while stood down, with the setting off, or with PremadeRegions loaded
- regiontags: the setting is a schema row, on by default
- regiontags: a name that is not a plain string gets no tag and raises nothing
- regiontags: every region bucket has a default color and a color row
- regiontags: the color rows pass the schema check
- regiontags: a changed color paints the next tag, and reset puts the default back
- regiontags: /pgfe set takes a color in 0-255
- regiontags: the Region tags tab shows each portal's tags and a picker per region
- regiontags: the Region tags tab's preview line ends in the unknown realm's mark, in the skin's color
- regiontags: a row paint reads the portal once and probes the name once

### test_bridge.lua (18)

- bridge: the module publishes its namespace table
- bridge: seams present
- bridge: missing seam is named, no error
- bridge: missing C.SPECIALIZATIONS is named
- bridge: Specializations/MapKeywords read through the bridge, nil-guarded
- bridge: missing Dialog.panels is named
- bridge: missing DungeonPanel.Dungeons is named
- bridge: missing DungeonPanel.Advanced.Expression.EditBox is named
- bridge: SetDungeons maps cmID → positional key, shuffled order
- bridge: non-dungeon category → no state
- bridge: missing dungeon state table is created on the active category
- bridge: expression read clears focus first; commit inits + triggers; search clicks
- bridge: commit with minimized dialog leaves PGF's live panel alone
- bridge: the dungeon panel is active only while maximized on Dungeons
- bridge: dialog shown and accessor
- bridge: env hook installs once, as a post-hook on PGF's own function
- bridge: env hook refuses when the seam is missing
- bridge: HookDialog wires SwitchToPanel and both scripts

### test_apply.lua (40)

- apply: the module publishes its namespace table
- apply: N=14 ticks AOF/RLP/BV/KR, writes block, triggers, searches
- apply: everything timed → refuses, nothing written
- apply: combat, wrong category, missing PGF seam, loading
- apply: invalid options refuse before anything is written
- apply: key targeting off leaves checkboxes alone; no search when not requested
- apply: keeps user text; clear restores it
- apply: a damaged managed block refuses Apply and Clear
- apply: user text ending in an inline -- comment refuses, writes nothing, prints why
- apply: /pgfe apply searches and prints; /pgfe clear prints
- apply: /pgfe apply prints the refusal with its argument
- apply: after Apply then /pgfe disable, PGF's evaluation passes groups again
- apply: PGF minimized → refuses Apply and Clear, nothing written or searched
- apply: the message counts the rows ticked, and says so when targeting is off
- apply: the targeting-off message prints no key range
- apply: with Smart on, Run sets the key level from the season bests first
- apply: refuses while Use the extension's filters is off, writing nothing
- apply: the filtersActive setting is a schema row, and its writes remove / rewrite the block
- apply: a MSG_COMBAT refusal writes an [Apply] refused line
- apply: a MSG_NO_PGF refusal writes an [Apply] refused line
- apply: a MSG_NOT_DUNGEONS refusal writes an [Apply] refused line
- apply: a MSG_MINIMIZED refusal writes an [Apply] refused line
- apply: a MSG_INACTIVE refusal writes an [Apply] refused line
- apply: a MSG_BAD_LEVEL refusal writes an [Apply] refused line
- apply: a MSG_BAD_AGE refusal writes an [Apply] refused line
- apply: a MSG_LOADING refusal writes an [Apply] refused line
- apply: a MSG_ALL_TIMED refusal writes an [Apply] refused line
- apply: a MSG_DAMAGED refusal writes an [Apply] refused line
- apply: a MSG_INLINE_COMMENT refusal writes an [Apply] refused line
- apply: a MSG_TOOLONG refusal writes an [Apply] refused line
- apply: a success writes the wrote and ok lines, and search only when searching
- apply: a targeting-off success says the dungeon rows were untouched
- apply: Clear refuses a wrapped block with its close marker deleted, and logs it
- apply: a Clear refused in combat says it cannot clear, not apply (PGE-44)
- apply: a Clear refusal and a Clear success each write one [Clear] line
- apply: a filtersActive toggle writes one [Apply] toggled line
- apply: Clear restores the dungeon ticks Apply replaced
- apply: the Clear tooltip says the checkboxes go back to how they were before Apply
- apply: a second Apply keeps the first snapshot, so Clear still restores the player's picks
- apply: a refused Apply takes no snapshot, and a Clear with none leaves the ticks alone

### test_panel.lua (52)

- panel: the module publishes its namespace table
- panel: anchored under PGF dialog, both edges
- panel: Create is idempotent
- panel: visible only for shown dialog on the dungeon category
- panel: hidden while PGF's dialog is minimized
- panel: created lazily, on the first UpdateVisibility that wants it
- panel: the dialog's SwitchToPanel is hooked at load
- panel: hidden when stood down, and the dialog hook is a no-op
- panel: the dialog hook body returns at once while stood down
- panel: the region dropdown lists this portal's regions
- panel: ticking a region writes it and keeps the menu open; the button sums up
- panel: a long selection is summed up as a count
- panel: unsupported portal shows the note instead of the region dropdown
- panel: the playstyle dropdown uses the game's names and writes the playstyles
- panel: a tick while stood down writes nothing
- panel: range field shows N-N for the current level
- panel: typing into the range field puts the range back
- panel: a level commits on Enter / focus loss, never per keystroke
- panel: the age box commits whole values and re-syncs a rejected one
- panel: readout highlights targeted dungeons, grays the rest
- panel: readout says loading until the season data arrives
- panel: an empty map table asks the server once, not every round trip
- panel: a populated map table still requests once
- panel: a rollover re-arms the request once, not once per event
- panel: one event after a rollover already sends the re-armed request
- panel: PLAYER_ENTERING_WORLD re-arms the request
- panel: the affix event recomputes Smart and leaves loading
- panel: a season event reads the season once and leaves a hidden readout for the next show
- panel: a stand-down hides a tooltip the panel showed
- panel: a stand-down leaves a tooltip owned outside the panel shown
- panel: the dialog hook install is recorded
- panel: checkboxes write their filter option
- panel: Refresh re-reads the filters into the widgets
- panel: Apply searches and prints; the range field follows
- panel: after an Apply the range field still follows the level
- panel: Apply does nothing while stood down
- panel: a missing PGF seam shows one line and disables Apply
- panel: collapse folds to the title bar and is remembered in the profile
- panel: a profile switch refreshes the attached panel's layout
- panel: preset Save as stores a named preset; Load refills the widgets
- panel: preset Delete removes the selected preset after confirming
- panel: the selected preset is still selected after a reload
- panel: Enter in the Save as box saves and closes the popup
- panel: a blank preset name is refused
- panel: each number box is anchored to the right of its own label
- panel: the expanded height fits every row
- panel: the collapse mark follows the stored collapsed state
- panel: collapsed shows only the skin's title band; no metal header copies are built
- panel: Apply leaves focus alone; Enter in the copy box focuses the search box
- panel: visibility logs on change only, and again after a stand-down
- panel: the flat dropdowns' pixel watch post-hooks no SetScale on PGF's dialog or PVEFrame
- panel: a changed docked scale re-lays the pixel edges once, and an unchanged one not at all

### test_panel_layout.lua (37)

- panel: the collapse mark is the strip's chevron icon, expanded up and collapsed down
- panel: the regions and playstyle dropdowns are 225 wide, right-aligned in one column
- panel: each menu opens with Any; Any is ticked with nothing ticked and clears
- panel: ticking every option stores Any and the button reads Any
- panel: a stored all-ticked set reads Any; a tick then selects that option alone
- panel: the readout is one row high, so the rows below keep the same pitch
- panel: a readout too wide for its row closes the gaps to one space
- panel: every checkbox has a tooltip, and its label hovers and clicks as the box
- panel: the Presets dropdown lists the presets, picks one, and an empty list picks nothing
- panel: the shared menu closes when the panel hides or collapses
- panel: every number box, button and the copy box and its label have a tooltip
- panel: each dropdown has a tooltip, and every multi-select entry has its own
- panel: Any sits above a divider in the library's menu, as in the client's
- panel: a menu row's tooltip stays quiet while stood down
- panel: without the library each dropdown and every menu entry keeps the client's tooltip
- panel: tooltips stay quiet while stood down
- panel: presets: one row, the dropdown up to three equal buttons right-aligned
- panel: Apply and Clear share one width, with extra space above their row
- panel: the copy box is right-aligned on the action row, its label before it, clear of Clear
- panel: Smart sits right of the level box; ticked, it locks the box and sets the level
- panel: the level box locked by Smart still shows its tooltip
- panel: Smart keeps the stored level until season data arrives, then follows it
- panel: with Smart off, season data leaves the level box alone
- panel: Smart writes nothing while stood down
- panel: the level row fits the body: label, box, Smart and its label
- panel: a fresh character sees the owner's default panel
- panel: the presets row has the same extra space above as below, buttons as tall as the dropdown
- panel: Composition is one dropdown; Any clears, both ticked stays both (not Any)
- panel: Use the extension's filters is the first row, on by default
- panel: unticking Use the extension's filters removes the block; ticking writes it back
- panel: presets never switch the extension on or off
- panel: the title is centered on the whole header
- panel: without the library the title and the arrow share Ka0s Default's band middle
- panel: the copy box and its label dim, disable and empty while key targeting is off
- panel: the panel's frame level is above PGF's dialog and its border
- panel: the title is the full addon name, and the copy box centers its range
- panel: a click on the header strip collapses and expands, like the arrow

### test_layers.lua (9)

- layers: one table names the strata and every level offset
- layers: the panel takes PGF's dialog strata by reading it, never a literal
- layers: alone in test mode the panel is HIGH, under the skin picker; docked it reads the host again
- layers: a host that cannot answer its strata leaves the panel inheriting it
- layers: the panel's level band (L, chrome L+1, widgets L+2)
- layers: a popup shown over the visible panel is lifted, and put back to what it was
- layers: with the panel not visible the popup keeps the client's strata
- layers: every PGFE popup spec restores on hide
- layers: no strata literal, no absolute level, no direct StaticPopup_Show

### test_settings_layout.lua (17)

- layout: every stored path, its type and its default are unchanged by item 020
- layout: the region-tag switch leads the Region tags tab, unheaded, beside its colors
- layout: the color pickers say what each code means; the tag text is unchanged
- layout: Reset region tag colors resets the twelve colors only, never the switch
- layout: the Filters tab holds the extension's switch and says where the filters are
- layout: the filters switch reads true on both surfaces
- layout: without EllesmereUI neither the Skin nor the Filters tab carries a PGF skin pointer
- layout: under EllesmereUI the Skin tab names a missing PGF skin, with its link right under it
- layout: the Filters pointer draws once, ends the Filters tab, and is no setting
- layout: the Filters pointer is a schema note row the page draws
- layout: the link box selects on focus and leaves the pooled editbox frame as it found it
- layout: under EllesmereUI the Skin tab names a disabled or loaded PGF skin, with no link
- layout: the General strip ends at Skin, and the skin advice follows the library's rows there
- layout: every region color's tooltip ends by naming the switch it needs
- layout: the header Defaults describes the reset in Reset all settings' own words
- layout: each portal's preview line takes the schema row gap, and each heading one top gap
- layout: under EllesmereUI the missing-skin line sits one row gap above its link box

### test_skinsetup.lua (23)

- skin seam: the owner is the folder name, and NS.Skin is its facade
- skin seam: the owner is registered at file load, before the profile store exists
- skin seam: the profile default is the client's default skin (skinning-§2, Skin:DefaultSkin)
- skin seam: without Skin:DefaultSkin the profile default is Ka0s Default (degraded paths)
- skin seam: the read answers Ka0s Default before the profile store exists
- skin seam: Core's window edge is handed the owner
- skin seam: the eight skin keys default to Ka0s Default, the picker unseen
- skin seam: every skin key is a skip-render schema row on the Skin tab
- skin seam: the skin row's values are every registered skin, in the library's order
- skin seam: /pgfe set refuses a skin that is not registered and applies one that is
- skin seam: /pgfe set reaches an exception, and only its own half
- skin seam: the Skin tab is the library's, last on the General page
- skin seam: one tab pick is one effective SetChoice, one repaint and no reload
- skin seam: the tab's Ignore fonts reaches the library and the profile, one repaint
- skin seam: the own condition names the folder, as EllesmereUI's list shows it
- skin seam: another addon's copy to every Ka0s addon repaints this one once
- skin seam: login applies the stored skin, exceptions and overrides
- skin seam: a profile switch applies the new profile's skin, panel built or not
- skin seam: Reset all settings puts the skin back on Ka0s Default and applies it
- skin seam: the degraded facade answers every name the live facade carries
- skin seam: the degraded FontFlags and HudFontSize answer as the library does unskinned
- skin seam: each host-copy skin token is the live library's Ka0s Default value
- skin seam: the descriptor reaches LibSharedMedia, so the panel preloads the faces it previews

### test_launcher_skin_entry.lua (1)

- launcher descriptor passes openSkinPicker, which runs the skin verb

### test_skin.lua (24)

- skin: under Ka0s Default the one panel is painted through the facade, every widget and label
- skin: the colors the panel writes under Ka0s Default are its exact pixels
- skin: the panel's tooltip lines are the skin's tooltip colors, Ka0s Default's white over gold
- skin: a switch repaints the one panel live, and back to Ka0s Default the same frame again
- skin: a skin pick never shows a hidden panel, and the panel reads the stored filters
- skin: a pick before the panel exists builds the one panel, painted
- skin: the panel's geometry: 24px check buttons on the rows' centers, flush under the dialog
- skin: collapsed, the panel is exactly the band and its edges, nothing below it, in every skin
- skin: the title-bar marks are one size and the click band stops at them in every skin
- skin: the title and the title-bar marks are centered on the band in every skin
- skin: a Refresh re-anchors the title-bar marks only when the band moved
- skin: the panel writes the skin's colors: locked boxes, the dimmed label, the readout
- skin: a pick after the panel is built rewrites the colors the panel reads from tokens
- skin: with Ignore settings panel on, the panel's labels and title still wear the skin
- skin: every panel dropdown is the library's, owned by this addon, with its menu and marks
- skin: a dropdown follows a live switch and stays under Ignore settings panel
- skin: without the library the dropdowns are the client's template and its art
- skin: while EllesmereUI paints the panel its own arrow is the only one
- skin: a tooltip's name and body keep Ka0s Default's pixels and take the roles in every other skin
- skin: the level and copy boxes wear the input role, like the Age box, in every skin
- skin: a skin with no input.text gives the boxes text.body
- skin: the title follows title.align on a switch
- skin: a pick while stood down builds nothing; the stand-up shows the same panel in the new skin
- skin: modules/Panel.lua and modules/PanelRows.lua type no color: no literal SetTextColor, tooltip color or markup

### test_titlebar.lua (13)

- title bar: every control on the filter panel's title band shows its tooltip, in every skin
- title bar: the tooltip opens above its control (PlaceAttached), not below
- title bar: a control's art rests in icon.tint and takes text.link on hover, in every skin
- title bar: Ka0s Default and Obsidian tell the rest and hover colors apart
- title bar: the collapse toggle shows no tooltip while the addon is stood down
- title bar: collapsed, the toggle says Expand; expanded again, Collapse
- title bar: the collapse toggle's chevron follows the state, down collapsed and up expanded
- title bar: the collapse toggle swaps its art through the mark's SetArt, so GetArt tells the truth
- title bar: on an older mark with no SetArt the chevron still swaps by its texture
- title bar: the marks are W.HeaderButtons', left to right collapse · settings, and no close
- title bar: the settings mark hides PGF's dialog, then opens this addon's settings
- title bar: without the library the collapse toggle still shows its tooltip above it
- title bar: the panel keeps its chevron and carries no stock minimize mark (ruling D1, B)

### test_tooltips.lua (10)

- tooltips: every option on the panel opens beside the panel (PlaceBeside), never at ANCHOR_RIGHT
- tooltips: a panel option's tooltip opens right of the panel, top level with the option, 2px out
- tooltips: with no room right of the panel the tooltip opens left of it, never over it
- tooltips: a menu entry's tooltip is owned by its row at ANCHOR_NONE, for the library to place
- tooltips: a menu entry's tooltip lands beside its menu through the library, right then left
- tooltips: without the Tooltip library a panel option's tooltip attaches above it, not at a corner
- tooltips: a panel option's tooltip is placed by the library's PlaceOr, as a body element of the panel
- tooltips: a panel option's leave hides the tooltip it owns
- tooltips: a panel option's leave leaves a tooltip another frame took alone
- tooltips: the panel's code carries no cursor anchor and no corner anchor

### test_menu_selected.lua (2)

- menu selected: the selected preset stands off a plain preset under every shipped skin
- menu selected: a ticked multi-select entry stands off an unticked one, and wears no value color

### test_skin_picker.lua (17)

- skin picker: skin.pickerSeen defaults to false, a skip-render row on the Skin tab
- skin picker: the spec names this owner, its seams, the General page's Skin tab, and the test-mode eye
- skin picker: it shows once at login on an unseen profile, scheduling nothing
- skin picker: a profile that has seen it shows nothing at login
- skin picker: in combat a start waits for PLAYER_REGEN_ENABLED on NS.addon, once
- skin picker: a held start is dropped by the stand-down
- skin picker: a dropped held start lets go of the combat edge, and the next one takes it again
- skin notice: held by combat, shown on the combat edge, scheduling nothing
- skin picker: never while the addon is switched off
- skin picker: a new profile and a reset profile show it again; a seen one does not
- skin picker: the player's close marks it seen; this addon's own hide does not
- skin picker: the stand-down takes it down unmarked
- skin picker: a profile that has seen it takes a shown picker down, unmarked
- skin tools: the Options instance acquires through the library's owner proxy
- skin tools: the Profiles page paints AceConfigDialog's tree for this owner
- skin tools: a host release is chained onto the skin's restore, both run
- skin tools: the debug console is painted for this owner

### test_skin_eui.lua (23)

- eui migration: with EllesmereUI, every profile but an explicit false moves to skin.source eui
- eui migration: without EllesmereUI every profile keeps the Ka0s source
- eui migration: EllesmereUI without its Blizzard Skin child is not present
- eui migration: the store is applied as migrated, and the step runs once
- eui: the folder is registered with EllesmereUI once, by the library
- eui: no addon file reads EllesmereUIDB or registers with EllesmereUI itself
- eui: once EllesmereUI paints the owner, the panel goes to its facade
- eui: an owner that was never on the eui source answers unpainted without building the status
- eui: leaving the eui source after a paint still reads as painted, until the reload
- eui: an owner on the eui source reads the status, so a closed gate still asks for the reload
- eui: before EllesmereUI paints, the eui source wears Ka0s Default through the library
- eui: no addon file reaches the library-internal __DrawsKey
- eui: the collapsed panel folds to EllesmereUI's 25px shell bar
- eui: the title-bar marks are the strip's art, never EllesmereUI's box or a worded PageButton
- eui accent: beside PGF's EllesmereUI skin every box gets the ring and the accent square
- eui accent: the ring follows the box's state on every refresh
- eui accent: a live EllesmereUI accent change recolors the square and the ring
- eui accent: without PGF's EllesmereUI skin loaded the boxes stay EllesmereUI's own
- eui accent: before EllesmereUI paints, or on another source, there is no ring
- eui accent: the square snaps to whole pixels with the box's parity
- eui diagnostics: the skin section names the key the library draws by, in every state
- eui diagnostics: the skin section reports the choice and the library's EllesmereUI gate
- friz migration: a stored Ka0s Friz Quadrata TT moves to Ka0s Ubuntu in every profile, Blizzard's Friz kept

### test_skin_outline.lua (10)

- outline: a fresh profile stores HUD text only, the library's default
- outline: a profile that stored All text keeps it, unmigrated (D-10)
- outline: the schema row offers the library's three modes, in its order
- outline: the write seam stores media.outline, and leaves it alone when it is nil
- outline: another addon's copy reaches the store through WriteChoice
- outline: the row's write applies the mode live
- outline: /pgfe set refuses a mode the library does not know
- outline: the stored mode is applied at load
- outline: a profile switch applies the incoming profile's mode, and back
- outline: without the skin engine the apply is a quiet no-op

### test_skin_verb.lua (6)

- skin verb: the row sits right after config, with the library's help words
- skin verb: /pgfe skin shows the picker on a profile that has closed it
- skin verb: NS.RunSkinVerb hands O.SkinVerb this addon's first-run spec
- skin verb: in combat every call prints the library's gray line and shows nothing
- skin verb: refused while the addon is disabled, and no picker shows
- skin verb: without LibKa0s the verb prints the library-absent line

### test_testmode.lua (27)

- test mode: /pgfe test shows the panel alone, centered on UIParent, and again puts it away
- test mode: /pgfe test on and off set it, and repeat calls change nothing
- test mode: the verb is refused while the addon is disabled
- test mode: the help lists the verb, right after skin
- test mode: the Master controls box is a session row whose write is the mode
- test mode: Reset all settings ends it; the fresh picker's preview, closed, leaves it off
- test mode: alone, Apply and Clear are disabled and their tooltips say why
- test mode: alone beside a minimized PGF dialog, the tooltips do not call the window closed
- test mode: alone, the panel shows the current filters
- test mode: opening PGF's dialog docks the panel normally, closing it shows it alone again
- test mode: alone, the panel takes the docked width, not the hidden dialog's template width
- test mode: alone, the panel takes the width it was last docked at
- test mode: UpdateVisibility's outcomes (docked, alone, hidden, docked width carried)
- test mode: alone, the panel takes the dialog's effective scale; docked again, its own
- test mode: alone, the header is the docked one: the plain title centered, the arrow, the band
- test mode: docking again restores the docked anchors, scale, title, header and buttons
- test mode: with PGF's dialog open it changes nothing on screen
- test mode: alone, the panel carries the test strip under its title band; docked, none; collapsed alone, the title says so
- test mode: the strip's right-click ends the mode through the one switch
- test mode: refused in combat, ended when combat starts, and nothing registered at rest
- test mode: the stand-down ends it and leaves the panel docked
- test mode: the launcher passes the Test mode pair, onto the verb's switch
- test mode: the picker's spec.preview is the test mode, entered and left through the seam
- test mode: /pgfe skin with the panel hidden turns it on, and every close puts it back
- test mode: with PGF's dialog open, /pgfe skin and its close change nothing
- test mode: the eye toggles it, and a mode the player turned on stays after the close
- test mode: nothing the mode draws names the player's real character or realm

### test_sample_names.lua (2)

- sample names: the guard sees a name literal and lets an English word through
- sample names: no Sample*/Mock* name literal lives outside tests/, libs/ and the frozen bundles

### test_reset.lua (10)

- reset: Reset all settings resets only the active profile
- reset: Reset all settings sweeps the debug console off
- reset: Reset all settings leaves the minimap button hidden
- reset: the General page's Defaults leaves the minimap button hidden
- reset: Reset all settings while disabled comes back enabled and running
- reset: Reset all settings is the library's RestoreAllDefaults, refreshing the panels once
- reset: the Reset all popup's accept runs the library's reset
- reset: a profile reset still logs its counted row line once
- reset: the popup's accept, opened from the settings, is refused in combat
- reset: /pgfe resetall's popup keeps the slash rule and resets in combat

### test_diagnostics.lua (6)

- diagnostics: dependencies reports the PGF seams as present
- diagnostics: dependencies reports every hook as installed
- diagnostics: a missing PGF seam is named
- diagnostics: the filters section prints a set's keys, not a table
- diagnostics: an empty filter set reads Any
- diagnostics: stood down, the feature events are declared but not registered

### test_glyphs.lua (3)

- glyphs: display strings use only characters every shipped skin face draws
- glyphs: the region labels a tag or the panel paints are glyph-safe
- glyphs: the realm lists' data mark is the only exemption the guard needs

### test_vendor_sync.lua (3)

- libs/LibKa0s is the LibKa0s release CLAUDE.md says this addon bundles
- tests/_kit is the test kit that shipped with that release
- the automated-test runner is recorded executable (100755)

### test_eol.lua (2)

- eol: every tracked file carries the terminator .gitattributes declares for it
- eol: .gitattributes is line-endings-§5's canonical body for this repo kind

### test_prose.lua (16)

- prose: no authored file carries a British spelling from localization-§5's published list
- prose: the gate carries localization-§5's two lists whole, and nothing of its own
- prose self-test: the carve-out suppresses the named generated folder, and only it
- prose self-test: a path the carve-out does not name is not covered by one that looks like it
- prose self-test: a carve-out that is not a set of path strings is a failure, not a silence
- prose self-test: a TOC's file lines are read as paths, and its directives and comments are not
- prose self-test: a .pkgmeta's ignore block is read, and the keys around it are not
- prose self-test: an ignore entry covers a path exactly, by folder, and by wildcard
- prose self-test: the carve-out admits a generated dump and refuses a file the TOC loads
- prose self-test: a waiver-file exclusion meets the same two refusals as the carve-out
- prose self-test: each list is refused on the matching rule its own scan uses
- prose self-test: the scan and the refusals read the added exclusions through one reader
- prose self-test: a narrowing is refused by what it suppresses, not by how it is written
- prose self-test: the disclosure names what each entry suppressed, and says when it is bounded
- prose self-test: the seed-research, test-sim and settings-rework bundles are skipped, docs/testing.md is not
- prose self-test: a malformed waived is a failure, not a silence

### test_layout_cap.lua (13)

- layoutcap: every authored file over the 1500-line cap is named in the census
- layoutcap: no census row outlives the breach it records
- layoutcap: every over-cap census row carries one of layout-§1's three terminal states
- layoutcap: the census and the exempt set agree about which paths were exempted
- layoutcap: an empty census is written as a result rather than left standing empty
- layoutcap self-test: the parser reads the census nested under the register, and stops there
- layoutcap self-test: a census outside its register, or at the wrong level, is not read
- layoutcap self-test: an over-cap file missing from the census is reported, and an exempt one is not
- layoutcap self-test: a census row that outlives its breach is reported
- layoutcap self-test: an over-cap row that names no terminal state is reported
- layoutcap self-test: the census and the exempt set are held to naming the same paths
- layoutcap self-test: a census that states nothing is told apart from one that states none
- layoutcap self-test: the exempt set takes folders as well as paths

### test_diagnostics_contract.lua (9)

- diagnostics contract: both forms run the report
- diagnostics contract: the debug word is matched in any case
- diagnostics contract: both markers carry the brand and the end counts the report
- diagnostics contract: the report appends after what the console already holds
- diagnostics contract: the report lands with logging off and turns it on for the session
- diagnostics contract: an addon that opts out lands the report and leaves logging off (skipped: this addon keeps the default (Kit.diagnostics.enablesLogging is not false), so its report turns logging on; the case above holds it)
- diagnostics contract: with logging already on, the report writes no second enable line
- diagnostics contract: both forms run while the addon is disabled
- diagnostics contract: no other name runs the report

### test_lizard_sighted.lua (8)

- lizard sighted: every hazard lizard loses a function over is neutralized
- lizard sighted: fields, strings, comments and look-alike names come through unchanged
- lizard sighted: a method definition is rewritten to its dot form with self
- lizard sighted: no line is added or removed, CRLF included
- lizard sighted: countFunctions counts the keyword, not strings, comments or longer names
- lizard sighted: listedCounts reads the per-file table, once per file
- lizard sighted: parity names every file whose counts differ, and only those
- lizard sighted: lizard lists every function of a hazard fixture once it is sanitized

### test_skin_values.lua (3)

- skin values: every host row carries its file, substring, why and a cause id or kit row category
- skin values: no typed value outside the kit's categories and the host's rows
- skin values: the check is falsifiable, a planted value of each shape is reported

### test_skin_switch.lua (58)

- skin switch: the check is falsifiable, a surface that redraws a literal is reported
- skin switch: the check is falsifiable, a bar whose texture never moves is reported
- skin switch: the window's bands and edge changes
- skin switch: the window's bands and edge changes with the Scope ignored
- skin switch: the title changes
- skin switch: the title changes with the Scope ignored
- skin switch: the collapse mark's chevron changes
- skin switch: the collapse mark's chevron changes with the Scope ignored
- skin switch: the settings mark changes
- skin switch: the settings mark changes with the Scope ignored
- skin switch: a check button changes
- skin switch: a check button changes with the Scope ignored
- skin switch: a row's label changes
- skin switch: a row's label changes with the Scope ignored
- skin switch: the locked level box changes
- skin switch: the locked level box changes with the Scope ignored
- skin switch: the open copy box changes
- skin switch: the open copy box changes with the Scope ignored
- skin switch: the copy label changes
- skin switch: the copy label changes with the Scope ignored
- skin switch: the dungeon readout changes
- skin switch: the dungeon readout changes with the Scope ignored
- skin switch: the unsupported-portal note changes
- skin switch: the unsupported-portal note changes with the Scope ignored
- skin switch: the unsupported-PGF note changes
- skin switch: the unsupported-PGF note changes with the Scope ignored
- skin switch: a dropdown's button changes
- skin switch: a dropdown's button changes with the Scope ignored
- skin switch: the Presets dropdown's button changes
- skin switch: the Presets dropdown's button changes with the Scope ignored
- skin switch: an action button changes
- skin switch: an action button changes with the Scope ignored
- skin switch: the age box changes
- skin switch: the age box changes with the Scope ignored
- skin switch: the Smart label changes
- skin switch: the Smart label changes with the Scope ignored
- skin switch: the 'minutes' label changes
- skin switch: the 'minutes' label changes with the Scope ignored
- skin switch: the playstyle dropdown's button changes
- skin switch: the playstyle dropdown's button changes with the Scope ignored
- skin switch: the composition dropdown's button changes
- skin switch: the composition dropdown's button changes with the Scope ignored
- skin switch: the Save button changes
- skin switch: the Save button changes with the Scope ignored
- skin switch: the Save as button changes
- skin switch: the Save as button changes with the Scope ignored
- skin switch: the Delete button changes
- skin switch: the Delete button changes with the Scope ignored
- skin switch: the Clear button changes
- skin switch: the Clear button changes with the Scope ignored
- skin switch: a panel tooltip's name and body changes
- skin switch: a panel tooltip's name and body changes with the Scope ignored
- skin switch: the Any row's tooltip changes
- skin switch: the Any row's tooltip changes with the Scope ignored
- skin switch: a menu entry's tooltip changes
- skin switch: a menu entry's tooltip changes with the Scope ignored
- skin switch: the unknown realm's tag on a Blizzard row changes
- skin switch: the unknown realm's tag on a Blizzard row changes with the Scope ignored

### test_client_globals.lua (3)

- client globals: no call of a global a client lacks
- client globals: every allowlist row has a reason and a finding to excuse
- client globals: the check is falsifiable, a planted bare call is flagged for both clients

### test_toc_paths.lua (2)

- toc paths: every core/modules/settings path a TOC comment names exists
- toc paths: the check is falsifiable, a planted stale path fails and a live one passes

## Totals

| Suite | Cases |
|-------|------:|
| test_harness.lua | 10 |
| test_surface_parity.lua | 13 |
| test_setup.lua | 22 |
| test_slash.lua | 10 |
| test_disabled.lua | 22 |
| test_regions.lua | 14 |
| test_targeting.lua | 9 |
| test_season.lua | 8 |
| test_expression.lua | 22 |
| test_filters.lua | 12 |
| test_presets.lua | 22 |
| test_envinject.lua | 14 |
| test_blocklist.lua | 18 |
| test_regiontags.lua | 16 |
| test_bridge.lua | 18 |
| test_apply.lua | 40 |
| test_panel.lua | 52 |
| test_panel_layout.lua | 37 |
| test_layers.lua | 9 |
| test_settings_layout.lua | 17 |
| test_skinsetup.lua | 23 |
| test_launcher_skin_entry.lua | 1 |
| test_skin.lua | 24 |
| test_titlebar.lua | 13 |
| test_tooltips.lua | 10 |
| test_menu_selected.lua | 2 |
| test_skin_picker.lua | 17 |
| test_skin_eui.lua | 23 |
| test_skin_outline.lua | 10 |
| test_skin_verb.lua | 6 |
| test_testmode.lua | 27 |
| test_sample_names.lua | 2 |
| test_reset.lua | 10 |
| test_diagnostics.lua | 6 |
| test_glyphs.lua | 3 |
| test_vendor_sync.lua | 3 |
| test_eol.lua | 2 |
| test_prose.lua | 16 |
| test_layout_cap.lua | 13 |
| test_diagnostics_contract.lua | 8 |
| test_lizard_sighted.lua | 8 |
| test_skin_values.lua | 3 |
| test_skin_switch.lua | 58 |
| test_client_globals.lua | 3 |
| test_toc_paths.lua | 2 |
| Skipped | 1 |
| **Total** | **678** |
egraded: a schema verb prints the library-absent line
- degraded: /at skin prints the library-absent line, through the Options stub's SkinVerb
- degraded: the library-absent line is keyed by its English text (localization-§2)
- degraded: /at help rows are plain, with no color escape
- degraded: DisabledLine is the live build's line, color escapes intact
- /at set stores a multi-word string value whole
- /at set takes a Frame strata choice and refuses Dialog (AT-9)
- /at set takes a Fill direction choice and refuses another (AT-4)
- /at set takes a Text position choice and refuses another, and clamps a Text offset (AT-2)
- /at set takes a Border offset inside its range and clamps one outside it (AT-3)
- degraded: /at profile prints the library-absent line and switches nothing

### test_slashgate.lua (10)

- /at enable and /at disable write the Enable row's OWN path, through the one seam
- /at disable echoes the stored value in the set shape, and /at enable undoes it
- the pair is never one-way: the dispatcher still answers while the addon is disabled
- enable and disable hold no state of their own
- every verb is either on the live list or refuses while disabled, and none is unclassified
- the refusal is the collection's one line, tagged, and not re-spelled here
- a refused `toggle` does not touch a single bar's enabled flag
- a refused `unlock` leaves the lock exactly where it was
- a refused `update` publishes nothing on the bus
- /at profile <name> switches while the addon is disabled

### test_slashprofile.lua (40)

- /at profile with no subcommand lists the profiles, then prints the sub-help
- /at profile current names the active profile
- /at profile list writes the profiles to the console, the current one marked
- /at profile list lands with logging off, leaves it off, and reveals the console
- /at profile list prints exactly one chat line, the pointer with the line count
- /at profile list routes its pointer through this addon's locale
- /at profile list without AceDB refuses in chat and writes nothing to the console
- degraded: /at profile list streams the profiles to chat with no pointer
- /at profile use switches the active profile
- /at profile use of an unknown name refuses it and creates nothing
- /at profile use reaches a profile named like a sub-verb
- /at profile use with no name prints usage and switches nothing
- /at profile new creates a profile carrying the defaults, not the old values
- /at profile new refuses a name that already exists and leaves it untouched
- /at profile new with no name prints usage
- /at profile copy pulls another profile's values into the current one
- /at profile copy with no name prints usage
- /at profile copy of a missing profile refuses before AceDB sees the name
- /at profile copy of the current profile refuses
- /at profile delete refuses to delete the profile in use
- /at profile delete removes a profile that is not in use
- /at profile delete of a missing profile says so and deletes nothing
- /at profile delete with no name prints usage
- /at profile reset restores the current profile's defaults in place
- /at profile reset logs one [Set] line from the reset handler, counting the rows it changed
- /at resetall logs one line in total, the same reset handler's
- /at profile new logs the switch line, then a (0 rows) reset line
- /at profile new adopts the new profile once, on the reset, not on the switch as well
- a profile copy logs one [Set] line naming both profiles
- /at profile copy reaches the copy handler, one line
- a profile switch keeps its [Profile] line and logs no [Set] line
- /at profile <word> that is neither a sub-verb nor a profile is refused and creates nothing
- /at profile <name> switches to an existing profile and the profile handler runs
- /at profile <name> keeps case and inner spaces, and strips one pair of quotes
- /at profile <name> in the wrong case is refused with a did-you-mean
- /at profile <current name> says so and switches nothing
- /at profile <name> refuses in combat and switches nothing
- /at profile sub-verbs are case-insensitive
- /at profile degrades gracefully when AceDB is unavailable
- a profile switch repaints the bar through OnProfileChanged

### test_perfcmds.lua (42)

- /at perf (bare) reports status and prints usage
- /at perf start starts a capture
- /at perf start resets the counters from the previous capture
- /at perf finish refuses when no run is active
- /at perf finish does not print the summary
- /at perf report still prints the summary on demand
- /at perf finish saves the record to the perf ring
- /at perf finish lifts a suspend left over from the capture
- /at perf report prints without stopping the capture
- /at perf routes output to the debug console, not chat
- /at perf report writes the JSON to the console, not to a copy window
- /at perf report emits parseable JSON carrying the schema stamp, as its LAST line
- /at perf with an unknown sub falls back to the usage block
- /at debug on|off still toggles logging with perf present
- perf is a top-level verb in the help index
- perf is registered in NS.COMMANDS, so the About page lists it too
- /at debug no longer swallows a perf argument
- /at perf start accepts an optional label, appended to the timestamp
- /at perf start without a label still stamps the capture
- /at perf start label reaches the saved record
- /at perf start records who and where the capture happened
- /at perf report prints the capture's context, not just the numbers
- /at perf measure a arms Experiment A
- /at perf measure b arms Experiment B and suspends
- /at perf measure refuses outside an experiment
- /at perf measure rejects an unknown window
- /at perf bare reports the armed window
- the perf usage block documents the measure workflow
- /at perf start opens the panel instead of listing the steps in chat
- /at perf cancel abandons the run and closes the panel
- /at perf show, hide and toggle drive the panel without touching the run
- /at perf (bare) opens the panel — it is the entry point to a run
- /at perf then clicking Start runs a whole run without another typed command
- a panel click reaches chat through this addon's print sink, like typing does
- the perf usage block documents show/hide/toggle
- /at perf cancel says so when there is nothing to cancel
- the perf usage block documents cancel
- /at perf start announces to the console with debug logging OFF
- /at perf no longer offers suspend or resume
- /at perf finish resumes before it saves, so a later error cannot strand the addon
- /at perf report opens the debug console when it is hidden
- /at perf report marks itself reviewed exactly once

### test_debughold.lua (16)

- the `test` verb is gone: it prints unknown command
- COMMANDS carries no `test` row, and the debug row names `hold <value> [secs]`
- /at debug hold with a word it does not know prints the usage and changes nothing
- bare /at debug hold prints the usage and holds nothing
- /at debug hold with a negative duration prints the usage and holds nothing
- /at debug hold refuses a duration above 60 s and below 0.5 s
- /at debug hold accepts both ends of the range
- /at debug hold announces a fractional duration as given, and holds for it
- /at debug hold refuses while every bar is disabled and says how to fix it
- /at debug hold paints the given value and arms the hold window
- /at debug hold with a value and no duration holds it for 5 seconds
- /at debug hold keeps the bar scale usable for a value below the 100k floor
- /at debug hold schedules the expiry it just announced
- re-locking the bars clears a live /at debug hold preview
- /at debug hold refuses while the addon is disabled: one line, no paint, no hold
- /at debug hold refuses while stood down for a perf capture, arms no timer

### test_sim.lua (40)

- sim: COMMANDS carries a sim row
- sim: the library session is bound and the seam wraps nothing
- sim: four scenarios, each a list of shield or heal-absorb steps with a wait
- sim: the step delay setting paces every step (SG-AT-1)
- sim: with no valid setting a step's wait is the gap to the next, the last waits the default
- sim: a bad word prints the usage and holds nothing
- sim: stop with nothing running says so
- sim: a start holds the bars, opens the stepper and plays the steps
- sim: the held shield is what the last step painted
- sim: a manual step paints one value and holds the run
- sim: stop ends the session and clears the hold
- sim: clearing the preview mid-sim (a lock toggle, a stand-down) ends the session
- sim: a debug hold mid-sim replaces the sim
- sim: stop with the bars unlocked gives them their placeholder back
- sim: a disabled addon refuses and holds nothing
- sim: a running perf capture refuses on the collection's perf line
- sim: a start in combat is refused
- sim: a start in an instance is refused
- sim: a start in a group is refused
- sim: the launcher's mode row follows the session
- sim box: Master controls draws a session-only Sim mode row beside Lock frame
- sim box: the box and the launcher take the one NS pair
- sim box: ticking does what /at sim does and stays ticked, unticking stops and closes
- sim box: the window open and idle reads ticked, closing it reads unticked
- sim box: a sim running with its window hidden reads ticked
- sim box: the untick with the window open and idle closes it
- sim box: the step window's show and hide refresh the open page
- sim box: the instance's ShowPanel is the library's own member
- sim box: every ShowPanel and HidePanel refreshes the page exactly once
- sim box: the row's write publishes no appearance pass
- sim box: a sim started or stopped elsewhere refreshes the open page
- sim box: Reset all settings stops a running sim and never starts one
- sim: combat starting mid-sim stops the session and releases the hold, locked or unlocked
- sim: a locked sim shows every enabled bar, whatever the visibility mode or the unit
- sim: each step fills the bar as live would: value over the player's max health, full past it
- sim: step labels name a share of health, never a number
- sim: a heal-absorb bar paints its own kind's track, never the shield
- sim: healabsorb plays a heal absorb on the heal-absorb bars and leaves the shield bars at 0
- sim: healabsorb refuses while every heal-absorb bar is off, and starts once one is on
- sim: each heal-absorb bar's Enable tooltip names /at sim start healabsorb

### test_sim_strip.lua (11)

- sim strip: every bar carries its own cyan strip, docked by the library, born hidden
- sim strip: docked on its own bar's drag handle (dock = "anchor", PS-AT)
- sim strip: on a locked bar it takes the hidden handle's slot on the top edge
- sim strip: while the drag handle shows, the strip stacks beyond it
- sim strip: it is as wide as its handle
- sim strip: near the screen's top it flips under the bar with its handle
- sim strip: a right-click on it opens this bar's settings while the handle shows, none locked
- sim strip: a sim shows it on every bar and every stop hides it
- sim strip: moving a bar places its handle and strip again
- sim strip: a build with no LibKa0s draws no strip and the sim still answers
- sim strip: each heal-absorb bar's strip names a heal absorb, each absorb bar's a shield

### test_sim_start_panel.lua (7)

- sim start panel: the window comes from the library's start, not the addon's prepare
- sim start panel: bare /at sim shows the window and starts nothing
- sim start panel: /at sim start <scenario> shows the window
- sim start panel: the window's picker Start and its Restart show the window
- sim start panel: the Master controls box and the launcher row show the window
- sim start panel: a host start through the session shows the window
- sim start panel: the scenario picker's selected row stands off the plain rows

### test_sample_names.lua (4)

- sample names: the guard reads the addon's own source and docs
- sample names: the guard flags a planted name and passes words and the prefixes alone
- sample names: no sample-name literal outside tests/, libs/ and the frozen bundles
- sample names: the unlocked preview and the sim draw no real name or realm (LibKa0s#138)

### test_widgets.lua (46)

- NS.AceGUI is stashed once by CreateOptionsPanel, not re-fetched per builder
- a bool row renders a CheckBox labeled from the schema
- a checkbox reads its initial state from the current setting
- clicking a checkbox writes through SetByPath
- a checkbox registers a refresher that re-reads after an external change
- every widget gets tooltip callbacks wired from the schema desc
- relativeWidth is applied when given, full width otherwise
- SessionCheckbox reads and writes the caller's get/set, never the DB
- SessionCheckbox registers a refresher so external state changes show up
- a number row renders a Slider carrying the schema's range and step
- a slider shows the current value
- a slider falls back to the row default when the stored value is not a number
- releasing a slider snaps the value to the row's step
- slider snapping is relative to the row's min, not to zero
- a media row falls back to a plain Dropdown when no picker can be built
- a media row draws the library's picker when that IS registered
- every media row asks for a Ka0sMedia_* picker, none for an LSM30_* widget
- the addon vendors and loads no AceGUI-3.0-SharedMediaWidgets
- a dropdown's list is alphabetically ordered by default
- a row with explicit `sorting` keeps that order instead of sorting
- a dropdown shows the current value and writes the chosen one
- a dropdown's refresher re-applies the list, so a grown LSM list appears
- a color row renders a ColorPicker seeded from the stored rgba
- a color picker substitutes 1s for a missing/corrupt stored color
- disabledIf grays a swatch out while its sibling toggle is on
- the refresher re-evaluates disabledIf, so the pair tracks on the same frame
- no shipped color row disables itself, under either class-color mode
- OnValueConfirmed commits the color immediately (cancel must not wait on the throttle)
- OnValueChanged throttles a drag to ONE timer and commits the latest value
- a drag that resumes after the timer fired arms a fresh one
- RenderField dispatches each schema type to its widget
- RenderField returns nil for an unrecognized type instead of erroring
- RenderField adds the widget to the parent it was given
- RenderSchema pairs widgets two-to-a-row inside full-width Flow groups
- RenderSchema gives each paired widget half the row
- a `solo` row is rendered alone on its own line
- `startsLine` flushes the pending line, so a declared pair can never be split
- RenderSchema emits a Heading for each schema group
- an afterGroup callback fires exactly once, after its group's last row
- General draws the canonical pairs and no per-unit enable toggle
- every tracked unit's enable row is stamped to Appearance and drawn nowhere on General
- visibility repaints for a target-only setup, not just for the player
- the Reset All popup does not claim success when the settings helpers are absent
- a pairWith partner is attached to the named row and is one-shot
- RenderSchema runs a layout pass at the end
- EnsureScroll is lazy, created once, and patched for an always-visible scrollbar

### test_realpages.lua (13)

- every schema page registered a real Blizzard subcategory at build time
- the Profiles page self-skips when AceDBOptions is unavailable
- the sidebar path is covered in combat, draws nothing and leaves the window open (options-ui-§2)
- first OnShow builds the Defaults button and renders the page
- the Defaults button restores just its own page
- a second OnShow rebuilds the panel body without stacking duplicate widgets
- the General page draws its groups as a tab strip, Master controls first, Skin last
- clicking Behavior swaps the rows and leaves the button pair on Master controls
- every unit's Appearance strip is its schema's groups, and each tab draws that group's rows
- a mirrored unit's every tab draws the hint and none of the appearance rows
- showing every page builds it without error
- the main page's About content renders on its first OnShow
- re-rendering the About page replaces its body rather than stacking a second copy

### test_skinsetup.lua (17)

- Skin seam: the owner is the folder name, and NS.Skin is its facade
- Skin seam: the read answers the client's default skin before the profile store exists
- Skin seam: the nine skin keys default to the client's default skin, as skip-render rows on General
- Skin seam: the skin row's values are every registered skin, in the library's order
- Skin seam: /at set refuses a skin that is not registered and applies one that is
- Skin seam: the Skin tab is General's last, and opens
- Skin seam: one tab pick is one effective SetChoice and one repaint
- Skin seam: the tab's Ignore fonts reaches the library and the profile, one repaint
- Skin seam: another addon's copy to every Ka0s addon repaints AbsorbTracker once
- Skin seam: a whole apply carries the stored exceptions and overrides with the skin
- Skin seam: the outline row offers the library's three modes, in its order
- Skin seam: the write seam stores media.outline, and leaves it alone when it is nil
- Skin seam: /at set skin.outline applies the mode live and refuses an unknown one
- Skin seam: /at set reaches an exception and an override, each only its own half
- Skin seam: a profile switch applies the new profile's skin, and back
- Skin seam: a profile switch applies the new profile's Font outline, and back
- Skin seam: every bar's drag strip is built with this owner, so a switch repaints it

### test_skin_hud.lua (20)

- every unit's three skin companions default on (X3)
- the companions are composed schema rows, bools defaulting on, on the tab of the pick
- the background texture and the border thickness follow the companions too (D3, D4)
- a companion on draws the skin's token; off, the stored pick
- Ignore fonts keeps the value text on the stored face, over the skin and a font override
- the getters fetch the skin's media through LibSharedMedia
- a mirrored bar follows the player's companion, an unlinked one its own
- Copy from Player copies the companions
- the appearance pass draws the skin's border thickness and inset
- the background's bgFile and the border's edgeFile follow the skin on their own
- a skin switch repaints every bar
- v6 puts every stored companion back on, keeps the picks and the colors
- v6 runs once: a pick made after it is kept
- every bar's Font flags default to From skin, offered first
- From skin draws the Font outline's flags; a picked flag draws as picked
- the Font outline's change repaints the bars' flags live
- v7 moves a stored OUTLINE onto From skin and keeps a flag the player changed
- v7 runs once: an OUTLINE picked after it is kept
- the skin's face draws at the skin's HUD size; the stored size never moves
- a mirrored bar follows the player's Use the skin's font for its size

### test_skin_flip.lua (28)

- every unit's color and shadow companions are bool rows defaulting on, in both places
- no swatch carries disabledIf, Font shadow is governed by its companion, and a class color has no companion
- the picks' defaults moved to the Ka0s picks, in both places
- the border family puts the thickness on the skin through the composer
- Ka0s Default keeps this addon's pixels: fill, background, border, text, no shadow
- a skin switch changes every flipped surface
- a skin that says no shadow draws none, whatever the stored row says
- a companion off draws the stored color and shadow
- a class color comes first, whatever the companion says
- Ignore fonts: the stored fontShadow stands
- the shadow lands on a font object where the client has CreateFont
- a glossy skin glosses the fill; Ka0s Default and the player's own texture do not
- the gloss layer is built on the fill, in the one white look
- with no library the facade draws no gloss, and HudFont still gives the text its face
- with no library the stored border stands, and the shipped None draws no edge
- the step: every listed key follows, every stored pick and color is byte-identical
- the step names no size, class toggle, Scope key or color
- a second run writes nothing, and a companion turned off afterwards stays off
- General's Defaults keeps the record, so the next migration leaves a turned-off companion off
- past the stamp the runner still moves an active profile with no record
- a failed ladder step stops the run before the step onto the skin
- the step creates the record's table on a raw profile with none
- the step is the same write with the library absent
- the ladder walks every stored profile, and a profile change runs the step
- an untouched bar draws no edge and keeps its inset under Ka0s Default
- a skin's None defers to the player's stored style and size, companion on
- a real style in a skin wins over the player's, and the companion off gives it back
- v9 moves a stored old default to None, once, and leaves a pick and a companion off

### test_color_ladder.lua (7)

- an unresolved class falls to the skin while its companion is on (locked, no target)
- an unresolved class with its companion off still draws the stored swatch
- the unlocked preview shows the player's class on a target bar with no target
- the sim is a preview too: it shows the player's class while the target is absent
- a target that exists is never replaced by the stand-in
- a class that resolves wins over the skin, alpha kept from the swatch
- a target swap recolors the target bar

### test_skin_picker.lua (21)

- Skin picker: the spec names this owner, its seams, General's Skin tab, and the unlock eye
- Skin picker: an unseen profile shows it; a seen one does not
- Skin picker: it shows at login, from addon:OnEnable
- Skin picker: in combat a start waits for PLAYER_REGEN_ENABLED, once
- Skin picker: a held start is dropped by HideSkinPicker
- Skin picker: never while the addon is switched off
- Skin picker: a new profile and a reset profile show it again
- Skin picker: the title is Choose a skin, the name line names this addon, and the eye shows
- Skin picker: the player's close marks it seen; this addon's own hide does not
- Skin picker: a profile that has seen it takes a shown picker down, unmarked
- Skin picker: the stand-down takes the picker down, unseen
- Skin picker: a pick previews, unsaved; Apply saves it and marks the picker seen
- Skin picker: the close control puts the old skin back, saves nothing, and marks it seen
- Skin picker: a new profile closed with no choice keeps the client's default skin, worn and stored
- Skin picker: the gear saves the pick and opens General on its Skin tab
- Skin verb: the row sits right after config, with the library's help words
- Skin verb: /at skin shows the picker on a profile that has closed it
- Skin verb: in combat every call prints the library's gray line and shows nothing
- Skin verb: refused while the addon is disabled, and no picker shows
- Skin verb: without the library's picker the verb prints the library-absent line
- General's Defaults keeps skin.pickerSeen, so the first-run picker does not come back

### test_skin_picker_preview.lua (16)

- Skin preview: the spec hands the picker spec.preview in unlock mode, and no onPreview
- Skin preview: isActive and isShown read the stored lock, as the launcher's isLocked does
- Skin preview: enter and exit run the /at unlock and /at lock verbs' own handlers
- Skin preview: opened with the bars locked, the picker unlocks them and shows a lit eye
- Skin preview: the eye toggles the lock, off and on
- Skin preview: the close control locks the bars it unlocked
- Skin preview: Apply locks the bars it unlocked
- Skin preview: Escape locks the bars it unlocked
- Skin preview: the library's HideSkinPicker locks the bars it unlocked
- Skin preview: the gear locks the bars it unlocked
- Skin preview: this addon's own close (stand-down, reset) moves no lock
- Skin preview: a profile switch puts back the lock of the profile the picker opened on
- Skin preview: a mode that was on and the eye turned off is on again after the close
- Skin preview: bars already unlocked are left alone, open and close
- Skin preview: in combat the eye's unlock is refused and the close undoes nothing
- Skin preview: this addon's own close in combat parks no lock move for after combat

### test_skin_tools.lua (7)

- the chrome block's four widgets are painted for this owner, even off the raw AceGUI
- under the default Scope (Ignore settings panel) the chrome block stays stock
- NS.SkinPaintAceTree paints every widget under a container
- the Profiles page paints AceConfigDialog's tree after each Open
- the debug console and its copy window are painted for this owner
- no window this addon opens draws a line under its title (R4-SEP)
- the perf panel is painted for this owner

### test_skin_notice.lua (4)

- Skin notice: refused for combat, it waits on one PLAYER_REGEN_ENABLED target and arms no timer
- Skin notice: a stand-down in combat drops the waiting target, and its handler writes nothing
- Skin notice: a profile that has seen the picker still keeps the notice's combat wait
- Skin notice: out of combat it is claimed once

### test_glyphs.lua (1)

- glyphs: display strings use only characters every shipped skin face draws

### test_docs.lua (6)

- README.md carries no angle-bracket argument placeholders
- README.md carries ## Reporting a bug with the standard's text, placed and pointed at
- README.md carries no numbered list
- every Tier 2 documentation-map row agrees with docs/
- every deviation id the register cites is assigned by a bundle in docs/audits/
- docs/smoke-tests.md carries a non-English-client section

### test_prose.lua (16)

- prose: no authored file carries a British spelling from localization-§5's published list
- prose: the gate carries localization-§5's two lists whole, and nothing of its own
- prose self-test: the carve-out suppresses the named generated folder, and only it
- prose self-test: a path the carve-out does not name is not covered by one that looks like it
- prose self-test: a carve-out that is not a set of path strings is a failure, not a silence
- prose self-test: a TOC's file lines are read as paths, and its directives and comments are not
- prose self-test: a .pkgmeta's ignore block is read, and the keys around it are not
- prose self-test: an ignore entry covers a path exactly, by folder, and by wildcard
- prose self-test: the carve-out admits a generated dump and refuses a file the TOC loads
- prose self-test: a waiver-file exclusion meets the same two refusals as the carve-out
- prose self-test: each list is refused on the matching rule its own scan uses
- prose self-test: the scan and the refusals read the added exclusions through one reader
- prose self-test: a narrowing is refused by what it suppresses, not by how it is written
- prose self-test: the disclosure names what each entry suppressed, and says when it is bounded
- prose self-test: the seed-research, test-sim and settings-rework bundles are skipped, docs/testing.md is not
- prose self-test: a malformed waived is a failure, not a silence

### test_ltrap.lua (8)

- the source matcher tells the three `L =` spellings apart
- no LibKa0s descriptor in this addon is handed the key-returning locale table
- locales/enUS.lua really does answer every key, so the check above guards something
- LibKa0s-Core tripwire: Core ships no STRINGS and reads no descriptor L
- LibKa0s-Options tripwire: Options reads no descriptor L
- vendored DebugLog resolves a fallback-only override to its own strings
- vendored Slash resolves a fallback-only override to its own strings
- vendored Perf resolves a fallback-only override to its own strings

### test_surface_parity.lua (14)

- parity: the Core stub publishes everything core/CoreSetup.lua publishes live
- parity: the DebugLog stub carries the whole live surface
- parity: the Options stub carries every helper the degraded build can reach
- parity: the Slash stub carries every dispatcher member the addon calls
- parity: the Launcher stub carries the whole live surface
- parity: the Bus stub carries the library's whole surface
- parity: the Schema stub carries the library's lib-level surface
- parity: the Schema stub's instance carries every member of a live instance
- parity: the Perf stub carries every Perf member the addon reaches
- parity: the Lifecycle stub carries the whole live surface
- parity: the Widgets stub carries every Widgets member the addon reaches
- parity: the Sim stub carries every Sim member the addon reaches
- parity: the degraded Skin facade answers every name the live facade carries
- parity: the Skin seam publishes the same NS members on both paths

### test_vendor_sync.lua (3)

- libs/LibKa0s is the LibKa0s release CLAUDE.md says this addon bundles
- tests/_kit is the test kit that shipped with that release
- the automated-test runner is recorded executable (100755)

### test_lintconfig.lua (4)

- lintconfig: .luacheckrc sets no top-level ignore
- lintconfig: .luacheckrc switches no warning class off wholesale
- lintconfig: every files[...] ignore is narrowed to a file or a name
- lintconfig: no source file carries a bare inline luacheck ignore

### test_events.lua (6)

- events: the session rejected list exists and starts empty
- events: one unknown lifecycle name costs only itself, and is listed once
- events: one unknown unit event on the per-unit frame costs only itself
- events: a name IsEventValid refuses never reaches the target
- events: /at debug events lists the rejected names, and 'none' once they are gone
- events: OnEnable while in combat on an unlocked profile re-locks

### test_disabled.lua (23)

- disabled 1: the enabled addon registers something to stand down from
- disabled 3: writing the enable path leaves NOTHING registered
- disabled 4: no timer, ticker or OnUpdate is left armed
- disabled 5: every frame that was on screen is hidden, and stays hidden
- disabled 6: firing every baseline event writes nothing, says nothing, shows nothing
- disabled 6: every baseline event's handler is still reachable, so the silence is earned
- disabled 6: a skin switch and the sim window's OnShow while down write, say and show nothing
- disabled 7: every reserved verb answers, and only a feature verb refuses
- disabled 7: a refused feature verb reaches no write seam
- disabled 7: `debug` stays live, and its `hold` sub-verb refuses on its own gate
- disabled 7: under the perf hold alone `debug hold` answers the collection's perf line
- disabled 7: under the perf hold alone a feature verb answers the perf line and writes nothing
- disabled 7: both diagnostics forms reach RunDiagnostics, each once, with no refusal
- disabled 8: the left click opens the panel; the menu grays Locked and still re-enables
- disabled 9: re-enabling restores the registration set, from the settings as they are NOW
- disabled 9: the bus subscriptions come back as the same five pairs, and each still reaches its consumer once
- disabled 9: /at enable mid-combat on an unlocked profile re-locks and prints once
- disabled 10: releasing one hold does not stand up an addon the other still holds down
- disabled 10: the perf hold is session-only and the disabled hold is the stored path
- bus: a registration made while stood down is recorded, and not live until the stand-up
- bus: a subscription its owner dropped is not brought back by a stand-up
- bus: the stand-down and stand-up counts are the record's, and the latch drives both
- lifecycle stub: PrintHolds names the addon and its holds as one space-joined line

### test_diagnostics.lua (14)

- diagnostics: the row sits straight after debug and its text is routed through NS.L
- diagnostics: the report carries every DX-AT section, and none of them fails
- diagnostics: a changed setting prints as path = value (default), and the always rows print
- diagnostics: a secret absorb prints as <secret> and costs no section
- diagnostics: stood down, the released runtime state says so rather than printing empty
- diagnostics: the sections change nothing, and the run only turns logging on
- diagnostics: the media rung is read off LSM, never off the path the getter answered
- diagnostics: the [UI] section reports the Appearance page's Unit picker
- diagnostics: the session's rejected events are folded into the report
- diagnostics: a raising section costs exactly one line and the rest still print
- diagnostics: an over-cap report ends in the truncated line, then the end marker
- diagnostics: the chat line is ours to localize and names the line count
- diagnostics: with the library absent both forms print the one absent line
- diagnostics: the sim section reports idle, and a running scenario with its step and hold

### test_debugcoverage.lua (23)

- coverage: a stand-down and a stand-up are the library's one [Lifecycle] line each, naming the holds
- coverage: a hold that fires no edge writes no [Lifecycle] line
- coverage: the stand-down line says whether it dropped a queued repaint
- coverage: [World] names the loading screen's kind: login, reload or zone change
- coverage: entering combat unlocked says the bars were re-locked
- quiet: the absorb read's secret edge is one line each way, however many events
- coverage: the console's Clear re-arms the absorb read's secret edge
- coverage: the console's Clear re-arms the bar visibility line
- quiet: the repaint throttle, the swap and max-health events and the ladder log nothing unchanged
- coverage: a /at debug hold logs when it holds live repaints and when it lets them go
- coverage: an in-combat unlock refusal names the guard
- coverage: a verb the disabled gate refuses is the library's one [Cmd] line; help is not a refusal
- coverage: the dispatcher's other refusals land as the library's [Cmd] lines
- coverage: with logging off, a refusal writes nothing to the console
- coverage: /at debug hold names which guard refused it, once
- coverage: [Init] names missing libraries and a stood-down addon, and nothing on a clean one
- coverage: the real MissingLibraries answers an array the ui section and [Init] share
- coverage: a refused event name is one [Events] line, however many syncs refuse it
- coverage: the console's Clear re-arms the refused-event gate
- coverage: with logging off, a refused event spends nothing
- coverage: a unit panel that raises on every render is one [Cfg] line per distinct error
- coverage: the console's Clear re-arms the unit panel's render-error gate
- coverage: a Defaults click refused in combat is the library's one [Cfg] line per combat

### test_diagnostics_contract.lua (9)

- diagnostics contract: both forms run the report
- diagnostics contract: the debug word is matched in any case
- diagnostics contract: both markers carry the brand and the end counts the report
- diagnostics contract: the report appends after what the console already holds
- diagnostics contract: the report lands with logging off and turns it on for the session
- diagnostics contract: an addon that opts out lands the report and leaves logging off (skipped: this addon keeps the default (Kit.diagnostics.enablesLogging is not false), so its report turns logging on; the case above holds it)
- diagnostics contract: with logging already on, the report writes no second enable line
- diagnostics contract: both forms run while the addon is disabled
- diagnostics contract: no other name runs the report

### test_eol.lua (2)

- eol: every tracked file carries the terminator .gitattributes declares for it
- eol: .gitattributes is line-endings-§5's canonical body for this repo kind

### test_layout_cap.lua (13)

- layoutcap: every authored file over the 1500-line cap is named in the census
- layoutcap: no census row outlives the breach it records
- layoutcap: every over-cap census row carries one of layout-§1's three terminal states
- layoutcap: the census and the exempt set agree about which paths were exempted
- layoutcap: an empty census is written as a result rather than left standing empty
- layoutcap self-test: the parser reads the census nested under the register, and stops there
- layoutcap self-test: a census outside its register, or at the wrong level, is not read
- layoutcap self-test: an over-cap file missing from the census is reported, and an exempt one is not
- layoutcap self-test: a census row that outlives its breach is reported
- layoutcap self-test: an over-cap row that names no terminal state is reported
- layoutcap self-test: the census and the exempt set are held to naming the same paths
- layoutcap self-test: a census that states nothing is told apart from one that states none
- layoutcap self-test: the exempt set takes folders as well as paths

### test_lizard_sighted.lua (8)

- lizard sighted: every hazard lizard loses a function over is neutralized
- lizard sighted: fields, strings, comments and look-alike names come through unchanged
- lizard sighted: a method definition is rewritten to its dot form with self
- lizard sighted: no line is added or removed, CRLF included
- lizard sighted: countFunctions counts the keyword, not strings, comments or longer names
- lizard sighted: listedCounts reads the per-file table, once per file
- lizard sighted: parity names every file whose counts differ, and only those
- lizard sighted: lizard lists every function of a hazard fixture once it is sanitized

### test_skin_values.lua (3)

- skin values: every host row carries its file, substring, why and a cause id or kit row category
- skin values: no typed value outside the kit's categories and the host's rows
- skin values: the check is falsifiable, a planted value of each shape is reported

### test_skin_switch.lua (18)

- skin switch: the check is falsifiable, a surface that redraws a literal is reported
- skin switch: the check is falsifiable, a bar whose texture never moves is reported
- skin switch: a bar's fill changes
- skin switch: a bar's background changes
- skin switch: a bar's border changes
- skin switch: a bar's value text changes
- skin switch: a bar's drag strip changes
- skin switch: a bar's drag strip changes with the Scope ignored
- skin switch: a bar's sim strip changes
- skin switch: a bar's sim strip changes with the Scope ignored
- skin switch: the debug console changes
- skin switch: the debug console changes with the Scope ignored
- skin switch: the perf panel changes
- skin switch: the perf panel changes with the Scope ignored
- skin switch: the sim step panel changes
- skin switch: the sim step panel changes with the Scope ignored
- skin switch: the skin picker changes
- skin switch: the skin picker changes with the Scope ignored

### test_client_globals.lua (3)

- client globals: no call of a global a client lacks
- client globals: every allowlist row has a reason and a finding to excuse
- client globals: the check is falsifiable, a planted bare call is flagged for both clients

### test_toc_paths.lua (2)

- toc paths: every core/modules/settings path a TOC comment names exists
- toc paths: the check is falsifiable, a planted stale path fails and a live one passes

## Totals

| Suite | Cases |
|-------|------:|
| test_loadorder.lua | 15 |
| test_schema.lua | 62 |
| test_layoutguard.lua | 1 |
| test_database.lua | 40 |
| test_profiledefaults.lua | 9 |
| test_units.lua | 20 |
| test_envsetup.lua | 7 |
| test_coresetup.lua | 8 |
| test_mediasetup.lua | 10 |
| test_debuglog.lua | 14 |
| test_slash.lua | 22 |
| test_timer.lua | 13 |
| test_perf.lua | 33 |
| test_visibility.lua | 27 |
| test_bus.lua | 12 |
| test_data.lua | 32 |
| test_display.lua | 67 |
| test_draghandle.lua | 54 |
| test_layers.lua | 17 |
| test_border_offset.lua | 9 |
| test_fill_direction.lua | 6 |
| test_bar_max.lua | 14 |
| test_text_position.lua | 12 |
| test_helpers.lua | 44 |
| test_panelpages.lua | 29 |
| test_panelmirror.lua | 10 |
| test_profilepanel.lua | 5 |
| test_positionrows.lua | 13 |
| test_attach.lua | 14 |
| test_launcher.lua | 34 |
| test_launcher_skin_entry.lua | 1 |
| test_optionssetup.lua | 23 |
| test_slashcmds.lua | 61 |
| test_slashgate.lua | 10 |
| test_slashprofile.lua | 40 |
| test_perfcmds.lua | 42 |
| test_debughold.lua | 16 |
| test_sim.lua | 40 |
| test_sim_strip.lua | 11 |
| test_sim_start_panel.lua | 7 |
| test_sample_names.lua | 4 |
| test_widgets.lua | 46 |
| test_realpages.lua | 13 |
| test_skinsetup.lua | 17 |
| test_skin_hud.lua | 20 |
| test_skin_flip.lua | 28 |
| test_color_ladder.lua | 7 |
| test_skin_picker.lua | 21 |
| test_skin_picker_preview.lua | 16 |
| test_skin_tools.lua | 7 |
| test_skin_notice.lua | 4 |
| test_glyphs.lua | 1 |
| test_docs.lua | 6 |
| test_prose.lua | 16 |
| test_ltrap.lua | 8 |
| test_surface_parity.lua | 14 |
| test_vendor_sync.lua | 3 |
| test_lintconfig.lua | 4 |
| test_events.lua | 6 |
| test_disabled.lua | 23 |
| test_diagnostics.lua | 14 |
| test_debugcoverage.lua | 23 |
| test_diagnostics_contract.lua | 8 |
| test_eol.lua | 2 |
| test_layout_cap.lua | 13 |
| test_lizard_sighted.lua | 8 |
| test_skin_values.lua | 3 |
| test_skin_switch.lua | 18 |
| test_client_globals.lua | 3 |
| test_toc_paths.lua | 2 |
| Skipped | 1 |
| **Total** | **1262** |
