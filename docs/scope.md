# Scope — Ka0s Premade Groups Filter Extension

## What it does

Mythic+ conveniences on top of Premade Groups Filter (PGF), applied through PGF's own state:

- **Key targeting** — tick every current-season dungeon the player has not timed at or above a
  chosen key level N (best timed level from `C_MythicPlus`, untimed counts as 0). With **Smart**
  on, the addon picks N itself: the lowest level at which at least one dungeon is still untimed
  (lowest best timed level + 1).
- **Server regions** — keep only groups whose leader's realm is in the selected regions (US portal:
  OCE, LA, CHI, MEX, BZL; EU portal: ENG, GER, FRA, ITA, SPA, POR, RUS). Picked from a dropdown of
  checkboxes headed by **Any**; none selected or all selected both mean Any.
- **Playstyle** — keep only groups listed with a ticked playstyle (Learning, Relaxed, Competitive,
  Carry Offered; PGF's `learning` / `relaxed` / `competitive` / `carry`). Any (none or all ticked) passes every playstyle.
- **Composition** — exclude groups that already have the player's spec, and/or the player's class in
  the player's role, picked from one dropdown (Any = no exclusion; both ticked = both exclusions).
- **Experienced leader** — the leader has timed this dungeon at N or above.
- **Maximum group age** — drop listings older than M minutes.
- **Presets** — named snapshots of the options (Smart included), shared by every character; the
  live options are per character. A preset saved on PGF's Dungeons category also carries PGF's own
  Dungeons settings (rows, ticked dungeons by challenge-mode id, the user's advanced-filter text) and
  writes them back on load there (PGFE-27).
- **Leader blocklist** — block a group leader from the search entry's right-click menu
  (*Block leader (PGFE)*), `/pgfe block`, or the Blocked Leaders settings page; their groups are
  hidden through `not pgfe_blocked` in the managed block, and their listings' tooltips say *Blocked by
  PGFE*. Account-wide, with a note and the date added; leader only, no expiry, no import or export
  (owner ruling 2026-12-13, PGFE-3). *Hide blocked leaders* shows them again without emptying the list.
- **Tooltips** — every option, dropdown and button explains itself on hover; a dropdown's tooltip names its entries.
- **Enable the extension's filters** — one switch (panel and settings page) that takes the addon's
  block out of PGF's expression without turning the addon off, and puts it back. With PGF's Dungeons
  panel open, off is a Clear and on is an Apply without the search, so the dungeon checkboxes follow too.
- **Region tags** — the leader's colored server region in front of every Group Finder listing, and
  each applicant's in front of their name: the display half of PremadeRegions, which this addon
  replaces.
- **Skins** — the panel and the library's windows follow the Ka0s skin chosen on the Skin tab (LibKa0s),
  and so do the settings pages once *Ignore settings panel* (on by default) is unticked;
  WoW Default is the client's look. With EllesmereUI installed, EllesmereUI is a skin source
  (LibKa0s's provider paints the panel in its theme once its conditions hold), and the Skin tab
  points at PGF's own EllesmereUI skin, which matches PGF's window. With that skin loaded and
  EllesmereUI painting the panel, the panel's checkboxes take its accent ring and square (PGFE-28).
- **Fade** — the panel and the library's windows fade in and out; General → Window turns it off or
  sets each duration (LibKa0s#98).
- **Test mode** — `/pgfe test` (or the Master controls box, the launcher entry, or the skin
  picker's preview) shows the panel on its own with the live filters, marked by an amber test strip,
  so it can be seen and skinned without the Group Finder; session-only, refused and ended in combat.
  No simulator ships ([`testing.md`](testing.md) → *Test mode and simulator* says why).
- **Apply** writes PGF's dungeon checkboxes and a marked block in PGF's Advanced Filter Expression,
  then runs PGF's search. **Clear** removes the marked block, leaving the player's
  own expression text, and puts the dungeon checkboxes back as they were before Apply changed them (PGE-50).

## What it deliberately does not do

- **Filter on its own.** PGF evaluates every result; this addon only sets PGF's inputs and adds its
  `pgfe_*` variables (and, without PremadeRegions, the region variables) to PGF's per-result
  environment. Replacing PGF's filtering is out of scope.
- **Type into the Group Finder search box.** It is a secure edit box; addons cannot write it. The key
  range is shown in the panel's *Copy into search box* field for the player to copy, and Enter in it
  moves focus to the search box.
- **Write the game's own advanced filter.** PGF rewrites it from its dungeon checkboxes; writing it
  here would be overwritten.
- **Work without PGF.** PGF is a hard dependency (`docs/ARCHITECTURE.md` -> Documented deviations).
- **Raids, PvP.** Tracked as GitHub issues, not in v0.1.
- **KR, TW and CN regions.** No realm data; the regions row shows a one-line note there instead of the region dropdown.
- **Raider.IO data.** Targeting uses the client's own season-best data only.
- **Skin PGF's own dialog.** That is `PremadeGroupsFilter_EllesmereUI`'s job; this addon skins only
  its own panel, through LibKa0s-Skin-1.0 (whose `eui` source uses EllesmereUI's public skinning API).
- **Classic flavors.** Retail only.
- **Translations.** English only for now; strings go through `NS.L` so a locale can be added.
