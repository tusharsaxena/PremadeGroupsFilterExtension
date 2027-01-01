# Premade Groups Filter Extension (Retail)

![Interface](https://img.shields.io/badge/Midnight-12.1.7-purple)
![CurseForge Version](https://img.shields.io/curseforge/v/1736636)
<br>
[![License](https://img.shields.io/badge/License-MIT-orange)](LICENSE)
[![Standard](https://img.shields.io/badge/Ka0s-WoW_Addon_Standard-yellow)](https://github.com/tusharsaxena/WowAddonStandards)
[![Tests](https://img.shields.io/badge/Tests-745%2F745_passing-green)](docs/automated-tests/RESULTS.md)

![Premade Groups Filter Extension: Every Mythic+ key you still need to time, found with one Apply](https://media.forgecdn.net/attachments/2505/441/premadegroupsfilterextension-showcase-webp.webp)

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

**_Every untimed key, one Apply_**

![Every untimed key, one Apply](https://media.forgecdn.net/attachments/2505/443/premadegroupsfilterextension-showcase-01-jpg.jpg)

**_Your whole search, in one panel_**

![Your whole search, in one panel](https://media.forgecdn.net/attachments/2505/445/premadegroupsfilterextension-showcase-02-jpg.jpg)

**_Sets Premade Groups Filter, then searches_**

![Sets Premade Groups Filter, then searches](https://media.forgecdn.net/attachments/2505/447/premadegroupsfilterextension-showcase-03-jpg.jpg)

**_See where the leader plays_**

![See where the leader plays](https://media.forgecdn.net/attachments/2505/448/premadegroupsfilterextension-showcase-04-jpg.jpg)

**_Nine skins, one click_**

![Nine skins, one click](https://media.forgecdn.net/attachments/2505/450/premadegroupsfilterextension-showcase-05-jpg.jpg)

## Usage

### Getting started

Open Premade Groups Filter's dialog on the dungeon category during a Mythic+ search. The panel sits
right under it and follows it: switch category, minimize or close the dialog and the panel goes too.
Click the panel's title strip, or the chevron at its top right, to fold it down when it's in the way;
the gear beside the chevron opens this addon's settings.

Type a key level, or leave **Smart** ticked and the addon picks the lowest level where at least one
dungeon is still untimed. The panel lists your best timed level in each dungeon this season; the ones
you still need stand out in the skin's accent color (gold on Ka0s Default) and the rest are grayed.
Set regions, playstyle, composition and the rest (hover any option to see what it does), then press
**Apply**: Premade Groups Filter's dungeon checkboxes and advanced filter update and the search runs.
**Clear** takes the extension's part back out, puts the dungeon checkboxes back as you had them
before Apply, and leaves your own text alone. `/pgfe apply` and `/pgfe clear` do the same as the
buttons, so they work in a macro. Addons can't type into the Group Finder's search box, so the panel
shows the key range (`14-14`, say) in **Copy into search box**. Click it, press Ctrl+C, then Enter to
jump to the search box, then Ctrl+V and Enter.

Untick **Enable the extension's filters**, the panel's first box, to switch the filtering off without
turning the addon off. `/pgfe disable` turns the whole addon off, and `/pgfe enable` turns it back on.

### Presets

Filter choices are saved per character. The panel's **Presets** dropdown loads a saved setup on any
character: **Save as** stores the current options under a name, **Save** overwrites the selected
preset and **Delete** removes it. The preset you last picked stays selected after a reload. Saved
while Premade Groups Filter is on Dungeons, a preset also keeps that panel's own settings (M+ rating,
members and roles, difficulty, the ticked dungeons and your advanced-filter text) and puts them back
when loaded there. `/pgfe profile` lists your profiles, and `/pgfe profile Name` switches to one.

### Server regions

The region tags in the Group Finder have their own tab, Settings → General → **Region tags**: switch
them off there, or give each region its own color and check it in the preview line above the
pickers. Regions cover US and EU realms; on other portals the region filter says *Not available
here*.

### The leader blocklist

To stop seeing a leader's groups, right-click one of their listings and pick **Block leader
(PGFE)**, or type `/pgfe block Name-Realm` with an optional note after it. Their groups drop out of
the results right away, and once you've pressed Apply on the Dungeons panel, blocking or unblocking
someone needs no new Apply. A blocked leader's tooltip says *Blocked by PGFE*. The list is shared by
all your characters: Settings → **Blocked Leaders** shows it, with the date each name was added, a
note to edit and a Remove button, plus a line to block a name by hand. **Hide blocked leaders**
there shows their groups again without emptying the list. **Unblock leader (PGFE)** in the same
right-click menu, or `/pgfe unblock Name-Realm`, takes one off, and `/pgfe blocklist` writes the
list to the debug console. Only the group's leader is matched, not its members.

### Test mode

To look at the panel without the Group Finder, type `/pgfe test`, tick **Test mode** on the Master
controls tab, or pick it from the minimap button's right-click menu. The panel shows on its own in
the middle of the screen with your current filters, under an amber *Test mode* strip (right-click it
to end test mode), until you turn it off or combat starts. **Apply** and **Clear** stay grayed out,
because they need Premade Groups Filter's window; open it and the panel docks under it as usual.

### Skins

The panel and the debug console wear one of nine Ka0s skins, picked when you first log in.
`/pgfe skin`, or **Open skin selector** on the minimap button's menu, opens the skin picker again:
hover or select a skin to preview it on the panel (shown on its own in test mode when the Group
Finder is closed; the eye turns that off and on), then press **Apply** to keep it, or close the
picker to put everything back. Every profile starts on Ka0s Default; pick **WoW Default** for the
game's own look. Settings → General → **Skin** also sets the font, the bar texture and where text
gets an outline, copies your choice to every other Ka0s addon, and dresses the settings pages if you
untick **Ignore settings panel**. If you use EllesmereUI, pick it as the skin source there and the
panel takes your EllesmereUI theme once EllesmereUI's third-party skinning is on for this addon (the
tab shows what's missing). Premade Groups Filter has its own EllesmereUI
[skin](https://www.curseforge.com/wow/addons/premade-groups-filter-ellesmereui) for its window, and
the bottom of the Skin tab says whether you have it. With both on, the panel's checkboxes match the
window's: a checked box gets the same accent-colored ring and square.

The panel and the debug console fade in and out; Settings → General → **Window** turns that off or
sets how long each fade takes. **Tool window scale** on the same tab makes the debug console, its
copy window and the skin picker larger or smaller, from half to double size. The filter panel keeps
its own size.

Everything else is on this addon's page under Settings → AddOns, which `/pgfe` (or `/pgfe config`) opens; `/pgfe help`
(or `/premadegroupsfilterextension help`) lists the commands.

## How the filtering works

- The addon reads your season's dungeons and your best timed run in each one from the game.
- Every dungeon you haven't timed at your chosen level gets ticked in Premade Groups Filter, and the rest get unticked. Premade Groups Filter passes that list on to the game's own dungeon filter. The addon remembers how you had the checkboxes, so Clear can put them back.
- Your other choices become a short block in Premade Groups Filter's advanced filter. The block is marked with comments, so you can see where it starts and ends, and anything you wrote yourself still applies on top of it.
- For each group in the results, the addon adds a few values Premade Groups Filter doesn't have on its own: the leader's server region, whether the group already has your spec or your class in your role, and whether its leader is on your blocklist. The filter block uses those.
- Your blocklist is checked the same way: the block hides any group whose leader is on it. On another Premade Groups Filter category, add `not pgfe_blocked` to its advanced filter yourself.
- Apply then presses Premade Groups Filter's search button for you.

## FAQ

| Question | Answer |
|----------|--------|
| Can it fill in the search box for me? | No. The game blocks addons from typing into it, and a listing's title is hidden from addons, so the key level can't be filtered any other way. Click the Copy into search box field, then Ctrl+C, Enter, Ctrl+V, Enter. |
| Can it filter on the leader's item level? | No. The game only tells addons the item level a group *requires*, not the leader's. For the leader's M+ rating, use Premade Groups Filter's own M+ Rating row. |
| Do I need PremadeRegions? | No, this addon replaces it. It shows each listing's server region in front of the dungeon name (and each applicant's in front of their name), and the region filter uses its own realm list. While PremadeRegions is still installed, this addon leaves the tags to it so you don't see two. The tags' switch and colors are on General → Region tags. |
| Why does it need Premade Groups Filter? | It works through Premade Groups Filter's own checkboxes and advanced filter, so there is nothing for it to do on its own. |
| Does it change anything I typed in the advanced filter? | No. Apply adds its own marked block around your text, and Clear removes only that block. |
| Are my settings shared between characters? | Filter choices are per character. Presets are shared by all your characters. |
| Do presets keep Premade Groups Filter's own settings? | Yes, for its Dungeons category: rating, members and roles, difficulty, the four boxes, the ticked dungeons and your own advanced-filter text. Save and load with the dialog on Dungeons (minimized is fine); on another category, in combat, or for a preset saved before this, only the extension's options are used and one chat line says so. |
| Where did the EllesmereUI skin tab go? | It is now a choice on the Skin tab: set the skin source to EllesmereUI. The tab lists anything EllesmereUI still needs. |

## Troubleshooting

| Symptom | Fix |
|---------|-----|
| The addon doesn't load | Premade Groups Filter must be installed and enabled. |
| The panel says "This Premade Groups Filter version is not supported" | Premade Groups Filter changed in an update. Report it (see below) and include your Premade Groups Filter version. |
| Apply or Clear says it can't run in combat | Wait until combat ends and press it again. |
| Apply asks you to open Premade Groups Filter on the Dungeons category | Switch Premade Groups Filter's dialog to Dungeons, then press Apply again. |
| `/pgfe apply` asks you to maximize Premade Groups Filter | Maximize Premade Groups Filter's dialog, then run it again. |
| The Apply button is grayed out, or `/pgfe apply` says the extension's filters are off | Apply stays off while the filters are off. Tick **Enable the extension's filters** (the panel's first box), then apply again. |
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
| 2.3.0 | 2027-01-02 | - Added a Tool window scale setting under Settings → General → Window, which resizes the debug console, its copy window and the skin picker, from half to double size. The filter panel keeps its own size<br>- Renamed Use the extension's filters to Enable the extension's filters, and corrected its tooltip: with the Dungeons filters open, switching it off also puts your dungeon checkboxes back as they were before Apply<br>- Added the default to more settings tooltips, including Hide blocked leaders and Show region tags in the Group Finder<br>- Added your Premade Groups Filter version, its window's state and whether this addon's filter is in place to `/pgfe diagnostics`<br>- Made the debug console say why the filter panel is hidden and which of this addon's filters Apply used |
| 2.2.0 | 2026-12-26 | - The Blocked Leaders page stays quick with hundreds of entries: the list scrolls in a box and draws only the rows you can see<br>- `/pgfe blocklist` writes a long list into the debug console a chunk at a time, and `/pgfe diagnostics` waits for it to finish<br>- The filter panel and the debug console are now titled Premade Groups Filter Extension, without Ka0s in front |
| 2.1.0 | 2026-12-17 | - Added a leader blocklist: Block leader in a group's right-click menu hides that leader's groups and marks their tooltip "Blocked by PGFE", with a Blocked Leaders settings page and `/pgfe block`, `/pgfe unblock` and `/pgfe blocklist`<br>- Made presets also save and restore Premade Groups Filter's own Dungeons settings: difficulty, rating, role counts, the dungeon ticks and your advanced filter<br>- Added EllesmereUI's accent ring and square to the panel's checkboxes when PremadeGroupsFilter_EllesmereUI is loaded<br>- Made the filter panel fade in and out as it opens and closes, with an on/off switch and the timings under Settings → General → Window |
| 2.0.0 | 2026-12-13 | - Added nine skins for the filter panel and the debug console, picked at first login, with `/pgfe skin` or on a new Skin tab that also sets the font, bar texture and outline and can take its look from EllesmereUI<br>- Added a test mode: `/pgfe test` shows the filter panel on its own under an amber strip, so you can look at it without opening the Group Finder<br>- Region tags got their own tab under Settings → General, with a color picker for every region and a preview line<br>- Changed Clear to put Premade Groups Filter's dungeon checkboxes back as they were before Apply, and kept the selected preset across reloads and logins<br>- Renamed several settings (Show region tags in the Group Finder, Use the extension's filters, Maximum group age), and made Apply stop on a -- comment in your advanced filter instead of cutting off the rest of it |
| 1.0.0 | 2026-10-10 | - First release: a panel under Premade Groups Filter's dialog that ticks every dungeon you haven't timed at your key level, with Smart to pick the level for you<br>- Filters for server region, playstyle and group composition, an experienced-leader filter and a maximum group age<br>- Presets that store a setup under a name for any character, and a toggle that switches the filtering off without turning the addon off<br>- Server-region tags on Group Finder listings and applicants, which replace PremadeRegions<br>- An optional EllesmereUI look for the panel when EllesmereUI skins Premade Groups Filter's dialog |

## Credits

The addon extends [Premade Groups Filter](https://www.curseforge.com/wow/addons/premade-groups-filter)
by Bernhard Saumweber. PremadeRegions was the reference for the realm-to-region list.

The addon's icons come from [Open Iconic](https://github.com/iconic/open-iconic) by Waybury (MIT):
the debug console's clear, copy, minimize, expand and close buttons, the skin picker's settings gear
and preview eye, the panel's collapse and expand chevrons, its dropdown arrows and its settings gear,
and the small marks drawn beside skinned controls. Only the icons the addon draws are shipped, with
their license text beside them.
