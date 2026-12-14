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

### test_presets.lua (23)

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
- presets: on the panel alone in test mode, a preset saves and loads PGF's Dungeons part when the closed dialog was last on Dungeons, and says so once when it never was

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

### test_blocklist.lua (19)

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
- blocklist: a non-ASCII leader blocked from the menu is matched on every listing they lead and listed under their own spelling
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
| test_presets.lua | 23 |
| test_envinject.lua | 14 |
| test_blocklist.lua | 19 |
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
| **Total** | **680** |
 (U17)
- Probe: clear forgets the last spellbook answers, so the next change records a baseline
- Probe: the spellbook signature walks every Spell Lock rank in P.SPELL_LOCK
- Probe: a fired after-cast read drops its handle, so the list stays bounded
- Probe: combat start records the tracked kick's cooldown secrecy (U20)
- Probe: past the cap the oldest entry that is not a start goes, and is counted
- Probe: a long string is cut, and a table or function is stored as its type
- Probe: a handler that raises is recorded as an error entry, never thrown
- Probe: nothing is recorded while a simulation runs, and the start refuses during one
- Probe: Retail records the same start entry, stamped retail

### test_client_shape.lua (9)

- Client shape: the TOC carries the Retail and WoW Forever numbers and no load-gating line
- Client shape: the Forever number arms the kit's missing-globals scan for both clients
- Client shape: the README names both clients in its H1, its WoW badge and its closing clients sentence
- Client shape: the CLAUDE.md gate, DEPENDENCIES.md and docs/testing.md name both suite runs
- Client shape: docs/testing.md names the hybrid default instance as a known limitation (KC-REV-2)
- Client shape: docs/forever-quirks.md carries the vendored Forever catalog, then its own section
- Client shape: the ARCHITECTURE per-client table names every declared feature
- Client shape: each per-client feature's answer is the running client's
- Client shape: docs/smoke-tests.md names each theme's client and carries the WoW Forever theme

### test_sim_marker.lua (24)

- sim marker: modules/SimStrip.lua loads straight after modules/SimScenario.lua, before Diagnostics
- sim marker: the strip's line is in the locale
- sim marker: idle, no strip is built and no bus target is held
- sim marker: a start shows a cyan strip docked on each enabled grid's top edge, parented to it
- sim marker: with the label above the grid, the grid's strip stacks clear of the label
- sim marker: with a 200 px label font the grid's strip stacks clear of the label's text, not its holder
- sim marker: with no label above the grid, an anchored cast bar under the grid bounds the block below
- sim marker: with the label above a cast bar anchored above the grid, the block reaches that label
- sim marker: with the label on a cast bar above the grid but not above the bar, the bar bounds the block
- sim marker: a cast bar anchored to its grid carries no strip of its own
- sim marker: a free cast bar carries its own strip, docked on it and parented to it
- sim marker: a CONFIG_CHANGED mid-session re-docks: a bar set free gains its strip
- sim marker: a grid hidden between casts hides its strip with it, and the panel stays
- sim marker: a disabled unit's grid carries no shown strip
- sim marker: the strip's level is the library's (display + 5): no HUD.MARKER slot
- sim marker: a stop hides every strip and releases the bus
- sim marker: without the library's strip, no error, and the panel marks the session
- sim marker: a start opens the step panel with no close mark
- sim marker: Escape does not take the panel down while a session runs
- sim marker: the panel stays up across the session's steps
- sim marker: a stop gives the idle panel its close mark back
- sim marker: a stop puts the panel back on UISpecialFrames, once
- sim marker: the pin is the library's, d.panel.close = "session" (Sim minor 8)
- sim marker: PS-KC: a layout pass mid-session places the drag strip's stack, though it is hidden

### test_sim_checkbox.lua (13)

- Sim mode is a session-only Master controls row at state.sim, beside Lock frame
- the launcher and the box share NS.IsSimMode / NS.ToggleSim, the acts of `/kcd sim`
- ticking runs the bare `/kcd sim` verb, unticking runs `/kcd sim stop`
- the box reads the live sim: unticked idle, ticked while a scenario plays, unticked after
- a sim that starts or stops elsewhere repaints the open panel (RefreshScalars)
- R7-SIM: an open, idle sim window reads ticked, and closing it unticks the box
- R7-SIM: ticking opens the sim window and the box stays ticked
- R7-SIM: a sim running with its window hidden reads ticked
- R7-SIM: unticking a running sim stops it and hides its window
- R7-SIM: the sim window's OnShow and OnHide repaint the open settings page
- R7-SIM: the repaint rides the library's panel.onShown, not a host hook on the frame
- R7-SIM: the launcher's Sim mode entry reads the same rule
- Reset all settings stops a running sim and never starts an idle one

### test_sim_start_panel.lua (9)

- sim start panel: `/kcd sim start <scenario>` starts and shows the pinned step panel
- sim start panel: the panel is asked once per start, by the library alone
- sim start panel: the bare `/kcd sim` shows the panel and starts nothing
- sim start panel: a typed start after the player closed the panel shows it again
- sim start panel: a Restart after the panel was hidden mid-run shows it again
- sim start panel: the panel's Start starts with the panel up and pinned
- sim start panel: the Master controls Sim mode box opens the panel, and its Start runs pinned
- sim start panel: the launcher's Sim mode entry (NS.ToggleSim) opens the panel
- sim start panel: a refused start (the grids unlocked) shows no panel

### test_sim_panel_header.lua (2)

- sim panel header: idle before any session, the gear sits beside the close
- sim panel header: after a session stops, the gear moves back beside the close

### test_sim_real_name.lua (5)

- real name: the check is live on this host, a planted read of the player's name is caught
- real name: the unlocked preview (KickCD's test mode) never names the player
- real name: the four Retail scenarios never name the player
- real name: the four WoW Forever scenarios never name the player, surname included
- real name: `item` never names the player on either client (test and sim re-look 2026-12-14, TS-REV)

### test_sample_names.lua (3)

- sample names: no Sample/Mock name literal in the addon's own shipped code
- sample names: the scan is falsifiable (a planted literal is found, prose and plain words are not)
- sample names: the scan reads the addon's own files, the simulator's party among them

### test_debuglog.lua (13)

- DebugLog module loaded with its public API
- FormatPlain is clean, un-colored, and well-shaped (debug-logging-§3)
- FormatColored carries the same fields as FormatPlain (no drift)
- debug flag defaults OFF and lives in State, never in SavedVariables (debug-logging-§5)
- SetEnabled is the single write seam and toggles State.debug
- SetEnabled brackets each session with a console line at both ends (debug-logging-§5)
- NS.Debug is a no-op when disabled (zero capture) and appends when enabled
- NS.Debug sanitizes secret args and never errors
- NS.Debug passes plain args through unchanged
- scrollbar + line-counter sync methods exist (debug-logging-§11)
- sync methods are a clean no-op before the window is built (debug-logging-§11)
- building the console + Add/Clear run the guarded sync headlessly (debug-logging-§11)
- console WINDOW visibility is decoupled from the capture flag (debug-logging-§5)

### test_debuglogsetup.lua (24)

- modules/DebugLog.lua has been deleted, not left beside the library
- the TOC lists core/DebugLogSetup.lua and no longer lists modules/DebugLog.lua
- FormatPlain renders <ts> | [<tag>] <msg> byte for byte
- FormatColored keeps the steel-blue stamp, tan tag and escaped pipe
- a nil tag renders as empty brackets rather than the string 'nil'
- the console registers under the same frame name modules/DebugLog.lua hardcoded
- the console title is the brand plus the library's own suffix
- the debug flag stays the addon's — the library never keeps a copy
- the enable ack renders the state word green, through the addon's tagged printer
- the disable ack renders the state word red
- enabling brackets the session and follows it with the host's [Init] summary
- NS.Debug is bound bare off the instance and takes no self
- NS.Debug is zero-cost when the flag is off
- a numeric format slot still renders correctly now the library stringifies every arg
- a secret argument renders as the shared sentinel and cannot raise
- with LibKa0s absent the stub answers every DebugLog member the addon calls
- the degraded stub still flips the flag and still prints the ack
- the degraded stub's RunDiagnostics prints the library-absent line, writes nothing, returns 0
- the degraded stub renders no line of its own
- the degraded stub carries no copy of the line format or the state hexes
- every string the debug console renders resolves to prose, not to its own key
- the console title and checkbox carry prose, reached the way the UI reaches them
- the vendored DebugLog major falls THROUGH a key-returning locale table
- DebugLogSetup: the library is told the FOLDER name, not just the frame name

### test_diagnostics.lua (23)

- `diagnostics` is a COMMANDS row and a `debug` word, and nothing else runs it
- no source file under core, modules or settings spells a report alias
- the addon hands the library its sections with the lifecycle first
- the report runs every section and none of them fails on a live load
- the state section says stored enabled, stood down, holds and both schema versions
- while disabled every section still runs and the runtime ones say they are stood down
- the report stands nothing up: no hold, no registration, no stored write
- the settings section prints the always rows and only the rows that differ
- the spells section lists the live class and spec with unlearned and disabled flags
- the spells section counts the lists that differ from their defaults
- the CM cache line reads the memo and never forces the walk
- the CM cache accessor names the three states without walking
- the units section reports each unit's enabled and link state
- the events section names every event this client refused
- the runtime sections carry the three chat dumps, and chat receives none of them
- the IconGrid and Castbar sections give saved and live anchors per unit
- the IconGrid gate line names all three cached gate scalars, the raw cast state included
- a raising section costs exactly one line and the next section still runs
- a raising interrupt dump for one unit costs one line and the other unit still reports
- an over-cap report ends in the truncated line and then the end marker
- secret values in the cast record and the charges do not raise
- `/kcd diagnostics` turns logging on, then writes one chat line naming the count and Copy
- with LibKa0s absent both forms print the library-absent line and raise nothing

### test_reports.lua (9)

- /kcd spells list is a report: console, ungated, one chat pointer
- /kcd debug spells is a report: console, ungated, one chat pointer
- /kcd debug castbar is a report, on target or the named unit
- /kcd debug interrupt is a report, on target or the named unit
- /kcd debug events is a report when the client refused a name
- /kcd debug events answers an empty list in one chat line and writes nothing
- /kcd debug castbar|interrupt with no such unit answer in one chat line and write nothing
- a refused report verb writes nothing to the console and stays in chat
- without LibKa0s a report streams to chat with no pointer

### test_icongrid_layout.lua (8)

- Layout math is published on the IconGrid module
- IconGrid:Layout method survives alongside the geometry table
- parseAnchor normalizes modern, legacy, and CENTER tokens
- parseAnchor rejects invalid combos with the RIGHT/CENTER default
- parseGrow accepts perpendicular axes and defaults otherwise
- placeBlock RIGHT/CENTER geometry (primary left, block right, centered)
- placeBlock TOP/CENTER geometry (block above primary)
- placeBlock CENTER stacks both on the grid center

### test_icongrid_layout_pass.lua (9)

- Layout returns at once when the instance has no grid frame
- Layout re-reads the unit's config and binds every button, primary first
- Layout resolves every unset config field to its default
- Layout passes every configured field through
- an empty list keeps the frame at primary size and announces no primary
- a laid-out grid takes the block's size and announces the primary with it
- a truncated grid warns once per class/spec/cap, and re-arms when the cap changes
- a pass with no truncation clears the dedup key so a later overflow warns again
- the warning names ?/? when the player's class cannot be read

### test_icongrid_apply.lua (14)

- Icon:Apply skips glow work when no plain state field moved
- Icon:Apply arms the swipe ONLY on state work, not per payload
- a steady-state Icon:Apply refreshes the charges badge and nothing else
- Icon:Apply redoes glow work when `ready` actually flips
- Icon:Apply redoes glow work when the cooldown ends
- Icon:Apply forced re-apply redoes state work even when nothing moved
- Icon:Apply keeps the charges badge live when charges are secret
- the countdown takes its configured color, which it never had before
- the countdown's class color is the PLAYER's, on the Focus grid too
- the countdown's drop shadow is applied, and CLEARED again
- the icon border honors its class-color companion, player-scoped
- the ready glow's class color is the player's, and a toggle restarts it
- toggling the cooldown tint's companion rebuilds the alpha/tint curves
- master scale and master alpha reach the grid frame

### test_icongrid_visibility.lua (23)

- the visibility deciders are published for testing
- visibilityMode reads the addon-wide setting
- visibilityMode defaults to 'always' when the field is missing
- the cast bar reads the SAME visibility setting as the grid
- master enable off hides the grid in every mode
- a fresh profile with no enable field reads as enabled
- unlocked shows the grid even in a mode that would hide it
- locked restores the mode's own decision
- 'always' shows regardless of combat or casting
- an unrecognized mode falls back to always-visible
- 'in_combat' follows State.inCombat in both directions
- 'in_combat' ignores InCombatLockdown, which lags the regen events
- 'target_casting' shows while the unit casts and hides when it stops
- 'target_casting' counts a CHANNEL as casting
- 'target_casting' hides when the unit doesn't exist
- 'target_casting' does NOT filter on hostility, unlike the interruptible mode
- 'target_casting_interruptible' shows for any HOSTILE cast
- 'target_casting_interruptible' hides for a FRIENDLY cast
- 'target_casting_interruptible' hides when nothing is being cast
- each unit's decision is made against its OWN unit token
- instanceCasting truth-tests the cast name without ever reading it
- instanceCasting is false for a unit that doesn't exist
- an empower start re-evaluates target_casting visibility

### test_icongrid_render.lua (46)

- the render helpers are published for testing
- SafeUnpackColor reads both the array and hash color shapes
- SafeUnpackColor honors the caller's cooldown-tint fallback
- SafeUnpackColor falls back to opaque white with no fallback given
- UnpackGlowColor reads a configured array color
- UnpackGlowColor falls back to the shipped yellow glow for a non-table
- UnpackGlowColor fills missing channels rather than returning nils
- the 'always' trigger glows unconditionally
- the 'never' trigger and any unknown token keep the glow off
- 'target_casting' asks the INSTANCE whether its unit is casting
- 'target_casting' is false for an instance with no predicate yet
- 'target_casting_interruptible' glows for ANY hostile cast
- 'target_casting_interruptible' does NOT glow for a friendly cast
- 'target_casting_interruptible' resolves per-unit, defaulting to target
- PlainStateMoved treats a first render as a change
- PlainStateMoved is false when nothing plain moved
- PlainStateMoved fires on a ready or isActive flip
- PlainStateMoved watches handle PRESENCE, not handle identity
- PlainStateMoved watches the charge timer's presence independently
- PlainStateMoved deliberately IGNORES charges, unlike the cooldown gates
- PlainStateMoved never compares a secret charge value
- an icon on a full cooldown is ticked even with the countdown text OFF
- a tick never re-arms a running swipe
- a tick after the cooldown ends hides the swipe and the text
- a recast inside the event lag is re-armed by the ticker, not lost
- a finished swipe on a still-active spell is re-armed on the next tick
- a charge-recharge tick never touches the icon body
- the ticker never compares a duration getter in Lua
- an icon's tooltip is owned at ANCHOR_NONE, never at a corner or the cursor
- an icon's tooltip opens right of the display, top level with the icon, when it fits
- an icon's tooltip opens left of the display when the right side would leave the screen
- an anchored cast bar is part of the display: the tooltip clears the bar, not just the grid
- the display group lists the grid first and only the members that show
- the drag strip is never a member: it shows only unlocked, when no icon takes the mouse
- a shown sim strip is part of the display: the tooltip clears the strip
- the unit label's text is part of the display while shown on the grid
- a label attached to the cast bar is a member only while the bar is anchored (KC-REV-1)
- a tooltip that grows after it is placed is placed again, re-clamped to the screen
- a tooltip refilled before its first size event is placed again on the next frame (RV124A-KC)
- OnLeave hides only a tooltip the icon still owns (RV124A-KC)
- with a Tooltip 1 copy winning LibStub the icon's tooltip is still placed beside the display
- the icon tooltip keeps no growth hook of its own: Tooltip.FollowGrowth owns it (RV124A-KC)
- with no room on either side the icon's tooltip is attached above the icon
- an icon whose geometry cannot be read gets its tooltip above the icon, never at the cursor
- an icon shows no tooltip while the tooltip option is off
- no HUD file anchors a tooltip at the cursor or a corner, nor hooks the strips' placement

### test_layers.lua (14)

- LAYERS names the HUD strata once, as MEDIUM
- LAYERS orders the icon ladder fill < border < effect < effect frames < overlay
- LAYERS puts the cast bar band above every grid level and the handles above both
- the grid is a MEDIUM, clamped root at UIParent + HUD.GRID
- an icon's swipe, border, glow host and text overlay sit on the named rungs
- the countdown and the charges badge draw on the text overlay, which takes no mouse
- the glow is started with the named ICON.GLOW frame level, not LibCustomGlow's +8
- the cast bar is a MEDIUM, clamped root at UIParent + HUD.CASTBAR, above its grid
- the cast bar's spark and text overlay sit above its borders, which sit above the fill
- both drag handles sit at UIParent + HUD.HANDLE, above the cast bar's content
- a label attached to the cast bar draws over the cast bar, not under it
- a label attached to the grid draws over the grid's text, and re-levels after each reparent
- every SetFrameStrata in core/, modules/ and settings/ reads LAYERS.STRATA
- every SetFrameLevel in core/, modules/ and settings/ names a LAYERS.LEVEL member

### test_icongrid_curves.lua (13)

- each unit gets its own curve pair
- an unlinked focus builds its curve from ITS OWN readyAlpha
- an unlinked focus builds its tint curve from ITS OWN cooldownTint
- a LINKED focus resolves to target's values
- CurvesFor never falls back to another unit's curves
- rebuilding with an unchanged config reuses the same curve objects
- an unrelated icons edit does NOT recreate the curves
- a readyAlpha edit DOES recreate the curve
- a cooldownAlpha edit DOES recreate the curve
- a cooldownTint edit DOES recreate the curve
- one unit's rebuild does not disturb the other's cached curves
- CurveSignature covers exactly the three curve-shaping fields
- the GCD -> real-cooldown handoff dims and tints the icon by ticks alone

### test_icongrid_curve_link.lua (6)

- the mock's curve evaluation actually reads control points
- a LINKED focus renders with target's cooldown alpha
- unlinking focus via the `units` section re-renders with ITS OWN alpha
- re-linking focus via the `units` section restores target's alpha
- unlinking picks up focus's own cooldown TINT, not target's
- a per-unit enable toggle also refreshes curves

### test_icongrid_gcd_classify.lua (5)

- a real cooldown in its final second still renders as ON cooldown
- a GCD-only lockout still renders as READY
- the swipe stays visible through a real cooldown's final second
- the swipe is still suppressed for a GCD-only lockout
- classification falls back to remaining on a client without the total API

### test_icongrid_buildlist.lua (26)

- BuildActiveList renders one icon per enabled entry
- BuildActiveList preserves the saved list's ORDER
- the first entry becomes the primary icon the cast bar anchors to
- BuildActiveList replaces the previous list rather than appending to it
- an empty list produces an empty grid, not an error
- a disabled entry is skipped
- an entry with no enabled field is treated as enabled
- an entry with no spellID is skipped rather than acquiring a nil-keyed icon
- a spell the player cannot currently cast is not rendered
- a spell missing from the client's spell DB is not rendered
- a pet spell appears only while its pet is out
- a duplicate spellID is skipped, keeping the pool 1:1 with the ID
- the FIRST occurrence of a duplicated spellID is the one kept
- a duplicate that is DISABLED doesn't suppress the enabled original
- a duplicate is reported to the debug console when logging is on
- a SECRET icon texture is skipped instead of erroring the whole build
- a plain texture IS applied to the icon widget
- a class+spec with no saved list renders nothing and creates no entry
- BuildActiveList caches the unit's resolved icon config on the instance
- each unit builds from its own resolved config
- pool: a release/rebuild cycle allocates NOTHING new
- pool: the rebuild draws from the EXISTING widgets, not new ones
- pool: a release leaves no icon shown
- an icon rebuilt after Cooldowns already emitted keeps its cooldown
- with no Cooldowns state the seed is ready
- every unwatched seed is the shared READY_SEED table

### test_icongrid_glowgate.lua (10)

- RefreshAllGlows pushes the glow decision through every icon
- an unmoved gate short-circuits the per-icon loop
- an interruptibility flip moves the gate and re-iterates
- cast start and cast stop each move the gate
- the gate cache is per-instance, so target and focus don't clobber
- a SECRET interruptibility reading defeats the short-circuit
- the debug line dedups on the printed label
- each gate state gets its own debug label
- a friendly cast moves the gate for the target_casting trigger
- an unmoved friendly-cast gate still short-circuits

### test_icongrid_glow_knobs.lua (13)

- every glow knob's default is defaults/Profile.lua's, for both slots
- the Ready glow tab draws each knob as a primary | secondary pair with the knob's range
- a knob row is dimmed under another style and under Never, and live under its own
- the style dropdown is dimmed while its slot's trigger is Never; the swatch never is
- each style's _Start receives its own knobs, the slot's and not the other's
- the knob defaults draw the glow the library drew before the knobs existed
- a stored knob out of range is clamped, and a wrong type reads the default
- a moved knob restarts a running glow; an unchanged re-apply does not
- UpdateGlow hands the icon's slot config to StartGlow
- StopGlow stops all four styles under the KickCD key, the button style keyless
- a glow start hands the driver a fresh color array every restart
- no authored file drives LibCustomGlow-1.0 itself
- a LibKa0s-less load draws no glow and raises nothing

### test_switched_sections.lua (4)

- Ready glow draws only the styles a dropdown picks, and a hidden one comes back
- a column inside a shown glow group keeps dimming, and Never keeps its picked group
- Anchor mode draws the anchor rows only while the bar is anchored
- a switched row stays reachable while hidden

### test_icongrid_handle.lua (35)

- the grid carries a drag strip once its frame exists
- the strip's label names the addon and which grid it moves
- hovering the grid's strip attaches its tooltip centered above the strip
- ApplyLock shows the strip when it registers the drag and hides it when it clears it
- the strip is sized to its label plus the widget's reserve
- the grid's strip reads [?][settings][close]
- the grid strip's settings mark says what its click does
- a left click on the grid strip's settings mark opens this addon's settings
- a right-click anywhere on the grid strip opens what its gear opens
- the grid strip's gear opens the Units page on THIS unit's Icons entry
- the grid strip's X turns this unit off and keeps its settings
- the grid strip's X says what it hides and how to bring it back
- dragging the strip moves the GRID and saves its anchor
- the strip refuses to move a LOCKED grid
- the strip hangs above the unit LABEL when one is parked on the grid
- the strip keeps its old place when no label is above the grid
- a label parked on the CAST BAR is not in the grid strip's way
- a label anchored UNDER the grid is not in the strip's way either
- after a plain load both units' strips already clear the default label
- toggling the label re-places both units' strips through the bus
- PS-KC: the strip's extent is the unit's block, a child of the grid
- PS-KC: a grid growing down carries its strip centered on the block's top, one GAP clear
- PS-KC: the strip sits on the edge the grid grows away from
- PS-KC: the strip flips under the block when on top it would leave the screen
- PS-KC: the default grid's strip does not flip
- PS-KC: the strip spans the block, or its own natural width over a narrower one
- PS-KC: the default anchored cast bar, under the primary, bounds the block's bottom
- PS-KC: a cast bar anchored above the primary bounds the block's top, beyond it its label
- PS-KC: a label under the grid bounds the block's bottom
- PS-KC: a cast bar under the primary with its label under it: the label bounds the bottom
- PS-KC: the grid's own label wins its edge over a cast bar on that edge
- PS-KC: the block spans the grid's width from its top region to its bottom region
- PS-KC: a drop, a layout, a scale pass, a lock pass and a cast bar edit each place the strip
- PS-KC: a locked grid's passes place nothing
- PS-KC: the strip keeps all three marks and no host point

### test_lifecycle.lua (7)

- addon + all modules enable cleanly on the Ace3 login path
- IconGrid:OnEnable installs its bus subscriptions
- Cooldowns and Castbar subscribe to CONFIG_CHANGED after enable
- post-enable CONFIG_CHANGED re-layout runs end-to-end without error
- the enable cascade runs the addon's OnEnable first, then each module in creation order
- kit reach: NS carries AceConsole's Printf, rendered under the addon's name
- kit reach: module game events are recorded, validated and fireable

### test_unitlabel.lua (4)

- UnitLabel module is registered
- UnitLabel.ApplyAll runs without error for both units
- Castbar:GetCastbarFrame does not create an instance for an unknown unit
- UnitLabel:Apply parents the label to the icon grid, not the cast bar (General-visibility, not cast-gated)

### test_unitlabel_apply.lua (28)

- Apply writes the unit's own label text
- Apply writes an empty string rather than nil for a cleared label
- label TEXT stays per-unit even when the units are linked
- Apply pushes the configured size and color onto the FontString
- Apply always resolves a non-nil font path
- Apply falls back to a 14pt outline for a style with no size or flags
- Apply applies the configured horizontal justification
- Apply defaults justification to CENTER
- a LINKED focus renders target's styling but its own text
- Apply positions the label against its chosen ATTACH frame
- Apply parents the label to the ICON GRID even when attached to the cast bar
- Apply anchors POSITION to the cast bar while parenting to the grid
- re-applying never stacks anchors on the holder frame
- the label shows when the unit is enabled and show is on
- turning the label's show off hides it
- disabling the unit hides its label regardless of the show flag
- the master enable gates the label too
- a LINKED focus mirrors target's show flag (spec 2b)
- EnsureFrame builds the holder once and reuses it
- target and focus each get their own label widgets
- ApplyAll renders every unit in one pass
- Apply sets the drop shadow, and CLEARS it again
- the label color falls through to the stored swatch with the companion off
- the label takes the TRACKED unit's class color, keeping the stored alpha
- an unresolvable class falls through to the swatch, never to white
- a LINKED Focus resolves on the unit being drawn, not on the table's source
- a large label font grows UP, never down into the icon grid (KC-35)
- the text hangs off its holder by the label's own point (KC-35)

### test_castbar.lua (8)

- Castbar exposes the pure AutoSizeLong helper
- AutoSizeLong copies the grid extent verbatim when scales match
- AutoSizeLong shrinks the bar when the grid is scaled down (master scale < 1)
- AutoSizeLong grows the bar when the grid is scaled up (master scale > 1)
- AutoSizeLong honors the bar's own effective scale
- AutoSizeLong returns the fallback for a zero/nil grid extent
- AutoSizeLong treats a zero/nil scale as 1 (never divides by zero)
- UNIT_SPELLCAST_EMPOWER_START on target starts the bar and EMPOWER_STOP stops it

### test_castbar_helpers.lua (33)

- the Castbar pure helpers are published for testing
- UnpackColor reads an array-style color
- UnpackColor reads a hash-style color
- UnpackColor uses the CALLER's fallback for a nil color
- UnpackColor falls back to opaque white when the caller gives no fallback
- UnpackColor defaults a missing alpha to fully opaque
- TruncateName leaves a name shorter than the cap alone
- TruncateName leaves a name EXACTLY at the cap alone
- TruncateName clips and appends an ellipsis past the cap
- TruncateName treats 0 and nil as 'no truncation'
- TruncateName treats a negative cap as 'no truncation'
- TruncateName returns an empty string for a nil name
- TruncateName counts an accented name in characters, not bytes
- TruncateName counts a CJK name in characters, not bytes
- TruncateName leaves a Cyrillic name of exactly the cap alone
- TruncateName output is valid UTF-8 at every cap
- TruncateName passes a SECRET name through without measuring it
- StateConfig returns the configured per-state table when present
- StateConfig falls back when the state key is missing
- StateConfig rejects a non-table value stored under the state key
- the fallbacks are the shipped defaults, and defaults/Profile.lua declares them
- a malformed per-state config renders exactly like a fresh profile
- the interruptible fallback is gold, the uninterruptible red with a heavier border
- both state fallbacks carry every field the reskin path reads
- ToSetPoint maps every schema anchor token to a real SetPoint token
- ToSetPoint defaults a nil anchor to CENTER
- ToSetPoint passes an already-valid SetPoint token straight through
- FetchStatusBarTexture returns the LSM path when the key resolves
- FetchStatusBarTexture degrades to a client-shipped path for an unknown key
- FetchBorderTexture degrades to a client-shipped border
- FetchFont always yields a usable font path
- AutoSizeLong matches on-screen extents for frames at different scales
- AutoSizeLong accounts for scale INHERITED from a parent frame

### test_castbar_frame.lua (61)

- EnsureFrame builds the full widget stack once and reuses it
- EnsureFrame creates BOTH state bars and both backgrounds
- EnsureFrame parents the state bars inside the bar container
- EnsureFrame seeds both bars to an empty 0..1 range
- target and focus get separate frames, not one shared bar
- cast start installs ONE cached OnUpdate handler, per unit, not one per cast
- GetCastbarFrame never creates an instance for an unknown unit
- Start renders the cast name into the bar's FontString
- Start applies the user's name truncation
- Start blanks the name entirely when showName is off
- Start renders a record with no name without error and draws an empty name
- Start pushes the cast's icon texture onto the icon widget
- a CAST fills the bar 0 -> total
- a CHANNEL drains the bar total -> 0
- both stacked bars carry identical values so the alpha switch is seamless
- Start shows the frame and arms the per-frame OnUpdate
- Start refuses a record with no duration object rather than faking one
- the OnUpdate tick advances the bar as the cast progresses
- the OnUpdate tick writes the remaining/total countdown when showTime is on
- the OnUpdate tick leaves the countdown alone when showTime is off
- the OnUpdate script disarms itself once the cast record is gone
- an INTERRUPTIBLE cast shows the interruptible widgets and hides the others
- an UNINTERRUPTIBLE cast flips the whole stack the other way
- the alpha switch never branches on notInterruptible in Lua
- the no-cast state falls back to interruptible visuals
- the uninterruptible warning border is on and the interruptible one off
- the user's spell-name color reaches the label, in the keyed storage shape
- Stop clears the cast, empties both bars and disarms the animation
- Stop HIDES the bar while locked
- Stop leaves a PREVIEW on screen while unlocked, so it stays draggable
- the preview resets the bar range so it doesn't inherit the last cast's total
- Stop is safe before the frame has ever been built
- a cast starting out of combat is suppressed in the in_combat mode
- the same cast shows once combat is flagged
- disabling the cast bar for a unit keeps its frame hidden through a cast
- the interruptible mode masks the bar's alpha from the SECRET flag
- an interruptible cast in that mode stays fully visible
- ApplyAnchor in FREE mode restores the saved anchor against UIParent
- re-anchoring never stacks a second point on the frame
- EnsureFrame builds the library's drag strip in place of the hint text
- hovering the strip attaches its tooltip centered above the strip, the mark's too
- the cast bar's strip carries the settings mark beside its help mark
- the cast bar strip's settings mark says what its click does
- a left click on the cast bar strip's settings mark opens this addon's settings
- a right-click anywhere on the cast bar strip opens what its gear opens
- the cast bar strip's gear opens the Units page on THIS unit's Cast bar entry
- the cast bar strip's X turns this unit's cast bar off and keeps its settings
- a linked Focus's cast bar X writes Target's switch, the one that governs it
- the Target cast bar X hides a linked Focus's bar too, and only Target's when unlinked
- the cast bar strip's X says what it hides and how to bring it back
- the focus bar's strip is labeled for ITS unit
- the cast bar's strip hangs BOTTOM on the bar's block TOP, one GAP clear
- near the screen's top the cast bar's strip flips under its bar
- with the label parked on the bar's top, the bar's block reaches the label
- the cast bar's strip spans its bar, or its natural width over a thin one
- a drop, a re-anchor, a re-skin and a label edit each place the cast bar's strip
- ApplyLock shows the strip exactly where a drag would move the bar
- a drag finished on the strip persists the bar's new position
- the strip refuses a drag in PRIMARY mode and persists nothing
- an empty grid announcement drops the cached primary icon and anchors to the grid frame
- a focus grid announcement never touches the target bar's cache

### test_castbar_skin.lua (49)

- StructureSignature is stable for identical inputs
- StructureSignature moves when a structural field moves
- StructureSignature moves when the RESOLVED size moves
- StructureSignature ignores pure color fields
- StructureSignature DOES move for border size/texture
- Reskin stamps a structure signature on the instance
- a structural config change re-sizes the frame
- a SECOND structural change still lands (the guard is not one-shot)
- re-skinning with no config change leaves the signature untouched
- a color-only change does NOT move the structure signature
- a color-only change still repaints the bar
- force rebuilds the geometry even when the signature matches
- Reskin is safe before the frame has ever been built
- target and focus carry independent structure signatures
- ResolveBarSize floors the long and thick axes
- ResolveBarSize returns the configured size when auto-size is off
- ResolveBarSize leaves thickness alone in vertical orientation
- HORIZONTAL + iconPosition LEFT insets the bar from the left
- HORIZONTAL + iconPosition RIGHT insets the bar from the right
- VERTICAL remaps iconPosition LEFT to the TOP of the bar
- VERTICAL remaps iconPosition RIGHT to the BOTTOM of the bar
- iconPosition OFF hides the icon and gives the bar the whole frame
- a zero iconSize hides the icon as surely as OFF does
- iconSize is clamped to the bar's thickness
- HORIZONTAL grow RIGHT puts the spark on the bar's RIGHT fill edge
- HORIZONTAL grow LEFT reverses the fill and the spark rides LEFT
- VERTICAL grow UP puts the spark on the TOP fill edge
- VERTICAL grow DOWN reverses the fill and the spark rides BOTTOM
- the spark is sized across the bar and rotated 90 degrees when vertical
- the spark is unrotated and tall when horizontal
- showSpark=false hides the spark outright
- showSpark defaults to shown when unset
- both labels share the config font, and NONE flags normalize to empty
- absent fontFlags read as From skin: the Font outline's flags, OUTLINE under HUD text only
- showName / showTime false hide their labels, and only theirs
- the labels default to shown when the flags are unset
- name and time labels anchor per their independent position settings
- Reskin survived the peel as a method on the Castbar module
- the skin sibling reads its helpers off the module, not a private copy
- modules/Castbar.lua sits under the 1500-LOC hard cap (layout-§1)
- bar opacity folds into the per-state alpha, and is not a second SetAlpha
- a bar opacity outside 0..1 is clamped rather than passed through
- the cast time text takes its own color, which it never had before
- the font shadow is applied, and CLEARED again
- the font shadow is part of the structure signature
- every cast-bar swatch takes the TRACKED unit's class, not the player's
- the spell name takes the tracked unit's class, per state
- an NPC target falls through to the stored swatch, which is the common case
- a LINKED Focus paints in the FOCUS's class, not the linked-from target's

### test_castbar_debug.lua (19)

- DebugDump opens with the resolved unit and bails when it does not exist
- DebugDump defaults the unit to target
- DebugDump's unit line reports name, isUnit and canAttack
- DebugDump reports isUnit=self for the player's own unit
- DebugDump falls back to '?' when the unit has no name
- DebugDump stops after the no-cast line when nothing is tracked
- DebugDump flags a missed event when Compat still sees a cast
- DebugDump reports a plain boolean notInterruptible by value
- DebugDump reports a nil notInterruptible as interruptible
- DebugDump reports a secret notInterruptible without touching tostring
- DebugDump still reports a secret value when the curve evaluator is missing
- DebugDump reports the channel flag and the record's field TYPES only
- DebugDump reports secret record fields by type, never by value
- DebugDump renders the configured per-state colors from the live profile
- DebugDump reads colors through Util.Unpack, in the keyed storage shape
- DebugDump reports a missing color table as (missing)
- DebugDump reports the colors live on the StatusBar widgets
- DebugDump says (no widget) before the frame has ever been built
- DebugDump writes every line through a caller's emit sink, and nothing to chat

### test_debug_secrets.lua (8)

- castbar dump: a secret notInterruptible is reported secret, never as a plain value
- castbar dump: a plain flag still reports its value
- castbar dump: a secret unit name is rendered secret, never joined
- castbar dump: a secret UnitIsUnit or UnitCanAttack is reported secret, never branched on
- castbar dump: the unit is named in full, First Surname on WoW Forever
- interrupt dump: the header names the unit in full, First Surname on WoW Forever
- interrupt dump: a secret canAttack is rendered secret, never branched on
- interrupt dump: a typed secret flag at position 8 is described as secret

### test_cooldowns.lua (22)

- SPELL_UPDATE_* burst coalesces to one Refresh per frame
- Refresh logs one coalesced line only when a spell changed
- Refresh marks a line the global cooldown explains (#15)
- Refresh marks the ready half of a GCD too (#15)
- Refresh does not mark a real cooldown that merely coincides with a GCD (#15)
- Refresh leaves a line MIXED with a real transition unmarked (#15)
- Refresh does not cry GCD when the global cooldown is not running (#15)
- Refresh coalesces multiple simultaneous changes into ONE line
- Refresh does not log when only the cooldown handle identity changed
- Refresh does NOT emit SPELL_STATE when only the cooldown handle changed
- a spell parked on an unchanged cooldown emits ONCE across many polls
- an isActive flip still emits on the poll it happens
- a secret charge count still emits on every poll (the conservative rule)
- Refresh logs a genuine on-cooldown -> ready transition
- Rebuild summary names the class/spec IDs and every watched + skipped spell
- Rebuild summary distinguishes an empty watched set from an empty skipped set
- Rebuild summary re-logs when only the SKIPPED set changes
- Rebuild summary logs on a material change and is silent on a repeat
- Refresh logs nothing when no spell changed
- debug spells prints a class/spec header then one sorted line per watched spell
- debug spells says so when nothing is watched
- Cooldowns:DebugDump writes every line through a caller's emit sink, and nothing to chat

### test_cooldowns_gates.lua (23)

- both gates are published for testing
- both gates treat a missing previous state as a change (first poll)
- both gates are silent when nothing at all moved
- both gates fire on a ready flip — the transition that matters most
- both gates fire on an isActive flip
- both gates fire when a cooldown handle APPEARS
- both gates fire when a cooldown handle DISAPPEARS
- both gates fire when a charge-recharge timer appears
- StateChanged is SILENT on a new handle for the same cooldown
- MaterialChange ignores a new handle for the same cooldown
- MaterialChange ignores a new CHARGE handle too
- both gates ignore charges that stayed nil
- both gates fire on a plain charge count that moved
- both gates ignore a plain charge count that held still
- both gates fire when charges appear from nothing
- StateChanged EMITS conservatively when either charge count is secret
- MaterialChange stays QUIET when either charge count is secret
- one secret side is enough to trigger each gate's secret rule
- a secret charge count never blocks a real ready/isActive transition
- neither gate ever reads a secret charge value itself
- Cooldowns.MasterEnabled defaults to true when the field is absent
- Cooldowns.MasterEnabled is false only for an explicit false
- module readers answer what NS.MasterEnabled answers

### test_cooldowns_refresh.lua (10)

- Refresh does nothing while the master enable is off
- Refresh does nothing before the first Rebuild
- a vanished spell is dropped, emits the ready sentinel, and is named drop=[]
- the summary line lists ready, then active, then drop, over the watched count
- a material change replaces the record and emits every field of the new state
- a secret-charges emit is not logged, so no line is written for it
- with the console off no GCD attribution is written onto any record
- an unchanged record keeps its GCD attribution only while a GCD runs
- a changed record is stamped with whose doing its transition was
- Refresh closes its spellPoll bracket once and a stateEmit bracket per emit

### test_items.lua (25)

- Items: an item travels as 'item:N'; a spell keeps its number
- Items.ParseKey takes the key or a whole item link, anchored at both ends
- Items.ParseKey takes a Retail link, whose color is |cnIQ<n>: rather than hex (KC-REV)
- Items.Cooldown: running only with enable, a start and a duration
- Items.Cooldown (Retail): a secret start or duration (Kit.secret) reads as not running, without raising
- Items.Owned and Items.Texture (Retail): a secret count or icon reads as none, without raising
- The ticker's item path (Retail) draws a secret item cooldown as ready, without raising
- Items.Cooldown: a secret enable flag is tested for secrecy before any boolean test (KC-REV)
- Items.Owned: carried or equipped
- Compat item readers answer fixed values with no client API
- Database:AddSpell stores an item key as an item entry, and finds it by key
- Database:AddSpell refuses a string that is neither a spell id nor an item key
- Cooldowns polls an item the player has, and drops one they do not
- Cooldowns:Rebuild watches an item row under its key, and the dump takes a mixed list
- IconGrid draws a carried item with its own icon, and hides one the player has none of
- A bag update rebuilds only when a listed item's possession moved
- A spell-only spell list in between forgets the signature, so a possession change back is seen (KC-REV)
- PLAYER_EQUIPMENT_CHANGED: a listed trinket taken off and put away hides its icon; worn again, it is back
- Hovering an item icon while locked shows the item's own tooltip; unlocked, the icon takes no mouse
- A list with no item pays nothing for a bag update
- /kcd spells add item:<id> adds the item; remove item:<id> takes it out
- /kcd spells add refuses an item id the game does not have
- Spells page: an item row reads known while the player has it
- Spells page: the Type switches the add box to items, and an item id adds an item row
- Spells page: an item id the game does not have is refused and adds nothing

### test_settings_log.lua (20)

- Store.Set logs one debounced [Set] line with the settled value
- Store.Set formats an RGBA table compactly
- ResetIconPosition restores units.target.anchors.icons to the default (Task 8 fix)
- ResetIconPosition writes nothing when the defaults tree is absent (M4-18 / KICKCD-R-08)
- the castbar page's Defaults logs ONE [Set] reset line counting the rows it changed
- the icons page's Defaults logs ONE [Set] reset line counting the rows it changed
- the label page's Defaults logs ONE [Set] reset line counting the rows it changed
- the general page's Defaults logs ONE [Set] reset line counting the rows it changed
- a Defaults on a page already at its defaults logs 0 rows, and no per-row line
- nested bulk acts log ONE line, the outermost's, with every level's rows
- the per-row [Set] line comes back after a Defaults, even one whose row raised
- Reset all logs ONE line in total, the profile handler's, counting the rows it changed
- with LibKa0s absent, Reset all logs only the profile handler's line, with no count
- with LibKa0s absent, a Reset all that reset no profile still closes its bracket
- a profile reset driven straight at the db logs its one line with no count
- a count taken for a reset that raised does not leak into the next reset
- a profile copy logs one [Set] copied line and announces the profile that is active
- the schema CLI's resetall, handed the same bracket, logs one [Set] reset all line
- a write still pending when an act opens logs BEFORE the act's line, with its own value
- a bulk copy that raises logs its one line once, marked, releases the mute and re-raises

### test_settings_spells.lua (4)

- Spells editor seeds its selection to the player's own class and spec
- Spells editor selection follows an in-game spec change (dropdown regression)
- Spells editor spec change also tracks a class it can render
- Spells editor exposes specs in Blizzard's order, not numeric order

### test_settings_spells_editor.lua (42)

- the Add-spell popup appends a validated spell to the selected list
- input the spell DB does not resolve is refused and nothing is added
- re-adding a spell already in the list re-enables it in place
- adding to a spec the user has never customized lazy-creates its list
- the band stacks the picker, a 6px gap and the add box in the library's List group
- a re-render from the picker's own callback does not release the picker under it
- the chrome band reserves room for the status line it writes refusals on
- an Icon in a row lines its ART up with the checkbox, not its frame
- a spell the Cooldown Manager does not track is tagged before the click
- a spell the Cooldown Manager does not track for the player's own spec is refused
- a spell the Cooldown Manager does track passes the gate
- the gate is DROPPED when the editor is not on the player's live spec
- an absent C_CooldownViewer falls through leniently rather than refusing
- an API that answers nothing is remembered as empty and never re-walked
- a category the client throws on is survived rather than aborting the walk
- a spell row carries its eight widgets in the visual column order
- every row in the list is the same height, which the drop arithmetic needs
- the row's status glyph reflects Compat.IsSpellAvailable and does not gate the row
- the row checkbox writes the entry's enabled flag as a real boolean
- a disabled row renders its spell icon and checkbox from the stored flag
- no row carries a move button any more
- Remove deletes exactly the row's entry
- the category dropdown writes the entry's category
- no Spells row widget hooks its pooled frame
- hovering the spell name shows the spell tooltip
- hovering the category dropdown shows the category tooltip
- the remove button draws the catalog mark, and the atlas only without LibKa0s
- a reorder drag never writes a row frame's OnUpdate
- RefreshRows builds the chrome block, then the rows, in that order
- the page draws its strip, and the rows land in the LIBRARY's scroll
- an empty list renders the guidance label instead of rows
- RefreshRows refuses to run against a hidden panel
- one commitSoon flush renders the Spells page once
- a raising render does not latch the guard
- while stood down a commit still repaints the open page
- a rebuild drains the scroll before building a new tree into it
- a re-render cancels the reorder controller BEFORE it clears the tree
- the selection cascade falls back to the first sorted class the defaults know
- a stale remove click after a rebuild cannot run off the end of the list
- hiding the page cancels the reorder controller too
- kit reach: a rebuild hands the previous header widgets back through AceGUI:Release
- the Add type tooltip names `/kcd sim start item`, the scenario that shows an item (TS-7)

### test_settings_spells_grid.lua (5)

- the list renders through H.RenderGrid into the page's scroll with no gap
- the scroll holds exactly one group per entry, with no spacer between rows
- the reorder controller is handed the stacked groups, in list order, each ROW_HEIGHT tall
- a row that cannot be built leaves no blank group behind
- an empty list renders the guidance label as the grid's one item

### test_spell_registry.lua (30)

- `/kcd spells add` appends { id, other, enabled } and re-adding re-enables in place
- `/kcd spells add` lazy-creates the list of a spec that has none
- `/kcd spells remove` deletes exactly that spell, and a missing one writes nothing
- `/kcd spells enable|disable` stores a real boolean on the entry
- `/kcd spells category` writes the entry's category, and refuses an unknown one
- `/kcd spells reset` rebuilds ONE spec from the defaults and leaves the others alone
- the Spells page's Defaults popup rebuilds the selected spec from the defaults
- the Defaults popup rebuilds a class the profile holds no table for
- the page's Defaults popup and `/kcd spells reset` leave the same list
- a finished drag on the Spells page splices the dragged row to its drop index
- a per-spec reset of the player's own class keeps the racial, on both surfaces
- neither the Spells page nor `/kcd spells` writes a stored spell list itself
- Database:AddSpell appends, re-enables in place, and lazy-creates
- Database:RemoveSpell removes by spellID and reports whether it did
- Database:MoveSpell is a SPLICE to the index, not a swap
- Database:MoveSpell writes nothing for a move that goes nowhere or off the ends
- Database:SetSpellEnabled and :SetSpellCategory write one entry's field
- `/kcd spells remove` traces one [Spells] line with debug on, none with it off
- `/kcd spells reset` traces one [Spells] line with debug on, none with it off
- `/kcd spells resetall` traces one [Spells] line for the bulk rewrite
- each Database spell-list verb traces one [Spells] line
- a verb that writes nothing traces no write, only its refusal
- the Spells page's actions trace once, from the writer, not again at the call site
- Database:ResetSpellList rebuilds IN PLACE, so a held reference stays valid
- SpellInput.Resolve answers by id, by name, and nil for an unknown
- the page's ValidateSpellInput is SpellInput.Resolve, not a second copy
- SpellInput.ParseTail matches the longest name, then CLASS and SPEC
- the CM cache is invalidated by TRAIT_CONFIG_UPDATED even when the Spells page was never built
- SpellInput.Admissible has no opinion off the live pair or without the viewer API
- Database:AddSpell refuses a class token no client or default knows

### test_refuse_in_combat.lua (6)

- out of combat, Reset all settings' Yes resets the profile
- out of combat, the Spells page's Yes rebuilds the selected spec
- in combat, Reset all settings' Yes writes nothing
- in combat, the Spells page's Yes leaves the list as it was
- in combat, the library refuses the Reset all settings press: no popup, one line
- the host reaches the published refusal, never the library's internal name

### test_settings_widgets.lua (20)

- the settings helpers are published for testing
- SortedKeys returns a deterministic ordering
- SortedKeys returns an empty list for a nil or non-table input
- SpecOrder lists specs in Blizzard's order, not numeric order
- SpecOrder falls back to sorted numeric keys when the client can't be queried
- SpecOrder only offers specs the addon ships defaults for
- SpecOrder lists EVERY spec the defaults ship for that class
- SpecOrder is empty for a class with no shipped defaults
- Druid's four specs all survive the ordering
- ValidateSpellInput accepts a numeric spell ID and resolves its name
- ValidateSpellInput accepts an ID typed as a string
- ValidateSpellInput rejects empty and nil input
- ValidateSpellInput rejects an ID the client doesn't know
- ValidateSpellInput resolves a spell NAME to its numeric ID
- ValidateSpellInput rejects a name that resolves to no spell
- ValidateSpellInput refuses a name whose lookup yields no ID
- ClassDisplayName spaces the two-word class tokens
- TitleCaseToken lower-cases everything after the first letter
- TitleCaseToken returns an empty string for nil rather than erroring
- every shipped class token produces a non-empty display name

### test_options_panel.lua (33)

- the canvas frame carries OnCommit, OnDefault and OnRefresh from the library
- OnDefault reaches a defaultsOnClick parked AFTER the panel is built
- a page that parks no defaults action still has a callable, inert OnDefault
- NS.Settings.Helpers IS the library instance, decorated in place
- the host ships no widget maker, flow engine or layout constant of its own
- every page registers exactly once, through the library's registry
- no page file reaches a registry other than the library's
- a bool row renders a checkbox labeled from the row
- every schema row in the addon carries a tooltip body under one key or the other
- a number row renders a slider carrying the row's range
- a string row renders a dropdown listing the KEYED options in declared order
- a color row renders a picker with alpha and the decoded color
- ticking a checkbox writes through the addon's single write seam
- a checkbox write fires CONFIG_CHANGED with the row's section
- dragging a slider commits on mouse-up
- choosing a dropdown option stores the option KEY, never its index
- confirming a color stores the keyed shape the modules read
- the descriptor's scheduleTimer answers a cancelable handle
- a color drag commits once per throttle window
- an external write re-syncs an open widget through its refresher
- releasing a page's widgets drops that page's refreshers
- the Profiles page is vetoed from a global reset
- the Profiles page SHOWS the container AceConfigDialog fills, even a pooled (hidden) one
- a global reset also clears the state no schema row owns
- General's builder draws no bespoke control, and the band's Copy button keeps its tooltip
- every schema row the panel renders is labeled with prose, not with a key
- the panel's group and section headings are prose too
- libs/LibKa0s/Options.lua takes no locale override, so none can be mis-passed
- OptionsSetup: the Options descriptor is told the FOLDER name, and `info` is declared iff an IdList draws it
- General's Reset all settings tooltip says it is the same act as Profiles -> Reset Profile
- the General page's strip reads Master controls, Simulator, Skin, with Skin last
- the panel's schema reader hands back a stored FALSE as false, not nil
- the landing page is drawn by the library's BuildLandingPage, logo and commands

### test_options_panel_degraded.lua (11)

- with LibKa0s absent the schema loads complete BAR the composed blocks
- the hollow composers cost the degraded path no CLI reach beyond WS-02's route (a)
- the degraded stub keeps the global reset real
- the degraded stub opens no panel and says so once
- the linked-Focus note is plain text naming the band's Link to Target
- the General page draws Master controls, the Simulator and Skin tabs, with no empty Units tab
- a linked Focus page draws the full strip and only the link note, plus its alwaysPerUnit rows
- the Units band is one row: picker and enable, plus link and copy for Focus
- the band's acts carry each row's label and body, and the copy act its own
- clicking the band's Copy from Target copies Target onto Focus and unlinks
- the degraded stub carries no widget maker or layout constant

### test_skinsetup.lua (14)

- Skin seam: the owner is the folder name, and NS.Skin is its facade
- Skin seam: the read answers the client's default skin before the profile store exists
- Skin seam: the eight skin keys default to the client's skin, today's Scope and HUD text only
- Skin seam: every skin key is a skipRender row of the General page's Skin tab
- Skin seam: the skin row's values are every registered skin, in the library's order
- Skin seam: /kcd set refuses an unregistered skin and applies a registered one
- Skin seam: the registered setter writes through the store, and a copy repaints once
- Skin seam: /kcd set reaches an exception, and only its own half
- Skin seam: /kcd set reaches an override, and an empty one is the skin's own
- Skin seam: a profile switch applies the new profile's skin, Scope and overrides
- Skin seam: a profile reset takes the skin back to the client's default
- Skin seam: every LibKa0s-Widgets factory call names the owner
- Skin seam: the debug console, its copy window and the perf panel take the owner from addonName
- the profile default and the pre-store fallback name the library's DefaultSkin, never a literal

### test_skin_settings.lua (15)

- skin settings: under a non-default skin the Spells rows and chrome block paint, past the proxy
- skin settings: a release hands the Spells widgets back stock
- skin settings: under the defaults nothing on the Spells page is painted
- skin settings: the Units band's picker and Copy from Target paint through the proxy
- skin settings: the Profiles page paints the tree AceConfigDialog drew
- skin settings: the Remove mark is close.hot, { 1, 0.3, 0.3 } on Ka0s Default
- skin settings: the not-tracked tag is sem.warn, ff8000 on Ka0s Default
- skin settings: a row's own tooltip hint is titled in gtip.title
- skin settings: the host copy carries every token the settings pages read
- skin settings: with Ignore settings panel on, the page's tokens stay Ka0s Default's
- skin settings: the AceGUI-missing label is on the settings panel, so Ignore settings panel leaves it stock
- icon rule: a row's spell icon is cropped 0.07 a side through SetImage, panel skinned or not
- icon rule: on a skinned panel the spell icon is edged in icon.outline on KickCD's own frame
- icon rule: with the settings panel left the client's the spell icon takes no edge
- icon rule: the spec picker's inline spec and class icons are cropped 5..59 of 64

### test_skin_hud.lua (18)

- HUD skin: every HUD media pick has a companion row, default true in the row and the defaults
- HUD skin: the icon border follows the ICON family, governing its thickness too
- HUD skin: the cast bar draws the skin's face, texture and border while following
- HUD skin: a companion turned off draws the player's stored pick again
- HUD skin: the icon border takes the skin's icon family, style and thickness
- HUD skin: a following cast bar draws the skin's flat icon edge, style and thickness
- HUD skin: "Solid" is registered as a LibSharedMedia border, the flat edge
- HUD skin: the countdown follows hud.font and the charges badge takes the skin's face
- HUD skin: with Ignore fonts on, every HUD text draws its own pick and the badge the client's number face
- HUD skin: the unit label follows hud.font, and a false companion is the player's face
- HUD skin: a skin switch repaints the HUD with no stored value moved
- HUD skin: no repaint while the addon is stood down
- HUD skin: the reset puts every companion on the skin once, keeps the picks, and walks past v6
- HUD skin: a pick turned off after the reset is never reset again
- HUD skin: a profile that was not active at the upgrade is reset when it becomes active
- HUD skin: without the library the step still sets the companions
- HUD skin: the step names only companions that read a boolean
- HUD skin: Copy from Target carries the companions with the pickers

### test_skin_fonts.lua (26)

- outline: a fresh profile stores HUD text only, the library's default, and wears it
- outline: a stored All text stays, the default's move migrates nothing (D-10)
- outline: the schema row offers the library's three modes, in its order
- outline: the write seam stores media.outline, and leaves it alone when it is nil
- outline: another addon's copy reaches the store through WriteChoice
- outline: the row's write applies the mode live
- outline: /kcd set refuses a mode the library does not know
- outline: the stored mode is applied at load and on a profile switch
- outline: without the skin engine the apply is a quiet no-op
- skin verb: the row sits right after config, with the library's help words
- skin verb: NS.RunSkinVerb hands O.SkinVerb this addon's picker spec
- skin verb: /kcd skin shows the picker on a profile that has closed it
- skin verb: without LibKa0s it prints the library-absent line
- From skin: every Font flags row leads with @skin and defaults to it, in the row and the defaults
- From skin: the HUD draws the Font outline's flags, and a picked flag wins
- From skin: without the library From skin draws OUTLINE, a pick as stored
- From skin: the step moves a stored OUTLINE onto From skin once, and keeps a pick
- From skin: an OUTLINE picked after the step is never moved again
- From skin: a profile that was not active at the upgrade is moved when it becomes active
- HUD size: on the skin's face 12 draws at 13 under Obsidian, 12 on its own face or under Ignore fonts
- HUD size: without the library a size is drawn as stored
- skin font kept: a picked face other than the skin's turns Use the skin's font off, once
- skin font kept: the skin's own face is the one the profile wears
- skin font kept: a box ticked again after the step is never turned off again
- skin font kept: a profile that was not active at the upgrade is stepped when it becomes active
- skin font kept: without the library the step still keeps the picks

### test_skin_flip.lua (33)

- skin flip: every color and shadow companion is a bool row defaulting on, in both places
- skin flip: a meaning color has no companion, and no class toggle has one
- skin flip: the picks' defaults moved to the Ka0s picks, in both places
- skin flip: Ka0s Default keeps this addon's pixels, with no shadow
- skin flip: a skin switch redraws every flipped surface with the skin's tokens
- skin flip: a live cast's spell name follows the skin through the curve, per state
- skin flip: each slot's glow reaches the driver in the skin's color through UpdateGlow
- skin flip: the meaning colors do not move with the skin
- skin flip: a companion off draws the stored swatch under every skin
- skin flip: a class color comes first, whatever the companion says
- skin flip: the shadow lands on a font object on all three texts
- skin flip: the charges badge draws the skin's HUD shadow, as the countdown beside it does
- skin flip: Ignore fonts leaves the stored shadow standing
- skin flip: a shadow alone moves the guarded half of the cast bar's re-skin
- skin flip: the companion toggle moves the signature too
- skin flip: with no library HudFont still draws and the stored colors stand
- skin gloss: a glossy skin shines both states' fills; Ka0s Default does not
- skin gloss: a player's own interruptible texture stays plain, through a replay
- skin gloss: a player's own uninterruptible texture stays plain, through a replay
- skin marks: the known glyph is the Ka0s mark in its meaning's color, the client's while ignored
- skin marks: a built Spells row marks its known glyph
- skin marks: the seam forgets a texture, with the library and without
- the step: every listed key follows and every stored pick and color is byte-identical
- the step holds the sentinel to the flags keys alone
- the step names no size, meaning color, class toggle, Scope key, color or pick
- a second run writes nothing, and a companion turned off afterwards stays off
- no schema row walks the record, so a companion off survives another page's Defaults
- the v8 -> v9 upgrade moves the active profile, and a profile change moves another
- the ladder's v8 row runs the step
- a stamp already at 9 still moves a login profile with no record
- a player's picked face goes back on the skin, the pick kept, with the rulings of 2026-11-01
- the step creates the record's table on a raw profile with none
- the step is the same write with the library absent

### test_class_color_follow.lua (10)

- class follow: an unresolved class falls to the skin's color while its companion is on
- class follow: a class that resolved still comes first, skin companion on or off
- class follow: the ladder answers four numbers, never the rung's name
- class follow: unlocked with no target, the Target and Focus labels draw the player's class
- class follow: locked with no target there is no stand-in; the skin, then the swatch
- class follow: NS.ClassStandIn is the player while unlocked or in Sim mode, else nil
- class follow: unlocked with no target, the cast bar's fill, background and time text draw the player's class
- class follow: a target swap repaints the Target label's class color
- class follow: a focus swap repaints the Focus label's class color
- class follow: a target swap reruns the cast bar's colors

### test_skin_picker.lua (30)

- Skin picker: the spec names this owner, its seams, General's Skin tab, and the unlock eye
- Skin picker: the login showing happened on the unseen default profile
- Skin picker: an unseen profile shows it; a seen one does not
- Skin picker: it shows from NS:OnEnable
- Skin picker: in combat a start waits for PLAYER_REGEN_ENABLED, once
- Skin picker: the combat edge shows it even while State still reads in combat
- Skin picker: a held start is dropped by HideSkinPicker
- Skin picker: never while the addon is switched off
- Skin picker: a new profile and a reset profile show it again
- Skin picker: the title is Choose a skin, this addon's name is on its own line, and the eye shows
- Skin picker: the player's close marks it seen; this addon's own hide does not
- Skin picker: a profile that has seen it takes a shown picker down, unmarked
- Skin picker: the stand-down takes the picker down, unseen
- Skin picker: a pick previews, unsaved; Apply saves it and marks the picker seen
- Skin picker: the close control puts the old skin back, saves nothing, and marks it seen
- Skin picker: a new profile's close with no choice leaves the client's default skin
- Skin picker: the gear saves the pick and opens General on its Skin tab
- Skin picker eye: opened with the frames locked, the picker unlocks them through NS.SetLocked
- Skin picker eye: the eye locks and unlocks, and the close puts back the opening state
- Skin picker eye: the apply route relocks frames the picker unlocked
- Skin picker eye: the close route relocks frames the picker unlocked
- Skin picker eye: the escape route relocks frames the picker unlocked
- Skin picker eye: the gear route relocks frames the picker unlocked
- Skin picker eye: the hide route relocks frames the picker unlocked
- Skin picker eye: frames already unlocked are left alone, and stay unlocked after an eye round trip
- Skin picker eye: a lock the player made with /kcd lock while up is not undone
- Skin picker eye: a profile switch relocks the profile the picker unlocked, not the new one
- Skin picker eye: a profile reset while up leaves the reset profile's own lock
- Skin picker eye: a /kcd skin refused in combat does not unhook a later reset's drop
- Skin picker eye: an unlock the simulation refuses leaves nothing to undo

### test_skin_notice.lua (7)

- stood down at login: the notice shows no picker and answers standdown
- stood down at login: a notice another addon claimed is recorded, silently
- stood down in combat: the notice arms no retry timer
- in combat: the notice waits, and asking twice arms ONE retry
- the retry asks again once combat ends, and the notice is claimed
- a stood-down retry does nothing: the cancel puts it out, and NS.CancelSkinNotice is idempotent
- the host carries no hand-rolled notice retry: O.SkinNoticeArm owns it

### test_grid.lua (12)

- grid: Icons, Cast bar and Text label register as Units entries under their page keys, on both builds
- grid: the Unit band, then the rail Icons, Cast bar, Text label, 120 wide, opening on Icons
- grid: the draw order is PageBanner, NavRail, TabStrip
- grid: a rail click draws that entry's own strip under the same band
- grid: each entry keeps its own tab, including one chosen by the library's own strip click
- grid: choosing the other unit in the band keeps the entry and its tab
- grid: a linked Focus keeps the rail; each entry draws its full strip over the link note, inert unless it has a per-unit row
- grid: the band's ticks still follow a scalar write after a tab click, unlinked and linked
- grid: Defaults restores only the active entry's rows, for the unit in the band
- grid: the Defaults tooltip names the rail entry, the unit in the band, and who resets the band
- grid: SelectTab on an entry key selects the entry and its tab; other pages stay the library's
- grid: selecting an entry is refused in combat and moves nothing

### test_settings_layout_guard.lua (1)

- layout guard: every stored path, type, default and range is the one it was before item 020

### test_settings_refreshers.lua (5)

- rendering rows registers refreshers
- ClearScroll empties the refresher registry
- a clear-and-rebuild cycle does not grow the registry
- RefreshAllPanels never runs a refresher from a cleared render
- ClearScroll is safe on a ctx that never rendered

### test_flow_traces.lua (12)

- OnProfileChanged logs a [Profile] line
- BuildActiveList writes ONE list summary for an unchanged list, however often it rebuilds
- the list summary names the spells it could not draw and the duplicates it skipped
- a cast bar logs its outcome once per change, not once per cast
- a per-unit enable and disable edge is one line from each module
- a rebuild that watches nothing says why, once for a repeated reason
- Cooldowns:Refresh stays silent across passes that change nothing
- a Clear re-arms the change-gated lines, so the next pass says where it stands
- a settings open refused in combat names the guard in the log
- the Cooldown Manager walk logs one build line, with the calls that raised
- a refused spell-list write names its guard, once, from the writer or the verb
- an optional library that did not load is named when logging is first turned on

### test_library_lines.lua (9)

- an unknown /kcd verb is one [Cmd] line from the library
- a feature verb while disabled is the library's disabled-gate line, once
- a /kcd set the library cannot parse names the path and the guard
- a profile switch in combat is the library's in-combat line
- with logging off a Slash refusal writes nothing
- the stand-down and stand-up edges are one [Lifecycle] line each, naming the hold
- a hold call that fires no edge writes no Lifecycle line
- the launcher's registration lands the first time logging is turned on
- a missing LibDBIcon is the launcher's own line at enable, and nothing else names it

### test_version.lua (3)

- `version` is a registered COMMANDS verb (slash-commands-§3)
- `/kcd version` prints v<version> on exactly one line
- `version` falls back to the NS.VERSION stamp when TOC metadata is absent

### test_source_style.lua (3)

- a WoW global on the standing _G. list is never read bare
- no module reads profile.enabled directly
- no authored file falls back to the global print

### test_glyphs.lua (1)

- glyphs: display strings use only characters every shipped skin face draws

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

### test_slash_style.lua (10)

- /kcd help emits no line ending in ':' (slash-commands-§4)
- padded /kcd help emits no line ending in ':'
- /kcd debug sub-header emits no line ending in ':'
- /kcd spells sub-header emits no line ending in ':'
- every COMMANDS verb description is free of a trailing ':'
- an unknown verb's error line does not end in ':'
- /kcd debug spells emits no line ending in ':'
- /kcd debug castbar emits no line ending in ':'
- /kcd debug interrupt emits no line ending in ':'
- no addon source passes a ':'-terminated literal to a printer

### test_slash.lua (53)

- the dispatcher instance is built from LibKa0s-Slash-1.0
- NS.COMMANDS stays the host's, as ordered positional triples
- every COMMANDS handler takes (rest), not (self, rest)
- an unknown verb names it and then prints the help index
- only the verb is lowercased — a schema path keeps its case
- the `options` alias still reaches `config`
- the help header now carries the em dash the standard mandates
- a help row is the one shared formatter, two-space indented
- the landing page renders the SAME rows, un-indented
- the panel no longer carries a second command-row formatter
- `/kcd debug` prints one shared-format row per debug sub-verb, in table order
- `/kcd spells` prints one shared-format row per spells sub-verb, then the default class/spec line
- core/KickCD.lua carries no second sub-help formatter, verb split or lookup
- an unknown debug word refuses, then reprints the list
- an unknown debug word leaves the debug console as it was (KC-R-03)
- `/kcd debug castbar` still dumps the target bar
- `/kcd debug castbar focus` dumps the focus bar (KC-R-04)
- `/kcd debug interrupt focus` dumps the focus unit (KC-R-04)
- `/kcd debug interrupt` and `castbar` refuse an unknown unit and run nothing
- a debug sub-verb is matched case-insensitively
- list groups by the row's panel, in the addon's declared page order
- get echoes the shared key = value pair
- set clamps out of range and echoes what was actually STORED
- set routes through the host's single write seam
- a color round-trips through the library with no host translation
- a color given in 0-255 rescales jointly
- an unknown path says so rather than writing anything
- reset takes a PATH and resets exactly that one row
- the old page-shaped reset names its replacement instead of going quiet
- `reset spells` names the verb its database rebuild moved to
- the spell-database rebuild survives, under its new verb
- resetall keeps its four-part host semantics rather than becoming CliResetAll
- with LibKa0s absent /kcd still answers and host verbs still work
- bare /kcd opens the settings landing page through `config`
- whitespace-only /kcd is bare and reaches `config` too
- with LibKa0s absent bare /kcd still reaches `config`
- /kcd lock with no `locked` row still writes it, through the seam's writeThrough
- /kcd lock before the settings layer is up writes nothing and says why
- with LibKa0s absent /kcd lock and /kcd toggle still write, through the stub's writeThrough
- the degraded stub carries no copy of the row formatter or the parser
- every string the Slash CLI renders resolves to prose, not to its own key
- no chrome line /kcd prints is a raw SCREAMING_SNAKE key
- the vendored Slash major falls THROUGH a key-returning locale table
- set stores a multi-word label text whole
- `/kcd get` on a bool stored FALSE prints false, not the literal `nil`
- `/kcd spells add Wind Shear` adds 57994 for a Shaman
- `/kcd spells add Wind Shear SHAMAN ENHANCEMENT` takes the trailing pair
- the CLI refuses a spell the Cooldown Manager does not track for the live spec
- the CLI gate is dropped for a pair other than the player's live one, as on the page
- `spells add <id> WARLORD 99999` writes nothing
- `spells add <id> SHAMAN 99999` names the spec it could not resolve
- bare `/kcd spells` names the default spec by SpecDisplay
- a spells sub-verb is matched case-insensitively and its remainder keeps its case

### test_slash_degraded.lua (22)

- a disabled feature verb says so on ONE line, and does NOT act
- every feature verb refuses, and NONE of them reaches the write seam
- the live verbs still answer while disabled, and none of them refuses
- `/kcd set` still writes while disabled — repair, not just read
- `/kcd enable` above all — the switch is never one-way
- nothing refuses while the addon is ENABLED
- the refusal line is the LIBRARY's, and this addon does not re-spell it
- the stub's DisabledLine format is the library constant, byte for byte
- the stub's PerfHeldLine reads the library constant's bytes through the locale
- the stub carries no copy of the library's reserved verbs
- the host's feature verbs are exactly the verbs the live gate refuses
- degraded gate while disabled refuses feature verbs and nothing else
- degraded gate while disabled refuses `sim`, the simulator's feature verb
- degraded help rows print `cmd  desc` plainly, with no em dash
- degraded `/kcd debug` and `/kcd spells` print their sub-lists without raising
- the degraded sub-command vocabulary splits, finds and renders like the library
- degraded `/kcd list` prints the library-absent line
- degraded CliProfile and ProfileSwitch print the library-absent line and switch nothing
- degraded `/kcd set visibility always` writes nothing and prints the library-absent line
- degraded `/kcd set` refuses a non-bool value even on a writeThrough path
- degraded `/kcd lock` writes locked, and confirms
- degraded `/kcd lock` while disabled prints the DisabledLine and does not act

### test_slash_profile.lua (15)

- COMMANDS carries `profile` beside the settings verbs, in a pinned order
- the `profile` description is the locale's, and names the <name> form
- `/kcd help` lists `profile` once, one row per COMMANDS entry
- bare `/kcd profile` lists the stored profiles, the current one marked
- `/kcd profile Alt` switches, and the host's profile handler runs
- a quoted name with spaces switches, case kept
- an unknown name is refused, lists the profiles, and creates nothing
- a name that differs only in case is refused with a did-you-mean
- the current profile answers `Already on`, and switches nothing
- in combat the switch is refused, and the profile does not move
- a profile switch repaints the open options panel, from the verb and from AceDB
- `profile` is on the addon's own live verbs, not the library's reserved list
- while disabled `/kcd profile <name>` still switches, with no refusal line
- with LibKa0s absent `/kcd profile` prints the library-absent line and switches nothing
- with LibKa0s absent and the addon disabled, `/kcd profile` is not refused

### test_disabled.lua (26)

- baseline: an ENABLED addon registers something worth standing down
- DISABLED: the registration set is EMPTY, by count and by name
- DISABLED: nothing is left armed to wake up
- DISABLED: the skin notice's combat retry is canceled with the addon
- DISABLED: a debounced set-log line is settled, its timer canceled, with the addon
- DISABLED: every frame that was on screen is off it
- DISABLED: firing every event it USED to watch changes nothing
- DISABLED: a settings change does not bring it back
- DISABLED: every reserved verb still answers, and the bare /kcd opens the panel
- DISABLED: a feature verb refuses on ONE line and reaches no write seam
- PERF HOLD: a feature verb answers the perf line on ONE line, never the disabled line
- DISABLED: both diagnostics forms write the report and stand nothing up
- DISABLED: the launcher's LEFT click opens the settings panel and writes nothing
- DISABLED: the RIGHT click's menu keeps Enabled live and grays Locked
- DISABLED: a running Forever probe stops with the addon: no registration, no timer, no write
- DISABLED: `debug probe start` refuses on the disabled line and writes nothing
- RE-ENABLED: the registration set comes back, exactly
- the Cooldown Manager cache's invalidator is in the set, and stands down with it
- DISABLED at a combat /reload: the parked options build registers no Spells-page events
- RE-ENABLED: it rebuilds from CURRENT state, not from a snapshot
- two disable/enable cycles create no frames
- LATCH: releasing the perf hold does NOT resurrect a disabled addon
- LATCH: the holds are order-independent
- LATCH: a profile switch that flips `enabled` is honored
- DEGRADED: `/kcd disable` writes enabled = false, stands down, confirms, raises nothing
- DEGRADED: `/kcd enable` brings it back up

### test_opensettings.lua (8)

- OpenSettings refuses in combat
- OpenSettings also reads combat off InCombatLockdown
- the combat refusal is KickCD's and never reaches the library
- OpenSettings opens through the library forwarder, not a private copy
- OpenSettings prints the plain notice when the settings layer never loaded
- with LibKa0s absent the open says so instead of touching the category API
- OpenUnitSettings opens the Units page on that unit and entry
- OpenUnitSettings refuses in combat like OpenSettings, and moves nothing

### test_perfsetup.lua (25)

- NS.Perf is the library instance, with the hot-path gate as a plain field
- the capture ring is declared in the TOC as a second SavedVariables global
- every bracket call site reads the gate through a load-time upvalue
- the perf descriptor names the FOLDER and leaves the close control to the library
- every declared bucket is reached by a real bracket
- the declared bucket list and the bracketed call sites agree exactly
- nesting is declared for every bucket that runs inside another
- the nesting the descriptor declares is the nesting a run OBSERVES
- stateEmit's observed parent is spellPoll
- every spellState note names its real parent
- the descriptor declares rebuildEmit as a root
- instrumentation is inert when capture is off
- `perf` is a host verb in NS.COMMANDS, not registered by the library
- a bare /kcd perf answers through the addon's tagged printer
- the perf panel resolves real English, never a raw STRINGS key
- no LibKa0s descriptor is handed the key-returning locale table
- the panel title is the host's brand plus the library's resolved suffix
- the VENDORED library ignores a fallback-synthesized locale entry
- the record stamps a real addon version, never "?"
- the perf version agrees with the one /kcd version prints
- the version fallback is reachable, not dead
- every PollSpell exit is measured, including the rejections
- every castTick exit is measured, including the teardown frame
- no bracketed function leaks an exit — every return closes the bracket
- the record stamps a real client interface version, never 0

### test_perfsetup_latch.lua (7)

- the show decisions consult the LATCH as step 0, at the source
- suspend disarms the per-unit cast filters AceEvent cannot reach
- enabling a unit while suspended does not re-register its frames mid-capture
- resume restores from CURRENT state, not from a snapshot
- the suspended flag is session-only and never persisted
- with LibKa0s absent the probe stub answers every member the addon calls
- with LibKa0s absent the bracketed paths still run

### test_launcher.lua (40)

- the launcher is ONE LibDataBroker object of type `launcher`, wearing the addon's own logo
- the broker label is the BRAND NAME in plain text, `Ka0s KickCD`
- `label` and the TOC's ## Title are NOT wired to each other
- the TOC's ## IconTexture and the launcher's icon are the SAME file
- the 128 logo is on disk, uncompressed 32-bit TGA at 128x128
- it registers under the addon's FOLDER name, with the table the settings row writes
- Register is idempotent: a second call builds no second button
- LEFT click opens the settings panel and touches nothing else
- RIGHT click opens the options menu: the label, then Enabled and Locked, nothing else
- the menu reads the state when it opens, every time
- Enabled routes to the handler `/kcd enable` and `/kcd disable` run
- Enabled writes through the single write seam, one write on the `enabled` row
- Locked routes to NS.ToggleLock, the handler `/kcd toggle` runs
- Locked goes through the SAME write seam the Lock frame checkbox does
- with no client menu API the right click falls back to the settings panel
- the descriptor passes the pairs KickCD has, and no retired or absent field
- the tooltip, enabled and locked: title with the TOC version, Enabled, Locked, the fixed hints
- the tooltip reads the lock on EVERY show
- the version is the TOC's ## Version, not a second constant
- the tooltip still shows while DISABLED: Enabled: No, the same hints
- the row's get INVERTS LibDBIcon's `hide`, so the label can say shown
- the row's set inverts AND moves the button, in the one write seam
- `/kcd get global.minimap.shown` answers true while minimap.hide is false
- `/kcd set global.minimap.shown false` stores hide = true
- a legacy store keeps its setting across the CLI rename, with no migration
- `Reset all settings` does NOT un-hide a button the player hid
- the General page's DEFAULTS button does NOT un-hide a button the player hid
- nor does it RE-HIDE a button the player is happy with
- the exemption is ONE row — the page's Defaults still resets everything else
- `/kcd resetall` does not un-hide it either — the SECOND reset, by its own route
- a profile switch does not move the player's button
- `/kcd enable` and `/kcd disable` write the Enable row's own stored path
- the verbs hold NO state of their own — the checkbox and the CLI cannot disagree
- the disable confirmation reports FALSE, not `nil`
- the dispatcher answers while the addon is DISABLED, so the pair is never one-way
- both verbs are registered on the COMMANDS table, so `/kcd help` lists them
- a host with NEITHER broker library loads, and says so instead of raising
- a host with the broker but no LibDBIcon still gets the plugin, and reports false
- with LibKa0s absent the seam still answers, and the store still records the choice
- the degraded stub carries every member the addon calls on the launcher

### test_launcher_skin_entry.lua (1)

- launcher descriptor passes openSkinPicker, which runs the skin verb

### test_list_mode.lua (5)

- --list emits a generated '# Test Cases' inventory header + regen note
- --list stdout is inventory-only, no run output
- --list emits CRLF line endings (matches the repo eol=crlf policy)
- --list per-suite header counts match their bullet counts
- --list Totals row plus the Skipped row equals the grand total of bullets

### test_surface_parity.lua (11)

- sanity: the degraded arm really has no LibKa0s
- the whole namespace survives a LibKa0s-less load
- the Core printer seam degrades with its whole surface intact
- the DebugLog stub carries the whole live surface
- the Slash stub carries the whole live surface
- the Options stub carries every member the host calls
- the Schema stub carries the whole live surface, instance and library
- the Compat stub carries every LibKa0s-Compat-1.0 member the host wires
- the Glow stub carries the whole LibKa0s-Glow-1.0 surface
- the degraded Skin facade answers every name the live facade carries
- each host-copy skin token is the live library's Ka0s Default value

### test_doc_structure.lua (4)

- docs/ARCHITECTURE.md carries the section names documentation-§3 mandates
- every anchor pointing into docs/ARCHITECTURE.md resolves to a heading
- every deviation id the register cites is assigned by a bundle in docs/audits/
- every file-scope NS:GetModule sits below its parent under a LOAD-BEARING comment

### test_lintconfig.lua (5)

- lintconfig: .luacheckrc sets no top-level ignore
- lintconfig: .luacheckrc switches no warning class off wholesale
- lintconfig: every files[...] ignore is narrowed to a file or a name
- lintconfig: no source file carries a bare inline luacheck ignore
- lintconfig: no deprecated spell/spec global is whitelisted for shipped code

### test_vendor_sync.lua (3)

- libs/LibKa0s is the LibKa0s release CLAUDE.md says this addon bundles
- tests/_kit is the test kit that shipped with that release
- the automated-test runner is recorded executable (100755)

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

### test_skin_switch.lua (23)

- skin switch: the check is falsifiable, a surface that redraws a literal is reported
- skin switch: the check is falsifiable, a bar whose texture never moves is reported
- skin switch: an icon's border changes
- skin switch: an icon's countdown changes
- skin switch: an icon's charges badge changes
- skin switch: an icon's charges badge changes with the Scope ignored
- skin switch: an icon's charges badge's shadow changes
- skin switch: the primary icon's ready glow changes
- skin switch: a secondary icon's ready glow changes
- skin switch: the cast time changes
- skin switch: the spell name on a live cast changes
- skin switch: the unit label changes
- skin switch: a Spells row's known glyph changes
- skin switch: a Spells row's Remove mark changes
- skin switch: a Spells row's own tooltip hint changes
- skin switch: the add box's not-tracked tag changes
- skin switch: the Spells page's no-AceGUI line changes
- skin switch: the interruptible background changes
- skin switch: the interruptible border changes
- skin switch: the interruptible fill's texture changes
- skin switch: the uninterruptible background changes
- skin switch: the uninterruptible border changes
- skin switch: the uninterruptible fill's texture changes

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
| test_util.lua | 15 |
| test_coresetup.lua | 29 |
| test_mediasetup.lua | 11 |
| test_envsetup.lua | 6 |
| test_util_anchor.lua | 37 |
| test_constants.lua | 28 |
| test_spells_forever.lua | 9 |
| test_spell_ranks.lua | 28 |
| test_seed_clients.lua | 10 |
| test_admission_clients.lua | 11 |
| test_spells_page_clients.lua | 13 |
| test_state.lua | 25 |
| test_events.lua | 6 |
| test_event_routes.lua | 13 |
| test_locale.lua | 17 |
| test_units.lua | 26 |
| test_schema.lua | 46 |
| test_schema_store.lua | 10 |
| test_database.lua | 27 |
| test_color_shape.lua | 28 |
| test_bus.lua | 13 |
| test_compat.lua | 8 |
| test_compat_client.lua | 10 |
| test_forever_world.lua | 11 |
| test_compat_api.lua | 57 |
| test_compat_debug.lua | 13 |
| test_compat_units.lua | 27 |
| test_spec_reads.lua | 8 |
| test_interrupt_flag.lua | 5 |
| test_sim_seam.lua | 9 |
| test_sim_world.lua | 21 |
| test_sim_session.lua | 25 |
| test_sim_interference.lua | 13 |
| test_sim_drivers.lua | 36 |
| test_sim_e2e.lua | 14 |
| test_sim_clients.lua | 21 |
| test_probe.lua | 23 |
| test_client_shape.lua | 9 |
| test_sim_marker.lua | 24 |
| test_sim_checkbox.lua | 13 |
| test_sim_start_panel.lua | 9 |
| test_sim_panel_header.lua | 2 |
| test_sim_real_name.lua | 5 |
| test_sample_names.lua | 3 |
| test_debuglog.lua | 13 |
| test_debuglogsetup.lua | 24 |
| test_diagnostics.lua | 23 |
| test_reports.lua | 9 |
| test_icongrid_layout.lua | 8 |
| test_icongrid_layout_pass.lua | 9 |
| test_icongrid_apply.lua | 14 |
| test_icongrid_visibility.lua | 23 |
| test_icongrid_render.lua | 46 |
| test_layers.lua | 14 |
| test_icongrid_curves.lua | 13 |
| test_icongrid_curve_link.lua | 6 |
| test_icongrid_gcd_classify.lua | 5 |
| test_icongrid_buildlist.lua | 26 |
| test_icongrid_glowgate.lua | 10 |
| test_icongrid_glow_knobs.lua | 13 |
| test_switched_sections.lua | 4 |
| test_icongrid_handle.lua | 35 |
| test_lifecycle.lua | 7 |
| test_unitlabel.lua | 4 |
| test_unitlabel_apply.lua | 28 |
| test_castbar.lua | 8 |
| test_castbar_helpers.lua | 33 |
| test_castbar_frame.lua | 61 |
| test_castbar_skin.lua | 49 |
| test_castbar_debug.lua | 19 |
| test_debug_secrets.lua | 8 |
| test_cooldowns.lua | 22 |
| test_cooldowns_gates.lua | 23 |
| test_cooldowns_refresh.lua | 10 |
| test_items.lua | 25 |
| test_settings_log.lua | 20 |
| test_settings_spells.lua | 4 |
| test_settings_spells_editor.lua | 42 |
| test_settings_spells_grid.lua | 5 |
| test_spell_registry.lua | 30 |
| test_refuse_in_combat.lua | 6 |
| test_settings_widgets.lua | 20 |
| test_options_panel.lua | 33 |
| test_options_panel_degraded.lua | 11 |
| test_skinsetup.lua | 14 |
| test_skin_settings.lua | 15 |
| test_skin_hud.lua | 18 |
| test_skin_fonts.lua | 26 |
| test_skin_flip.lua | 33 |
| test_class_color_follow.lua | 10 |
| test_skin_picker.lua | 30 |
| test_skin_notice.lua | 7 |
| test_grid.lua | 12 |
| test_settings_layout_guard.lua | 1 |
| test_settings_refreshers.lua | 5 |
| test_flow_traces.lua | 12 |
| test_library_lines.lua | 9 |
| test_version.lua | 3 |
| test_source_style.lua | 3 |
| test_glyphs.lua | 1 |
| test_prose.lua | 16 |
| test_slash_style.lua | 10 |
| test_slash.lua | 53 |
| test_slash_degraded.lua | 22 |
| test_slash_profile.lua | 15 |
| test_disabled.lua | 26 |
| test_opensettings.lua | 8 |
| test_perfsetup.lua | 25 |
| test_perfsetup_latch.lua | 7 |
| test_launcher.lua | 40 |
| test_launcher_skin_entry.lua | 1 |
| test_list_mode.lua | 5 |
| test_surface_parity.lua | 11 |
| test_doc_structure.lua | 4 |
| test_lintconfig.lua | 5 |
| test_vendor_sync.lua | 3 |
| test_eol.lua | 2 |
| test_layout_cap.lua | 13 |
| test_diagnostics_contract.lua | 8 |
| test_lizard_sighted.lua | 8 |
| test_skin_values.lua | 3 |
| test_skin_switch.lua | 23 |
| test_client_globals.lua | 3 |
| test_toc_paths.lua | 2 |
| Skipped | 1 |
| **Total** | **2049** |
