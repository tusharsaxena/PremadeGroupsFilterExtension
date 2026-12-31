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

### test_slash.lua (11)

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
- debug: a verb refused by the addon itself writes one [Cmd] line with its reason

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

### test_season.lua (9)

- season: the module publishes its namespace table
- season: nil map table → nil (loading)
- season: empty map table → nil (loading)
- season: best timed from intimeInfo, untimed → 0, short from PGF keyword
- season: dungeon never run (GetSeasonBestForMap → nil) → best timed 0
- season: unknown mapID falls back to initials
- season: Apply with no panel still requests season data
- season: short names fall back to initials without PGF's keyword table
- debug: the season data's request, its wait and its arrival each write one line, on change only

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

### test_filters.lua (15)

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
- filters: every option change writes one [Set] line, and a write that changes nothing writes none
- filters: Smart writes a line only when it moves the key level
- filters: with logging off a change writes no line and builds no text

### test_presets.lua (24)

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
- debug: a preset choice dropped at login, and a missing env hook, appear once logging is turned on

### test_envinject.lua (17)

- envinject: the module publishes its namespace table
- envinject: keywords follow PGF's formula
- envinject: unknown spec / role / missing table → nil keywords, no error
- envinject: samespec / sameclassrole from env counts
- envinject: the spec is read through Compat when the deprecated globals are gone
- envinject: spec change is picked up without re-apply
- envinject: PLAYER_SPECIALIZATION_CHANGED refreshes for the player only
- envinject: regions injected only without PremadeRegions
- envinject: stood down → hook is a no-op
- envinject: the block's guard is off while Enable the extension's filters is off
- envinject: the env hook's install result is stored
- envinject: a non-function PutPremadeRegionInfo leaves the hook off without raising
- envinject: a protected leader name injects no region
- envinject: a secret leader name injects no region and is never blocked, and nothing raises
- envinject: a spec refresh logs the keywords once, and again only when they change
- debug: with logging off the spec, Apply, blocklist and profile lines build and count nothing
- debug: a leader name the client protects writes one line however many results carry it

### test_blocklist.lua (28)

- blocklist: names normalize like the Regions module, with the player's realm by default
- blocklist: add, refuse a duplicate, remove; the list is account-wide with note and date
- blocklist: IsBlocked takes IsEmpty's fast path, and answers the same either way
- blocklist: entries sort by name, case-insensitive
- blocklist: Entries() is kept sorted until the list changes, then built again
- blocklist: pgfe_blocked is set per result, with no re-apply, and only while hiding is on
- blocklist: the managed block carries `not pgfe_blocked`, last
- blocklist: a change asks PGF to filter the shown results again, never in combat
- blocklist: the search entry menu offers Block, then Unblock, for the listing's leader
- blocklist: no menu entry without a readable leader, or while stood down
- blocklist: a protected leader string (concat-unsafe) is never matched, menued or tooltipped
- blocklist: a secret leader name is never keyed, matched, menued or tooltipped, and nothing raises
- blocklist: a blocked leader's tooltip says Blocked by PGFE, whether hiding is on or off
- blocklist: a non-ASCII leader blocked from the menu is matched on every listing they lead and listed under their own spelling
- blocklist: /pgfe block takes a name and a note; /pgfe unblock takes it off
- blocklist: /pgfe blocklist answers in chat when empty, else reports to the console
- blocklist: a long /pgfe blocklist report fills the console in steps, every line in the end
- blocklist: the stand-down stops a report still filling
- blocklist page: a General tab with the switch, then the Blocked leaders list tab
- blocklist page: the General tab previews the tooltip line in the skin's bad color, the hook's own string
- blocklist page: the list tab adds, lists and removes leaders
- blocklist page: the list costs its window, not its length, and leaves a released group empty
- blocklist page: a kept note stays on its row after a scroll away and back
- blocklist page: the list tab says when it is empty, and lists a long list sorted under its count
- blocklist page: Defaults restores the switch and keeps the list
- blocklist: diagnostics reports the list and both hooks
- blocklist: a changed note and each refused add or remove write one debug line
- debug: a block says when the shown groups were not filtered again, and why

### test_save_boxes.lua (12)

- leader note: typing, leaving, a redraw and the page closing store nothing and keep the text
- leader note: Enter stores the text, and so does the Save button
- leader note: Escape puts the stored note back and lets go of the keys
- leader note: emptied and saved, the note is gone
- leader note: unsaved text stays with its leader through a scroll and through lines moving
- leader note: a skin change, which makes the boxes anew, keeps the unsaved text
- leader note: a note written elsewhere shows at the next redraw, or waits under unsaved text
- leader note: a profile change drops the unsaved text
- leader note: a leader taken off and blocked again starts with no leftover text
- leader note: a save that cannot be made leaves the text there, unsaved
- save boxes: every box on the tab is one but the add line's two, whose Block button is the save
- save boxes: with no virtual list the note on each plain line is one too

### test_regiontags.lua (18)

- regiontags: a search row gets the leader's colored region in front of its activity
- regiontags: a leader on the player's own realm, an unknown realm, an unsupported portal
- regiontags: the unknown realm's mark follows the skin, and keeps its bytes without the library
- regiontags: EU realms are tagged by language
- regiontags: an applicant gets their region in front of their name
- regiontags: a painter the client lacks is skipped, the other still installs
- regiontags: no tag while stood down, with the setting off, or with PremadeRegions loaded
- regiontags: the setting is a schema row, on by default
- regiontags: a name that is not a plain string gets no tag and raises nothing
- regiontags: a secret name reaching either painter leaves the row as Blizzard wrote it
- regiontags: every region bucket has a default color and a color row
- regiontags: the color rows pass the schema check
- regiontags: a changed color paints the next tag, and reset puts the default back
- regiontags: /pgfe set takes a color in 0-255
- regiontags: the Region tags tab shows each portal's tags and a picker per region
- regiontags: the Region tags tab's preview line ends in the unknown realm's mark, in the skin's color
- regiontags: a row paint reads the portal once and probes the name once
- debug: a region color's [Set] line reads its channels, by command and by picker, and costs nothing while off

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

### test_apply.lua (41)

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
- apply: refuses while Enable the extension's filters is off, writing nothing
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
- apply: a success writes one line with its rows, range, filters, length and search
- apply: a targeting-off success says the dungeon rows were untouched
- apply: with logging off neither Apply nor Clear joins or formats a line
- apply: Clear refuses a wrapped block with its close marker deleted, and logs it
- apply: a Clear refused in combat says it cannot clear, not apply (PGE-44)
- apply: a Clear refusal and a Clear success each write one [Clear] line
- apply: the filters switch is said once, and says when nothing was written
- apply: Clear restores the dungeon ticks Apply replaced
- apply: the Clear tooltip says the checkboxes go back to how they were before Apply
- apply: a second Apply keeps the first snapshot, so Clear still restores the player's picks
- apply: a refused Apply takes no snapshot, and a Clear with none leaves the ticks alone

### test_panel.lua (54)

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
- debug: a hidden panel says why, before it was ever built too, and only when it changes
- debug: a number the panel puts back, and a refused jump to the search box, each write one line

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
- panel: Enable the extension's filters is the first row, on by default
- panel: unticking Enable the extension's filters removes the block; ticking writes it back
- panel: presets never switch the extension on or off
- panel: the title is centered on the whole header
- panel: without the library the title and the arrow share Ka0s Default's band middle
- panel: the copy box and its label dim, disable and empty while key targeting is off
- panel: the panel's frame level is above PGF's dialog and its border
- panel: the title is the full addon name, and the copy box centers its range
- panel: a click on the header strip collapses and expands, like the arrow

### test_window_titles.lua (3)

- window titles: the short name is the brand without Ka0s
- window titles: the attached panel reads the bare name
- window titles: the debug console reads the bare name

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

### test_settings_layout.lua (19)

- layout: every stored path, its type and its default are unchanged by item 020
- layout: the region-tag switch leads the Region tags tab, unheaded, beside its colors
- layout: the color pickers say what each code means; the tag text is unchanged
- layout: Reset region tag colors resets the twelve colors only, never the switch
- layout: the Filters tab holds the extension's switch and says where the filters are
- layout: the Enable row names the addon within the 40-character label budget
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
- layout: the Blocked Leaders page's tooltips say the default, the filters and the profile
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

### test_skin_picker.lua (18)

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
- debug: the first-run picker and the skin notice each say held, shown or queued

### test_skin_eui.lua (24)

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
- eui accent: on the panel alone in test mode the ring and square show on checked boxes, snapped at the alone scale, and docking again keeps them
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

### test_testmode.lua (31)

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
- test mode: a refused start writes one line naming the guard that refused it
- test mode: turning it on or off is one [Set] line, and combat ending it says so
- test mode: a refused start's [Set] line says it is still off
- test mode: the log says the panel stands alone, then docked, then why it is hidden

### test_fade.lua (18)

- fade: General > Window carries the library's three rows, defaults on, 0.2 s and 0.2 s (C1, C2)
- window tab: Tool window scale is the fourth row, 0.5 to 2, default 1
- window tab: a new Tool window scale reaches the open debug console at once
- window tab: Tool window scale's tooltip names this addon's own tool windows, no Master scale
- window tab: a composed row's tooltip says its default once
- fade: the Window tab sits after Region tags and before Skin (options-ui, standard v2.133.0)
- fade: the library reads this addon's config from the active profile, live (W.RegisterFade)
- fade: the docked panel shows through the fader and rests at full alpha
- fade: the docked panel fades in and out with the profile's durations
- fade: a show during the panel's fade-out reverses it and never hides the frame (C5)
- fade: 0 s or the switch off makes the panel's show and hide instant
- fade: the test mode's panel fades in alone and fades out still alone, docking once hidden
- fade: turning the test mode off and on again mid-fade keeps the panel up, alone
- fade: the stand-down fades the panel out and docks it, instant headless
- fade: combat start ends the test mode; the panel fades out alone in combat and docks once hidden
- fade: the skin picker's preview fades the panel in alone, and its close fades it out and docks it
- fade: with the test mode on, PGF's dialog docks the panel and lets it go alone at full alpha; an OnHide keeps it alone
- fade: the collapsed panel alone fades in and out as one unit, its title carrying the test-mode word

### test_sample_names.lua (3)

- sample names: the guard sees a name literal and lets an English word through
- sample names: every dated store under docs/ is skipped, and the living docs are not
- sample names: no Sample*/Mock* name literal lives outside tests/, libs/ and the frozen bundles

### test_reset.lua (11)

- reset: Reset all settings resets only the active profile
- reset: a profile switch, copy and reset each drop the boxes' unsaved text, before anything else
- reset: Reset all settings sweeps the debug console off
- reset: Reset all settings leaves the minimap button hidden
- reset: the General page's Defaults leaves the minimap button hidden
- reset: Reset all settings while disabled comes back enabled and running
- reset: Reset all settings is the library's RestoreAllDefaults, refreshing the panels once
- reset: the Reset all popup's accept runs the library's reset
- reset: a profile reset still logs its counted row line once
- reset: the popup's accept, opened from the settings, is refused in combat
- reset: /pgfe resetall's popup keeps the slash rule and resets in combat

### test_diagnostics.lua (12)

- diagnostics: dependencies reports the PGF seams as present
- diagnostics: dependencies reports every hook as installed
- diagnostics: a missing PGF seam is named
- diagnostics: the filters section prints a set's keys, not a table
- diagnostics: an empty filter set reads Any
- diagnostics: stood down, the feature events are declared but not registered
- timing: the panel's opens and transitions and the Blocked Leaders page are timed, and diagnostics lists them
- diagnostics: a run during a filling report queues behind it and says what is to come
- diagnostics: the identity section says whether the test mode is on
- diagnostics: with the test mode on, the pgf section says the panel shows and the window does not
- diagnostics: the pgf section says what the window is on, whether our filter is in, and the season
- diagnostics: the pgf section only reads, stood down, without PGF and without season data too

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

### test_lizard_sighted.lua (9)

- lizard sighted: every hazard lizard loses a function over is neutralized
- lizard sighted: fields, strings, comments and look-alike names come through unchanged
- lizard sighted: a method definition is rewritten to its dot form with self
- lizard sighted: no line is added or removed, CRLF included
- lizard sighted: a multi-line loop header keeps its line count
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

### test_foreverdb_loads.lua (3)

- foreverdb loads: no addon code loads ForeverDB, ForeverDB_Full or ForeverDB_Locales itself
- foreverdb loads: every allowlist row has a path, a reason and a load to excuse
- foreverdb loads: the check is falsifiable, a planted load is flagged and a comment is not

## Totals

| Suite | Cases |
|-------|------:|
| test_harness.lua | 10 |
| test_surface_parity.lua | 13 |
| test_setup.lua | 22 |
| test_slash.lua | 11 |
| test_disabled.lua | 22 |
| test_regions.lua | 14 |
| test_targeting.lua | 9 |
| test_season.lua | 9 |
| test_expression.lua | 22 |
| test_filters.lua | 15 |
| test_presets.lua | 24 |
| test_envinject.lua | 17 |
| test_blocklist.lua | 28 |
| test_save_boxes.lua | 12 |
| test_regiontags.lua | 18 |
| test_bridge.lua | 18 |
| test_apply.lua | 41 |
| test_panel.lua | 54 |
| test_panel_layout.lua | 37 |
| test_window_titles.lua | 3 |
| test_layers.lua | 9 |
| test_settings_layout.lua | 19 |
| test_skinsetup.lua | 23 |
| test_launcher_skin_entry.lua | 1 |
| test_skin.lua | 24 |
| test_titlebar.lua | 13 |
| test_tooltips.lua | 10 |
| test_menu_selected.lua | 2 |
| test_skin_picker.lua | 18 |
| test_skin_eui.lua | 24 |
| test_skin_outline.lua | 10 |
| test_skin_verb.lua | 6 |
| test_testmode.lua | 31 |
| test_fade.lua | 18 |
| test_sample_names.lua | 3 |
| test_reset.lua | 11 |
| test_diagnostics.lua | 12 |
| test_glyphs.lua | 3 |
| test_vendor_sync.lua | 3 |
| test_eol.lua | 2 |
| test_prose.lua | 16 |
| test_layout_cap.lua | 13 |
| test_diagnostics_contract.lua | 8 |
| test_lizard_sighted.lua | 9 |
| test_skin_values.lua | 3 |
| test_skin_switch.lua | 58 |
| test_client_globals.lua | 3 |
| test_toc_paths.lua | 2 |
| test_foreverdb_loads.lua | 3 |
| Skipped | 1 |
| **Total** | **756** |
