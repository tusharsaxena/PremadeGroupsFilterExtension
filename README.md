# Premade Groups Filter Extension (Retail)

![WoW](https://img.shields.io/badge/WoW-Midnight_12.1.5-purple)
![CurseForge Version](https://img.shields.io/curseforge/v/1736636)
![License](https://img.shields.io/badge/License-MIT-orange)
![Standard](https://img.shields.io/badge/Ka0s-WoW_Addon_Standard-yellow)
![Tests](https://img.shields.io/badge/Tests-639%2F639_passing-green)

A small companion to [Premade Groups Filter](https://www.curseforge.com/wow/addons/premade-groups-filter)
for Mythic+. You type the key level you want to push (or let Smart pick it), and it ticks every
dungeon you haven't timed at that level yet. It can also narrow the list to leaders from the server
regions you pick and to the playstyles you want, hide groups that already have your spec or your
class in your role, ask for a leader who has timed the dungeon, and drop old listings. One Apply
button sets all of it in Premade Groups Filter and runs the search. It also shows each listing's
server region in the Group Finder, in colors you choose, so you no longer need PremadeRegions.

It doesn't replace Premade Groups Filter's filtering. It sets the same checkboxes and the same
advanced filter you could set by hand, so you can always see and edit what it did. Premade Groups
Filter has to be installed; without it this addon doesn't load. The panel and the debug console
come in nine skins, or in your EllesmereUI theme.

Retail only. Mythic+ and Premade Groups Filter, the two things it builds on, don't exist on WoW
Forever.

## Screenshots

**_Classic Skin_**

![Classic Skin](https://media.forgecdn.net/attachments/2034/686/screenshot-01-png.png)

**_EllesmereUI Skin_**

![EllesmereUI Skin](https://media.forgecdn.net/attachments/2034/687/screenshot-02-png.png)

**_Addon in Action_**

![Addon in Action](https://media.forgecdn.net/attachments/2034/688/screenshot-03-png.png)

## Usage

Open Premade Groups Filter's dialog on the dungeon category during a Mythic+ search. The panel sits
right under it and follows it: switch category, minimize or close the dialog and the panel goes too.
Click the panel's title strip, or the chevron at its top right, to fold it down when it's in the way;
the gear beside the chevron opens this addon's settings.

Type a key level, or leave **Smart** ticked and the addon picks the lowest level where at least one
dungeon is still untimed. The panel lists your best timed level in each dungeon this season. The ones
you still need stand out in the skin's accent color (gold on Ka0s Default) and the rest are grayed. Set regions, playstyle, composition and the rest (hover any option to
see what it does), then press **Apply**: Premade Groups Filter's dungeon checkboxes and advanced
filter update and the search runs. **Clear** takes the extension's part back out, puts the dungeon
checkboxes back as you had them before Apply, and leaves your own text alone. `/pgfe apply` and
`/pgfe clear` do the same as the buttons, so they work in a macro. Addons can't type into the Group
Finder's search box, so the panel shows the key range (`14-14`, say) in **Copy into search box**.
Click it, press Ctrl+C, then Enter to jump to the search box, then Ctrl+V and Enter.

Filter choices are saved per character, and presets load on any character; the preset you last
picked stays selected after a reload. **Use the extension's filters**, the panel's first box, switches
the filtering off without turning the addon off. The region tags in the Group Finder have their own
tab, Settings → General → **Region tags**: switch them off there, or give each region its own color
and check it in the preview line above the pickers.

To look at the panel without the Group Finder, type `/pgfe test`, tick **Test mode** on the Master
controls tab, or pick it from the minimap button's right-click menu. The panel shows on its own in
the middle of the screen with your current filters until you turn test mode off, or until combat
starts. An amber strip under its title says it is in test mode (right-click the strip to end it), and
folded down the title itself starts with *Test mode*. **Apply** and **Clear** stay grayed out there,
because they need Premade Groups Filter's window; open it and the panel docks under it as usual.

The panel and the debug console wear one of nine Ka0s skins, picked when you first log in or later on
Settings → General → **Skin**. `/pgfe skin`, or **Open skin selector** on the minimap button's menu,
opens the skin picker at any time: hover or select a skin to preview it on the panel, which the
picker shows on its own in test mode when the Group Finder is closed (the eye turns that test mode on
or off), then press **Apply** to keep it, or close the picker to put everything back. The Skin tab
also sets the font, the bar texture and where text gets an outline, with each font in the list drawn
in its own face, and can copy your choice to every other Ka0s addon. Every profile starts on Ka0s
Default; pick **WoW Default** for the game's own look. The settings pages stay in the game's look
unless you untick **Ignore settings panel** there. If you use EllesmereUI, pick it as the skin source
on the same tab and the panel takes your EllesmereUI theme once EllesmereUI's third-party skinning is
on for this addon (the tab shows what's missing). Premade Groups Filter has its own EllesmereUI
[skin](https://www.curseforge.com/wow/addons/premade-groups-filter-ellesmereui) for its window, and
the bottom of the Skin tab says whether you have it.

Everything else is on this addon's page under Settings → AddOns, which `/pgfe` opens; `/pgfe help`
(or `/premadegroupsfilterextension help`) lists the commands.

## How the filtering works

- The addon reads your season's dungeons and your best timed run in each one from the game.
- Every dungeon you haven't timed at your chosen level gets ticked in Premade Groups Filter, and the rest get unticked. Premade Groups Filter passes that list on to the game's own dungeon filter. The addon remembers how you had the checkboxes, so Clear can put them back.
- Your other choices become a short block in Premade Groups Filter's advanced filter. The block is marked with comments, so you can see where it starts and ends, and anything you wrote yourself still applies on top of it.
- For each group in the results, the addon adds a few values Premade Groups Filter doesn't have on its own: the leader's server region, and whether the group already has your spec or your class in your role. The filter block uses those.
- Apply then presses Premade Groups Filter's search button for you.

## FAQ

| Question | Answer |
|----------|--------|
| Can it fill in the search box for me? | No. The game blocks addons from typing into it, and a listing's title is hidden from addons, so the key level can't be filtered any other way. Click the Copy into search box field, then Ctrl+C, Enter, Ctrl+V, Enter. |
| Can it filter on the leader's item level? | No. The game only tells addons the item level a group *requires*, not the leader's. For the leader's M+ rating, use Premade Groups Filter's own M+ Rating row. |
| Do I need PremadeRegions? | No, this addon replaces it. It shows each listing's server region in front of the dungeon name (and each applicant's in front of their name), and the region filter uses its own realm list. You can uninstall PremadeRegions; while it is still installed, this addon leaves the tags to it so you don't see two. Turn the tags off with **Show region tags in the Group Finder** under Settings → AddOns → Ka0s Premade Groups Filter Extension → General → Region tags, and pick each region's color on the same tab. |
| Why does it need Premade Groups Filter? | It works through Premade Groups Filter's own checkboxes and advanced filter, so there is nothing for it to do on its own. |
| Does it change anything I typed in the advanced filter? | No. Apply adds its own marked block around your text, and Clear removes only that block. |
| Are my settings shared between characters? | Filter choices are per character. Presets are shared by all your characters. |
| Where did the EllesmereUI skin tab go? | It is now a choice on the Skin tab: set the skin source to EllesmereUI. The tab lists anything EllesmereUI still needs. |

## Troubleshooting

| Symptom | Fix |
|---------|-----|
| The addon doesn't load | Premade Groups Filter must be installed and enabled. |
| The panel says "This Premade Groups Filter version is not supported" | Premade Groups Filter changed in an update. Report it (see below) and include your Premade Groups Filter version. |
| Apply or Clear says it can't run in combat | Wait until combat ends and press it again. |
| Apply asks you to open Premade Groups Filter on the Dungeons category | Switch Premade Groups Filter's dialog to Dungeons, then press Apply again. |
| `/pgfe apply` asks you to maximize Premade Groups Filter | Maximize Premade Groups Filter's dialog, then run it again. |
| The Apply button is grayed out, or `/pgfe apply` says the extension's filters are off | Apply stays off while the filters are off. Tick **Use the extension's filters** (the panel's first box), then apply again. |
| Apply and Clear are grayed out and the panel has an amber strip | The panel is in test mode. Right-click the strip, or type `/pgfe test`, then open Premade Groups Filter on Dungeons. |
| `/pgfe test` says test mode is not available in combat | Try again once combat ends. |
| Apply says the advanced filter would exceed 2000 characters | Shorten your own text in Premade Groups Filter's advanced filter, then press Apply again. |
| The panel says season data is loading | The game sends it a few seconds after login. Wait, then look again. |
| Apply says your advanced filter has a -- comment after other text | Premade Groups Filter joins the advanced filter's lines into one, so a comment at the end of a line would cut off the rest. Move the comment onto its own line, then press Apply. |
| Apply says the [pgfe] block is damaged | The lines between the `-- [pgfe]` markers in the advanced filter were changed by hand. Delete the block, markers included, and press Apply again. |
| Something looks wrong and I want to report it | Follow [Reporting a bug](#reporting-a-bug) below. |

## Reporting a bug

- Type `/pgfe debug on` and reproduce the bug.
- Type `/pgfe diagnostics`.
- If the debug window isn't open, open it with `/pgfe debug`. Press **Copy**, copy the entire output, and include it with your bug report.

The report is added after the debug trace in the same window, so one copy carries both.

## Issues and feature requests

Bugs, ideas and planned work all go in the GitHub issue tracker:
[https://github.com/tusharsaxena/PremadeGroupsFilterExtension/issues](https://github.com/tusharsaxena/PremadeGroupsFilterExtension/issues).
Please file reports there rather than in comments, so nothing gets lost.

## Version History

| Version | Date | Highlights |
|---------|------|------------|
| Unreleased | Unreleased | - Nine skins for the filter panel and the debug console, chosen in a skin picker at first login, with `/pgfe skin` or the minimap button's menu, or on the new Skin tab under Settings → General<br>- The Skin tab also sets the font, the bar texture and the font outline, can copy your choice to every Ka0s addon, and can keep the settings pages in the game's look<br>- EllesmereUI is now a skin source on the Skin tab and replaces the old EllesmereUI skin tab; the panel no longer needs Premade Groups Filter's own EllesmereUI skin to take your theme<br>- Test mode: `/pgfe test`, the Test mode box on the Master controls tab or the minimap button's menu shows the filter panel on its own, marked by an amber strip, so you can look at it without the Group Finder<br>- Region tags have their own tab under Settings → General, with a color picker for every region, a preview line and a button to reset the colors<br>- Renamed: Show server regions in the Group Finder is now Show region tags in the Group Finder (moved from the Filters tab to the Region tags tab), Toggle PGF Extension Filters is now Use the extension's filters, and Max group age is now Maximum group age<br>- Clear puts Premade Groups Filter's dungeon checkboxes back as you had them before Apply<br>- A chevron and a settings gear on the panel's title bar, and the panel's tooltips open beside it<br>- The selected preset stays selected across reloads and logins<br>- Apply stops and explains when a -- comment sits after other text in your advanced filter, instead of cutting off the rest of it<br>- Clear in combat now says it can't clear, instead of showing Apply's message |
| 1.0.0 | 2026-10-10 | - First release: a panel under Premade Groups Filter's dialog that ticks every dungeon you haven't timed at your key level, with Smart to pick the level for you<br>- Filters for server region, playstyle and group composition, an experienced-leader filter and a maximum group age<br>- Presets that store a setup under a name for any character, and a toggle that switches the filtering off without turning the addon off<br>- Server-region tags on Group Finder listings and applicants, which replace PremadeRegions<br>- An optional EllesmereUI look for the panel when EllesmereUI skins Premade Groups Filter's dialog |

## Credits

The addon extends [Premade Groups Filter](https://www.curseforge.com/wow/addons/premade-groups-filter)
by Bernhard Saumweber. PremadeRegions was the reference for the realm-to-region list.

The addon's icons come from [Open Iconic](https://github.com/iconic/open-iconic) by Waybury (MIT):
the debug console's clear, copy and close buttons, the skin picker's settings gear and preview eye,
the panel's collapse and expand chevrons and its settings gear, and the small marks drawn beside
skinned controls. Only the icons the addon draws are shipped, with their license text beside them.
