local _, NS = ...
-- locales/enUS.lua — NS.L and its metatable fallback; the key IS the English source string.
--
-- Canonical locale (localization-§1). An unknown key answers itself, so a string added to the code
-- before it is added here still renders in English rather than as nil. Input side (localization-§4):
-- game data is matched on stable ids and tokens (cmID, specID, classFile, role tokens), never on a
-- localized display string.

-- The brand, typed once (PGE-52): this is the TOC's first authored file, so every later file reads
-- NS.BRAND at load. A proper name, never translated.
NS.BRAND = "Ka0s Premade Groups Filter Extension"
-- The name a window's title bar reads, without the brand word (standalone-windows, *Title text*;
-- WT-PGFE, owner ruling 2026-12-18): the attached panel and the debug console. NS.BRAND keeps Ka0s
-- for the settings category, the launcher, the skin owner label and the diagnostics markers.
NS.BRAND_SHORT = "Premade Groups Filter Extension"

local L = setmetatable({}, {
    __index = function(_, k) return k end,
})
NS.L = L

-- Settings panel and landing page
L["Slash Commands"] = "Slash Commands"
L["Profiles"]       = "Profiles"
L["Filters"]        = "Filters"        -- the General page's second tab (settings/Panel.lua)
L["General"]        = "General"        -- the settings page's name (settings/Panel.lua)
L["The filter options are on the panel under Premade Groups Filter's window: open the Group Finder, choose Dungeons, and it appears below PGF's filters."] =
    "The filter options are on the panel under Premade Groups Filter's window: open the Group Finder, choose Dungeons, and it appears below PGF's filters."
L["Reset this profile to the addon's defaults? Everything you have configured or added in it is discarded \226\128\148 your other profiles are not affected."] =
    "Reset this profile to the addon's defaults? Everything you have configured or added in it is discarded \226\128\148 your other profiles are not affected."
L["all settings reset to defaults"] = "all settings reset to defaults"

-- Slash command descriptions (NS.COMMANDS)
L["List available commands"] = "List available commands"
L["Open the %s settings panel"] = "Open the %s settings panel"
L["Choose a skin: open the skin picker"] = "Choose a skin: open the skin picker"
L["Test mode: show the filter panel on its own, without the Group Finder \226\128\148 `/pgfe test on|off`"] =
    "Test mode: show the filter panel on its own, without the Group Finder \226\128\148 `/pgfe test on|off`"
L["|cffFFFF00%s|r takes on, off or nothing: |cffFFFF00%s|r."] =
    "|cffFFFF00%s|r takes on, off or nothing: |cffFFFF00%s|r."
L["Here it shows the filter panel on its own in the middle of the screen, with your current filters. Apply and Clear need Premade Groups Filter's window, so they wait until you open it."] =
    "Here it shows the filter panel on its own in the middle of the screen, with your current filters. Apply and Clear need Premade Groups Filter's window, so they wait until you open it."
L["Enable the addon"]  = "Enable the addon"
L["Disable the addon"] = "Disable the addon"
L["Print the addon version"] = "Print the addon version"
L["List every setting and its current value"] = "List every setting and its current value"
L["Print a setting's current value — `/pgfe get <path>`"] =
    "Print a setting's current value — `/pgfe get <path>`"
L["Set a setting — `/pgfe set <path> <value>` (try /pgfe list)"] =
    "Set a setting — `/pgfe set <path> <value>` (try /pgfe list)"
L["Reset one setting to its default — `/pgfe reset <path>`"] =
    "Reset one setting to its default — `/pgfe reset <path>`"
L["Reset every setting to defaults"] = "Reset every setting to defaults"
L["List profiles, or switch to one: profile <name>"] =
    "List profiles, or switch to one: profile <name>"
L["Open/close the debug window — `/pgfe debug on|off` toggles logging"] =
    "Open/close the debug window — `/pgfe debug on|off` toggles logging"
L["Write the diagnostics report to the debug console"] =
    "Write the diagnostics report to the debug console"
L["Apply the filter options to Premade Groups Filter and search"] =
    "Apply the filter options to Premade Groups Filter and search"
L["Remove this addon's block from the Advanced Filter Expression"] =
    "Remove this addon's block from the Advanced Filter Expression"

-- Apply / Clear messages (modules/Apply.lua; the key is a message id, the value its format)
L.MSG_COMBAT       = "Cannot apply in combat."
L.MSG_COMBAT_CLEAR = "Cannot clear in combat."
L.MSG_NO_PGF       = "Premade Groups Filter is missing or changed (%s not found); nothing was applied."
L.MSG_NOT_DUNGEONS = "Open Premade Groups Filter on the Dungeons category first; nothing was applied."
L.MSG_MINIMIZED    = "Maximize the Premade Groups Filter dialog first; nothing was applied."
L.MSG_LOADING      = "Mythic+ season data is still loading; try again in a moment."
L.MSG_ALL_TIMED    = "Every dungeon is already timed at +%d; nothing to target."
L.MSG_BAD_LEVEL    = "Key level must be a whole number from 2 to 40."
L.MSG_BAD_AGE      = "Maximum age must be a whole number of minutes from 1 to 240."
L.MSG_DAMAGED      = "The [pgfe] block in the Advanced Filter Expression is damaged; fix or delete it by hand."
L.MSG_INLINE_COMMENT = "Your Advanced Filter Expression has a -- comment after other text on a line; move it onto its own line, then Apply."
L.MSG_TOOLONG      = "The Advanced Filter Expression would exceed 2000 characters; nothing was applied."
L.MSG_APPLIED      = "Applied: %d dungeon(s) targeted, key range %s."
L.MSG_APPLIED_NO_TARGETING = "Applied (dungeon checkboxes left as they were)."
L.MSG_CLEARED      = "Removed this addon's block from the Advanced Filter Expression."
L.MSG_INACTIVE     = "The extension's filters are off; tick Enable the extension's filters first."

-- The leader blocklist (modules/Blocklist.lua, settings/Blocklist.lua, settings/Slash.lua; PGFE-3)
L.MENU_BLOCK_LEADER    = "Block leader (PGFE)"
L.MENU_UNBLOCK_LEADER  = "Unblock leader (PGFE)"
L.TOOLTIP_BLOCKED      = "Blocked by PGFE"
-- The Blocked Leaders page's General tab previews that line under this lead-in (TS-1 of
-- docs/test-sim/2026-12-14/)
L.BLOCKED_TOOLTIP_PREVIEW = "A blocked leader's listing ends its tooltip with:"
L.MSG_BLOCKED          = "Blocked %s. Groups they lead are hidden while Hide blocked leaders is on."
L.MSG_UNBLOCKED        = "Unblocked %s."
L.MSG_BLOCK_ALREADY    = "%s is already blocked."
L.MSG_BLOCK_NOT_LISTED = "%s is not on your blocklist."
L.MSG_BLOCK_BAD_NAME   = "Type a character name as Name or Name-Realm."
L.MSG_BLOCKLIST_EMPTY  = "No leaders are blocked."
L.BLOCKLIST_LINE       = "%s  (added %s)"
L.BLOCKLIST_LINE_NOTE  = "%s  (added %s): %s"
L.BLOCKLIST_COUNT      = "%d blocked leader(s):"
L.HIDE_BLOCKED         = "Hide blocked leaders"
L.HIDE_BLOCKED_TOOLTIP = "Hide every group whose leader is on your blocklist. The filter is part of this addon's block in Premade Groups Filter's Dungeons filter, so Apply once on the Dungeons panel; after that, blocking or unblocking a leader takes effect at once. Off: blocked leaders' groups show again, still marked Blocked by PGFE in their tooltip. They also show while the filters are off on the General page > Filters. The list itself is kept. Default: on."
L["Blocked Leaders"]   = "Blocked Leaders"   -- the settings sub-page's name (Title Case, a sidebar page)
L["Blocked leaders"]   = "Blocked leaders"   -- its list tab
L["The blocklist is shared by every character on your account. Right-click a group in the Group Finder and choose Block leader (PGFE) to add its leader, or add one on the Blocked leaders tab. On a category other than Dungeons, add  not pgfe_blocked  to Premade Groups Filter's Advanced filter yourself to hide them there too."] =
    "The blocklist is shared by every character on your account. Right-click a group in the Group Finder and choose Block leader (PGFE) to add its leader, or add one on the Blocked leaders tab. On a category other than Dungeons, add  not pgfe_blocked  to Premade Groups Filter's Advanced filter yourself to hide them there too."
L["Block a leader"]    = "Block a leader"
L["Name-Realm"]        = "Name-Realm"
L["Note"]              = "Note"
L["Block"]             = "Block"
L["Remove"]            = "Remove"
L["The leader's character name, as Name-Realm. A name with no realm is on your own realm."] =
    "The leader's character name, as Name-Realm. A name with no realm is on your own realm."
L["Why you blocked them, for your own reference. Optional."] =
    "Why you blocked them, for your own reference. Optional."
L["Add this leader to the blocklist."] = "Add this leader to the blocklist."
L["Take this leader off the blocklist. Their groups show again."] =
    "Take this leader off the blocklist. Their groups show again."
L["Your note for this leader. Press Enter or click Save to keep it."] =
    "Your note for this leader. Press Enter or click Save to keep it."
L["No leaders are blocked yet. Right-click a group in the Group Finder and choose Block leader (PGFE), or type a name above."] =
    "No leaders are blocked yet. Right-click a group in the Group Finder and choose Block leader (PGFE), or type a name above."
L["Restore every Blocked Leaders setting on this profile to its default: Hide blocked leaders. The blocklist itself is kept."] =
    "Restore every Blocked Leaders setting on this profile to its default: Hide blocked leaders. The blocklist itself is kept."
L["Block a group leader: their groups are hidden \226\128\148 `/pgfe block Name-Realm [note]`"] =
    "Block a group leader: their groups are hidden \226\128\148 `/pgfe block Name-Realm [note]`"
L["Take a leader off the blocklist \226\128\148 `/pgfe unblock Name-Realm`"] =
    "Take a leader off the blocklist \226\128\148 `/pgfe unblock Name-Realm`"
L["Write the blocked leaders to the debug console"] = "Write the blocked leaders to the debug console"
L["|cffFFFF00%s|r takes a character name: |cffFFFF00%s|r."] = "|cffFFFF00%s|r takes a character name: |cffFFFF00%s|r."

-- The attached panel (modules/Panel.lua; the key is a widget id, the value its text)
L.PANEL_TITLE           = NS.BRAND_SHORT
L.PANEL_COLLAPSE_TIP    = "Collapse"
L.PANEL_EXPAND_TIP      = "Expand"
L.PANEL_SETTINGS_TIP    = "Open settings"
-- The test mode (modules/Panel.lua, settings/Slash.lua; R7-PG)
L.TEST_MODE_ON          = "Test mode on: the filter panel shows on its own until you turn it off with /pgfe test. Apply and Clear wait for Premade Groups Filter's window."
L.TEST_MODE_OFF         = "Test mode off."
L.TEST_MODE_COMBAT      = "Test mode is not available in combat."
L.TEST_MODE_COMBAT_END  = "Test mode ended: combat started."
L.TEST_MODE_NO_DIALOG   = "Test mode is unavailable: Premade Groups Filter's window was not found."
L.TEST_MODE_APPLY_TOOLTIP = "Test mode: Premade Groups Filter's window is not showing its Dungeons filters, so there is nothing to search with. Open the Group Finder on Dungeons to apply these filters."
L.TEST_MODE_CLEAR_TOOLTIP = "Test mode: Premade Groups Filter's window is not showing its Dungeons filters, so there is no filter to clear. Open the Group Finder on Dungeons to clear it."
-- The panel alone's marker (preview-mode, *Where the strip sits*; TS-1): the strip's line and its
-- right-click entry, and the collapsed title's mode word, first, so a narrow band truncates the brand
-- rather than the word (%s is L.PANEL_TITLE).
L.TEST_STRIP            = "Test mode: the panel on its own, with your current filters"
L.TEST_STRIP_END        = "End test mode"
L.PANEL_TITLE_TEST      = "Test mode: %s"
L.PGF_UNSUPPORTED       = "This Premade Groups Filter version is not supported (%s not found)."
L.FILTERS_ACTIVE        = "Enable the extension's filters"
L.FILTERS_ACTIVE_TOOLTIP = "Turn the extension's filters on. While they are off, Apply is unavailable and this addon's block is out of Premade Groups Filter's advanced filter; your own text there is kept. Turning them off with the Dungeons filters open also puts the dungeon checkboxes back the way they were before you pressed Apply, and turning them on there writes the filters again. The same box is on the filter panel and on the General page > Filters. It does not turn the addon itself off. Default: on."
L.COMPOSITION           = "Composition"
L.SHOW_REGION_TAGS      = "Show region tags in the Group Finder"
L.SHOW_REGION_TAGS_TOOLTIP = "Put the group leader's region tag (OCE, LA, CHI, ENG, GER, ...) in front of each Group Finder listing, and each applicant's tag in front of their name. Does nothing while PremadeRegions is loaded, which shows the same tag. Default: on."
L.COMPOSITION_TOOLTIP   = "Hide groups that already have someone like you. Pick which from the dropdown; with Any, no group is hidden for its composition."
L.COMPOSITION_SELECT_TOOLTIP = "Tick one or both. Each one hides more groups. Any: no composition filter."
L.KEY_TARGETING         = "Untimed dungeons at key level"
L.KEY_TARGETING_TOOLTIP = "On Apply, tick every season dungeon you haven't timed at the key level and untick the rest. Off: Premade Groups Filter's dungeon checkboxes are left as they are."
L.LEVEL_TOOLTIP         = "The key level to push, a whole number from 2 to 40, kept on Enter. The line below shows your best timed level in each dungeon: gold ones are still untimed at this level."
L.SMART                 = "Smart"
L.SMART_TOOLTIP         = "Let the addon pick the key level: the lowest level at which at least one season dungeon is still untimed (your lowest best timed level + 1). While ticked, the level box is locked and follows your season bests."
L.READOUT_LOADING       = "Mythic+ season data loading\226\128\166"
L.REGIONS               = "Server regions"
L.REGIONS_UNSUPPORTED   = "Not available here"
L.NO_SAME_SPEC          = "No one with my spec"
L.NO_SAME_SPEC_TOOLTIP  = "Hide groups that already have a player with your specialization."
L.NO_SAME_CLASSROLE     = "No one with my class + role"
L.NO_SAME_CLASSROLE_TOOLTIP = "Hide groups that already have a player of your class in your role, whatever their spec."
L.EXPERIENCED_LEADER    = "Experienced leader"
L.LEADER_TOOLTIP        = "Only groups whose leader has timed this dungeon at the key level or higher."
L.REGIONS_TOOLTIP       = "Only groups whose leader plays on a realm in a selected region. Any (none or all selected) lets every region through."
L.REGIONS_SELECT_TOOLTIP = "Pick the server regions to keep. Any means every region."
L.PLAYSTYLE             = "Playstyle"
L.PLAYSTYLE_TOOLTIP     = "Only groups listed with a selected playstyle. Any (none or all selected) lets every playstyle through."
L.PLAYSTYLE_SELECT_TOOLTIP = "Pick the playstyles to keep. Any means every playstyle."
-- One line per server region (modules/Panel.lua, the region menu's entries; keyed by region key)
L.REGION_TIP_OCE        = "Oceanic realms, in the Sydney data center."
L.REGION_TIP_LA         = "US realms in the Los Angeles data center."
L.REGION_TIP_CHI        = "US realms in the Chicago data center."
L.REGION_TIP_MEX        = "The Latin American (Spanish) realms."
L.REGION_TIP_BZL        = "The Brazilian (Portuguese) realms."
L.REGION_TIP_ENG        = "English-language realms."
L.REGION_TIP_GER        = "German-language realms."
L.REGION_TIP_FRA        = "French-language realms."
L.REGION_TIP_ITA        = "Italian-language realms."
L.REGION_TIP_SPA        = "Spanish-language realms."
L.REGION_TIP_POR        = "Portuguese-language realms."
L.REGION_TIP_RUS        = "Russian-language realms."

-- The General page's Region tags tab (settings/Panel.lua)
L["Region tags"] = "Region tags"
L["Americas and Oceania (US realms)"] = "Americas and Oceania (US realms)"
L["Europe (EU realms)"] = "Europe (EU realms)"
-- One color picker label per region bucket (keyed by region key); the tag text itself is
-- NS.Regions.LABELS, unchanged, which the Group Finder and the attached panel draw.
L.REGION_PICKER_OCE = "OCE \226\128\148 Oceanic"
L.REGION_PICKER_LA = "LA \226\128\148 Los Angeles"
L.REGION_PICKER_CHI = "CHI \226\128\148 Chicago"
L.REGION_PICKER_MEX = "MEX \226\128\148 Latin America"
L.REGION_PICKER_BZL = "BZL \226\128\148 Brazil"
L.REGION_PICKER_ENG = "ENG \226\128\148 English"
L.REGION_PICKER_GER = "GER \226\128\148 German"
L.REGION_PICKER_FRA = "FRA \226\128\148 French"
L.REGION_PICKER_ITA = "ITA \226\128\148 Italian"
L.REGION_PICKER_SPA = "SPA \226\128\148 Spanish"
L.REGION_PICKER_POR = "POR \226\128\148 Portuguese"
L.REGION_PICKER_RUS = "RUS \226\128\148 Russian"
L.REGION_COLOR_TOOLTIP  = "The color of this region's tag in the Group Finder. Click the swatch to change it. Needs Show region tags in the Group Finder."
L["Reset region tag colors"] = "Reset region tag colors"
L["Put every region tag back to its default color. Your other settings are not touched."] =
    "Put every region tag back to its default color. Your other settings are not touched."
-- One line per playstyle (the playstyle menu's entries; keyed by PGF's playstyle keyword)
L.PLAYSTYLE_TIP_LEARNING    = "Groups learning the dungeon or the level: expect a slower run with explanations."
L.PLAYSTYLE_TIP_RELAXED     = "Groups that care more about finishing the key than beating the timer."
L.PLAYSTYLE_TIP_COMPETITIVE = "Groups aiming to time the key, who expect you to know the route."
L.PLAYSTYLE_TIP_CARRY       = "Groups offering to carry players through the key."
-- Fallbacks for the game's GROUP_FINDER_GENERAL_PLAYSTYLE1..4 (modules/Panel.lua playstyleLabels)
L.PLAYSTYLE_LEARNING    = "Learning"
L.PLAYSTYLE_RELAXED     = "Relaxed"
L.PLAYSTYLE_COMPETITIVE = "Competitive"
L.PLAYSTYLE_CARRY       = "Carry Offered"
L.SELECT_ANY            = "Any"
L.SELECT_ANY_TOOLTIP    = "No filter: every option passes. Ticking every option means the same."
L.SELECT_COUNT          = "%d selected"
L.MAX_AGE               = "Maximum group age"
L.MAX_AGE_TOOLTIP       = "Hide listings older than this many minutes."
L.AGE_BOX_TOOLTIP       = "Minutes, a whole number from 1 to 240, kept on Enter."
L.MINUTES               = "min"
L.PRESETS               = "Presets"
L.PRESETS_TOOLTIP       = "Load a saved set of filter options, with Premade Groups Filter's own Dungeons settings when the preset holds them. Presets are shared by all your characters; the options themselves are per character."
L.PRESET_NONE           = "Presets"
L.PRESET_EMPTY          = "No presets saved"
L.SAVE                  = "Save"
L.SAVE_TOOLTIP          = "Overwrite the selected preset with the current filter options and Premade Groups Filter's own Dungeons settings."
L.SAVE_AS               = "Save as"
L.SAVE_AS_TOOLTIP       = "Save the current filter options and Premade Groups Filter's own Dungeons settings as a preset under a new name (an existing name is overwritten)."
L.DELETE                = "Delete"
L.DELETE_TOOLTIP        = "Delete the selected preset, after confirming."
L.CANCEL                = "Cancel"
L.APPLY                 = "Apply"
L.APPLY_TOOLTIP         = "Set these filters in Premade Groups Filter (its dungeon checkboxes and advanced filter), then search."
L.CLEAR                 = "Clear"
L.CLEAR_TOOLTIP         = "Remove this addon's block from Premade Groups Filter's advanced filter. It keeps your own text there and puts the dungeon checkboxes back the way they were before you pressed Apply."
L.COPY_SEARCH           = "Copy into search box"
L.COPY_SEARCH_TOOLTIP   = "The game blocks addons from typing into the Group Finder search box, and a listing's title is hidden from addons, so the key level can't be filtered any other way. Copy it yourself: click this box to select the text, press Ctrl+C, then Enter to jump to the search box, then Ctrl+V and Enter."
L.PRESET_SAVE_AS_PROMPT = "Save the current filter options as a preset named:"
L.PRESET_DELETE_CONFIRM = "Delete the preset \"%s\"?"
L.PRESET_SAVED          = "Saved preset \"%s\"."
L.PRESET_DELETED        = "Deleted preset \"%s\"."
L.PRESET_BAD_NAME       = "A preset needs a name."
-- A preset's Premade Groups Filter part (modules/Presets.lua, PGFE-27): one note after a save or load
L.MSG_PRESET_PGF_MISSING     = "Premade Groups Filter is missing or changed (%s not found), so its own settings were skipped; only the extension's options were used."
L.MSG_PRESET_PGF_NOT_DUNGEONS = "Premade Groups Filter is not on the Dungeons category, so its own settings were skipped; only the extension's options were used."
L.MSG_PRESET_PGF_COMBAT      = "Premade Groups Filter's own settings cannot be loaded in combat, so they were skipped; only the extension's options were loaded."
L.MSG_PRESET_PGF_NONE        = "Preset \"%s\" was saved without Premade Groups Filter's settings, so they were left as they were."
L.MSG_PRESET_PGF_DAMAGED     = "Premade Groups Filter's advanced filter has a damaged [pgfe] block, so the preset left the advanced filter out."

-- Library-absent and diagnostics lines
L["%s is unavailable: the LibKa0s library did not load."] =
    "%s is unavailable: the LibKa0s library did not load."
L["Diagnostic report written to the debug console: %d lines. Use Copy to share it."] =
    "Diagnostic report written to the debug console: %d lines. Use Copy to share it."
L["Diagnostic report: %d lines written to the debug console, %d to come."] =
    "Diagnostic report: %d lines written to the debug console, %d to come."
-- The LibKa0s-absent cause clause (core/CoreSetup.lua; %s is the brand) and what each seam says it costs
L["The LibKa0s library is missing from this installation of %s (expected in libs/LibKa0s)"] =
    "The LibKa0s library is missing from this installation of %s (expected in libs/LibKa0s)"
L["%s; running on reduced built-in fallbacks."] = "%s; running on reduced built-in fallbacks."
L["%s, so the settings CLI is unavailable."] = "%s, so the settings CLI is unavailable."
L["%s, so the debug console window is unavailable."] = "%s, so the debug console window is unavailable."
L["%s, so there is no minimap button and no broker plugin."] =
    "%s, so there is no minimap button and no broker plugin."
L["%s, so the settings panel is unavailable."] = "%s, so the settings panel is unavailable."
-- The library-absent debug console stub (core/DebugLogSetup.lua)
L["debug logging |cff40ff40ON|r"] = "debug logging |cff40ff40ON|r"
L["debug logging |cffff4040OFF|r"] = "debug logging |cffff4040OFF|r"
L["Debug console"] = "Debug console"

-- Slash host lines (settings/Slash.lua; the verb tokens are %s arguments)
L["unknown command '%s'"] = "unknown command '%s'"
L["v%s slash commands"] = "v%s slash commands"
L["Settings panel is not available."] = "Settings panel is not available."
-- slash-commands-§7 "Which refusal, by hold": the collection's wording, verbatim (PGE-12)
L["Not available during a performance capture."] = "Not available during a performance capture."
L["Debug console not ready yet"] = "Debug console not ready yet"
L["|cffFFFF00%s|r takes a setting path: |cffFFFF00%s|r (try |cffFFFF00%s|r). To reset everything: |cffFFFF00%s|r."] =
    "|cffFFFF00%s|r takes a setting path: |cffFFFF00%s|r (try |cffFFFF00%s|r). To reset everything: |cffFFFF00%s|r."

-- The Skin tab's own EllesmereUI condition (settings/Panel.lua SKIN_TAB), naming the folder as
-- EllesmereUI's Third-Party Addons list shows it
L["PremadeGroupsFilterExtension is on in EllesmereUI's Third-Party Addons list"] =
    "PremadeGroupsFilterExtension is on in EllesmereUI's Third-Party Addons list"
L["In EllesmereUI's Third-Party Addons list, turn on PremadeGroupsFilterExtension."] =
    "In EllesmereUI's Third-Party Addons list, turn on PremadeGroupsFilterExtension."

-- The Filters tab's pointer to Premade Groups Filter's own EllesmereUI skin (settings/Panel.lua
-- PGF_SKIN_TEXT), by state, and the link box's label
L["Premade Groups Filter - EllesmereUI Skin is loaded, so Premade Groups Filter's window can match this panel under the EllesmereUI skin source."] =
    "Premade Groups Filter - EllesmereUI Skin is loaded, so Premade Groups Filter's window can match this panel under the EllesmereUI skin source."
L["Premade Groups Filter - EllesmereUI Skin is not installed"] =
    "Premade Groups Filter - EllesmereUI Skin is not installed"
L["Install it from CurseForge (copy the link below), then restart the game."] =
    "Install it from CurseForge (copy the link below), then restart the game."
L["Premade Groups Filter - EllesmereUI Skin is installed but disabled"] =
    "Premade Groups Filter - EllesmereUI Skin is installed but disabled"
L["Enable it in the AddOns list, then reload."] =
    "Enable it in the AddOns list, then reload."
L["Get Premade Groups Filter - EllesmereUI Skin (select, then Ctrl+C):"] =
    "Get Premade Groups Filter - EllesmereUI Skin (select, then Ctrl+C):"

-- The skin seam (core/SkinSetup.lua): the source row's two values and the reload line, then the
-- Skin tab's schema rows (settings/Panel.lua SKIN_ROWS), each label followed by its tooltip
L["Ka0s skins"] = "Ka0s skins"
L["EllesmereUI"] = "EllesmereUI"
L["Reload your interface (/reload) to finish changing the skin."] =
    "Reload your interface (/reload) to finish changing the skin."
L["Skin source"] = "Skin source"
L["Where this addon's look comes from: the Ka0s skin chosen below, or EllesmereUI."] =
    "Where this addon's look comes from: the Ka0s skin chosen below, or EllesmereUI."
L["Skin"] = "Skin"
L["The Ka0s skin this addon wears. Changes every window and panel right away."] =
    "The Ka0s skin this addon wears. Changes every window and panel right away."
L["Ignore settings panel"] = "Ignore settings panel"
L["Keep this addon's settings panel in the game's own look. Its windows still wear the skin."] =
    "Keep this addon's settings panel in the game's own look. Its windows still wear the skin."
L["Ignore fonts"] = "Ignore fonts"
L["Keep every font in this addon as the game draws it. The skin still colors the text."] =
    "Keep every font in this addon as the game draws it. The skin still colors the text."
L["Font"] = "Font"
L["The font this addon's text uses, over the skin's own. Empty keeps the skin's."] =
    "The font this addon's text uses, over the skin's own. Empty keeps the skin's."
L["Texture"] = "Texture"
L["The texture this addon's bars use, over the skin's own. Empty keeps the skin's."] =
    "The texture this addon's bars use, over the skin's own. Empty keeps the skin's."
L["Font outline"] = "Font outline"
L["Where the skin outlines this addon's text: all of it, its HUD text only, or nowhere."] =
    "Where the skin outlines this addon's text: all of it, its HUD text only, or nowhere."
L["All text"] = "All text"
L["HUD text only"] = "HUD text only"
L["Off"] = "Off"
L["Skin picker seen"] = "Skin picker seen"
L["Whether the first-run skin picker was closed on this profile."] =
    "Whether the first-run skin picker was closed on this profile."
