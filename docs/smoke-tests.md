# Smoke tests — Ka0s Premade Groups Filter Extension

The in-client checks the headless suite cannot make: real frames, PGF's real dialog, the real
Group Finder and the real client's locale. Run them from a clean `/reload` with Premade Groups Filter
enabled, debug logging off unless a check says to turn it on, and record each result on the check's
`Result:` line (date, client build, pass or what happened). IDs are `<THEME>-<n>`, stable: a new check
takes the next free number in its theme and a retired number is never reused.

## Index

| ID range | Theme | What it covers |
|---|---|---|
| INSTALL-1..3 | Install | Load with and without PGF, reload, first run |
| SLASH-1..4 | Slash | `/pgfe` verbs, help, the long alias, `/pgfe skin` |
| PANEL-1..11 | Settings panel | Landing page, General page, Defaults, the General page's layout after item 020, the Filters tab's note line, Master controls after the Sim checkbox re-cut (and, since R7-PG, its Test mode box), the note gaps, the region color tooltips' dependent-row tail (settings rework 2026-12-09), tab switches and window titles on LibKa0s v1.138.0 (#160, #140), the Enable label and the region tag switch's tooltip (settings review 2026-12-30) |
| PROFILE-1..2 | Profiles | The Profiles page and `/pgfe profile` |
| STATE-1..2 | Enable / disable | Stand-down and stand-up |
| COMBAT-1..4 | Combat | Apply refusal, settings panel in combat, Clear refusal (PGE-44), the Reset all popup accepted in combat (LibKa0s v1.130.0) |
| DIAG-1..10 | Diagnostics | The log and the report after the debug coverage check (DIAG-9, DIAG-10); Debug console, the diagnostics report, the console icons, the copy window's close-only title bar, the console's fold (LibKa0s v1.133.0), the bare-name titles (WT-PGFE), the TIMING lines and the timing section (PL-R, 2026-12-20), diagnostics queued behind a filling report (LibKa0s#154) |
| DEGRADED-1 | Degraded install | LibKa0s absent |
| FADE-1..13 | Window fade | The General > Window tab, the filter panel fading in and out docked and alone, a reversal by a double toggle, 0 s and the switch off, the library's windows following the setting, the stand-down, profiles (FF-2, LibKa0s#98, LibKa0s v1.134.0); the test mode's own paths with the fade (`docs/test-sim/2026-12-16/`); Tool window scale and a composed row's default sentence (RV-PG, LibKa0s v1.148.0); the windows Tool window scale's tooltip names (R2-PG, LibKa0s v1.149.0) |
| TEST-1..9 | Test mode | `/pgfe test` (R7-PG, smoke round 7): the panel alone, Apply and Clear disabled, the dialog docking it, the box and the launcher entry, combat and the off switch, the panel alone looking like the docked one (R7-PG2), *Reset all settings* through the library's reset (PGE-41), and the test strip the panel alone carries (TS-1 of the test-sim re-look, 2026-12-09), no real name in test mode (LibKa0s#138), presets with PGF's part on the panel alone (TS-5 of the test-sim re-look, 2026-12-14) |
| APPLY-1..34 | Attached panel and Apply | The panel under PGF, targeting, regions, playstyle, composition, leader, age, presets, Clear, PGF minimized, collapse, layout, tooltips, Smart key level, filters toggle, row spacing, region tags, the season-data request, region colors, where the panel's tooltips open (AD-92-PGFE), the same tooltips through the library's PlaceOr and HideFor (RV124A-PGFE), Clear restoring the dungeon ticks (PGE-50), the panel's edges after a scale change, the Region tags preview line's unknown-realm mark (TS-2), Clear's tooltip (LibKa0s#135), presets carrying PGF's own Dungeons settings (PGFE-27), the filters switch's new name and tooltip (settings review 2026-12-30) |
| BLOCK-1..15 | Leader blocklist | A block in combat (BLOCK-15); The search entry's *Block leader (PGFE)* entry and the group leaving the list at once, the *Blocked by PGFE* tooltip line, the three slash verbs, the Blocked Leaders page, realm normalization, sign-up and combat beside it, the diagnostics line (PGFE-3, GitHub #3); the General tab's preview of the tooltip line (TS-1 of the test-sim re-look, 2026-12-14), the list tab empty and long (TS-2), an accented leader name (TS-4); the list in its scrolling ten-line window and a long `/pgfe blocklist` filling in steps (PL-R, 2026-12-20); a leader's note as a save box, and its unsaved text staying with its leader (SB-PGFE, 2026-12-31); the General tab's two tooltips (settings review 2026-12-30) |
| LAYER-1..3 | Frame layering | The panel layered with PGF's dialog, PGFE popups lifted over the panel and put back |
| LOC-1..2 | Non-English client | Realm-name and dungeon-name seams on a deDE/frFR client |
| SKIN-1..10 | EllesmereUI skin (retired) | The record of the addon's own EllesmereUI bridge, retired by the skinning rollout's PG-06 (2026-10-29); EllesmereUI is now the library's `eui` skin source |
| SKIN-11..33 | Skins | The skinning rollout (2026-10-29) and its library follow-ups (2026-10-30): Ka0s Default's look, the Skin tab, the first-run picker, the attached panel, the settings pages and the debug console under every skin, fonts, profiles, the copy, stand-down, the `euiSkin` migration, EllesmereUI on and off, diagnostics, the launcher, a degraded install, the panel under the Scope switches |
| SKIN-43..47 | Skins | The full skinning run (2026-11-01, LibKa0s v1.85.0): the Ka0s menu on the panel's dropdowns, the tooltip and input roles, the marks, the unknown realm's tag |
| SKIN-48 | Skins | The owner's third smoke round (R3-FRIZ): a stored pick of the deleted Ka0s Friz Quadrata TT lands on Ka0s Ubuntu |
| SKIN-49.. | Skins | The owner's fifth smoke round (Ka0sAddonsCommonTasks `docs/2026-11-03-SMOKE_ROUND5/`): the skin list's outside-press close, the panel's header centering |
| SKIN-52.. | Skins | The owner's sixth smoke round (Ka0sAddonsCommonTasks `docs/2026-11-03-SMOKE_ROUND6/`): the skin picker's preview contract; since the seventh round (`docs/2026-11-04-SMOKE_ROUND7/`, R7-PG) the test mode is the preview (SKIN-52 to SKIN-54) |
| SKIN-55 | Skins | Smoke round 1 of the LibKa0s #75+ run (Ka0sAddonsCommonTasks `docs/2026-11-16-LIBKA0S_ISSUES_75_PLUS/`, SR-PGFE): the collapse button's tooltip and its rest and hover colors |
| SKIN-56 | Skins | The LibKa0s v1.105.0 adoption run (Ka0sAddonsCommonTasks `docs/2026-11-17-LIBKA0S_V1_105_ADOPTION/`, AD-DS-PGFE): a new profile's skin is the library's per-client default |
| SKIN-57 | Skins | The LibKa0s v1.105.0 adoption run, wave B (AD-86-PGFE, LibKa0s#86): the panel's title-bar marks on `W.HeaderButtons`' strip, the collapse toggle and the new settings mark |
| SKIN-58 | Skins | Round 2 of the feedback batch (Ka0sAddonsCommonTasks `docs/2026-11-24-FEEDBACK_BATCH/`, FB2-PGFE-01, LibKa0s v1.113.0): a clean load, and a dropdown's selected entry stands apart from the other rows in Ka0s Default's gold under every skin (amended for the owner's ruling of 2026-11-24, FB2-PGFE-02) |
| SKIN-59..61 | Skins | SKIN-60: EllesmereUI's inset checkbox border (LibKa0s v1.132.0). SKIN-61: the checkboxes' accent ring and square beside Premade Groups Filter's EllesmereUI skin (PGFE-28), docked and on the panel alone (TS-6 of the test-sim re-look, 2026-12-14). The LibKa0s v1.124.0 re-vendor run (Ka0sAddonsCommonTasks `docs/2026-12-01-REVENDOR_LIBKA0S_V1_124/`, RV124A-PGFE): the collapse chevron swaps through the mark's own art (WidgetsHeader 3) and looks the same |
| SKIN-62 | Skins | The standards audit of 2026-12-31 (PGE-56): the panel's four dropdowns draw the library's `chevron-down` |
| SKIN-34..42 | Skins | The skin fonts and feedback run (2026-10-30, LibKa0s v1.82.0): the Font outline setting, the panel's text and the Font outline's default, the new faces, the attached panel's width parity across skins, the collapse button's chevron and place; the findings remediation's re-anchor check, the panel's flat dropdowns and the one media picker |

## Before you start

Retail client at the TOC's interface, Premade Groups Filter 7.6.2 or later enabled, PremadeRegions
**disabled** unless a check says otherwise, a max-level character with some timed Mythic+ runs this
season. Know your best timed level per dungeon (the Mythic+ tab) before the APPLY checks.

## Install

- **INSTALL-1. Loads with PGF.** Enable both addons, `/reload` → no Lua error; the minimap button
  shows; `/pgfe version` prints `v1.0.0`. Result: pass (owner-marked 2026-10-10)
- **INSTALL-2. Does not load without PGF.** Disable Premade Groups Filter at the character screen →
  this addon is listed as missing a dependency and does not load; `/pgfe` is an unknown command.
  Result: pass (owner-marked 2026-10-10)
- **INSTALL-3. First run defaults.** Delete `PremadeGroupsFilterExtensionDB` from the account's
  SavedVariables, log in → `/pgfe list` shows `enabled = true`; no error. Result: pass (owner-marked 2026-10-10)

## Slash

- **SLASH-1. Help.** `/pgfe help` → the command list, every row `/pgfe <verb> — <description>`;
  `/premadegroupsfilterextension help` prints the same. Result: pass (owner-marked 2026-10-10)
- **SLASH-2. Bare command.** `/pgfe` → opens Settings at this addon's page. Result: pass (owner-marked 2026-10-10)
- **SLASH-3. Unknown verb.** `/pgfe nonsense` → one line naming the unknown command and the help;
  no Lua error. Result: pass (owner-marked 2026-10-10)
- **SLASH-4. `/pgfe skin` (PG-01 of the skin fonts and feedback run; ruling D-16).** On a profile
  that has already closed the first-run picker, `/pgfe skin` → the skin picker opens, the same window
  a new profile shows at login; pick a skin and Apply → it sticks, the picker closes. `/pgfe help`
  lists `skin` right after `config`, "Choose a skin: open the skin picker". In combat, `/pgfe skin`
  twice → a gray "cannot open the skin picker during combat" line each time, no picker. `/pgfe
  disable`, then `/pgfe skin` → the one disabled line, no picker. Fail: the picker not opening on a
  seen profile, a second press in combat printing nothing, or a Lua error. Result: Owner reported pass, 2026-10-31

## Settings panel

- **PANEL-1. Landing page.** Settings → AddOns → Ka0s Premade Groups Filter Extension → the logo,
  the notes line and one row per slash command; no tab strip. Result: pass (owner-marked 2026-10-10)
- **PANEL-2. General page.** General → four tabs. `Master controls`: Enable, Debug console,
  Minimap button and a *Reset all settings* button. `Filters`: *Enable the extension's filters* and a
  line saying where the filter options are. `Region tags`: see APPLY-26. `EllesmereUI skin`: the
  skin's switch and status lines. No scale, alpha, lock, visibility or test-mode rows.
  Result: pass with three tabs (owner-marked 2026-10-10); Region colors tab re-check pass (owner-marked 2026-10-23). Labels and placement changed by item 020 (2026-10-24): re-checked under PANEL-4, pass (owner-marked 2026-10-24).
- **PANEL-3. Defaults button.** Header **Defaults** → a confirmation popup; Yes → `/pgfe list` back
  at defaults; the minimap button keeps its shown/hidden state. Result: pass (owner-marked 2026-10-10)
- **PANEL-4. General page layout (item 020).** Note `/pgfe list` first. Settings → General:
  - *Filters* holds *Enable the extension's filters* alone, then the line "The filter options are on
    the panel under Premade Groups Filter's window: open the Group Finder, choose Dungeons, and it
    appears below PGF's filters." Its tooltip says the same box is on the filter panel and on
    the General page > Filters. The attached panel's first box carries the same label.
  - *Region tags* (renamed from *Region colors*) opens with *Show region tags in the Group Finder*,
    with no heading over it, then *Americas and Oceania (US realms)* and *Europe (EU realms)*, each
    with its preview line and pickers labeled *OCE — Oceanic* ... *RUS — Russian* (three to a
    line), then *Reset region tag colors*. Untick the switch, press *Reset region tag colors* → the
    switch stays unticked; the colors go back. The Group Finder tags and the attached panel's
    *Server regions* menu still read OCE, LA, ... .
  - *EllesmereUI skin*: the switch's tooltip says "listed below". With Premade Groups Filter -
    EllesmereUI Skin not installed, the link box sits right under condition 4, before the gap and
    the state line.
  - Hover the header **Defaults** → the same words as *Reset all settings*' tooltip.
  - `/pgfe list` lists the same settings in the same order with the same values as before; `/reload`
    → every value survives. No setting lost, no moved key, no changed default.
  Result: pass (owner-marked 2026-10-24)
- **PANEL-5. The Filters tab's note line (LibKa0s#59).** Settings → General → *Filters*, under each of
  Ka0s Default and one other skin: the line "The filter options are on the panel under Premade Groups
  Filter's window: ..." sits under *Enable the extension's filters* at full width, wrapped, in the smaller
  dim face rather than the old white text, and stays readable. With EllesmereUI loaded it is still the
  tab's last line: the skin advice is on *Skin* now (SKIN-28; settings rework 2026-12-09, D1).
  `/pgfe list` does not show the line; **Defaults** → Yes raises no error. Fail: the line missing,
  drawn twice, too faint to read, or the skin advice under it. Expectation changed 2026-12-09.
  Result: pass (owner-marked 2026-12-10)
- **PANEL-6. Master controls after the Sim checkbox re-cut (R6-RV2, LibKa0s OptionsCompose minor 19).**
  This addon has no sim mode and passes no sim hooks, so the re-vendored composer must draw the tab it
  drew, plus the *Test mode* box R7-PG added. Settings → General → *Master controls* under Ka0s Default
  and one other skin → Enable, Debug console, Minimap button and *Reset all settings* in the same places
  as before, and *Test mode* on a line of its own above the reset; no *Sim mode* box. Tick and untick
  each box once → it toggles as before; `/pgfe list` shows one new row, `state.testMode = false`.
  Fail: a Sim mode box, a moved or missing row, or a Lua error. Expectation changed 2026-11-04 (R7-PG:
  the Test mode box). Result:
- **PANEL-7. The note gaps (RV-PremadeGroupsFilterExtension, LibKa0s#127, 2026-12-08).** Settings →
  General → *Region tags*, under Ka0s Default and one other skin → each portal's preview line of colored
  tags sits one row gap (8px, two pixels more than before) above its color pickers, and each portal
  heading has the same gap above it as before, the first one included, never a doubled gap. With
  EllesmereUI loaded and Premade Groups Filter's EllesmereUI skin not installed, *Skin* → at the end of
  the tab, the "is not installed" line sits one row gap above its CurseForge link box, not touching it
  (step path changed 2026-12-09: the line moved from *Filters*, settings rework D1). Fail: a line touching
  the control under it, a doubled gap, or a Lua error. Result: pass (owner-marked 2026-12-10)
- **PANEL-8. The region colors name their switch (settings rework 2026-12-09, D2).** Settings →
  General → *Region tags*, hover any color picker → its tooltip is the region's description, then
  "The color of this region's tag in the Group Finder. Click the swatch to change it. Needs Show
  region tags in the Group Finder." The pickers stay usable with the switch unticked, and the preview
  line still shows a changed color. Fail: the tail missing, another switch name, a grayed picker, or a
  Lua error. Result: pass (owner-marked 2026-12-10)
- **PANEL-9. Tab switches and window titles on LibKa0s v1.138.0 (IR-R-PremadeGroupsFilterExtension,
  LibKa0s#160 kept bodies, LibKa0s#140 title bounding, 2026-12-22, Retail).** Settings → General →
  click through every tab and back, twice → each tab draws whole on its first click with no flash of
  an empty body, and a value changed on one tab (a region color, a slider) still reads the new value
  when you come back to it. Settings → *Blocked Leaders* and *Profiles* the same. Open the Group Finder
  on Dungeons → the attached panel's title *Premade Groups Filter Extension* reads whole, never cut off
  or running under the title-bar marks; fold it with the chevron and expand → the same. `/pgfe debug`
  → the console's title *Premade Groups Filter Extension — Debug* reads whole beside its marks; drag
  the console narrow → the title shortens with an ellipsis and never runs under a mark. **Fail:** a
  blank or stale tab body, a lost value, a clipped or overlapping title, or a Lua error.
  Result: owner reported pass (2026-12-25)
- **PANEL-10. The Enable label (settings review 2026-12-30, D-2, Retail).** Settings → General → *Master
  controls* → the first box reads *Enable Premade Groups Filter Extension*, without Ka0s, on one line. Untick
  it → the addon stands down as before; tick it → it is back. Fail: Ka0s in the label, a label that wraps
  or is cut off, or a Lua error. Result:
- **PANEL-11. The region tag switch says its default (settings review 2026-12-30, D-4, Retail).** Settings →
  General → *Region tags*, hover *Show region tags in the Group Finder* → the tooltip ends *Default: on.*
  Fail: no default, the sentence twice, or a Lua error. Result:

## Test mode

`/pgfe test` (R7-PG, Ka0sAddonsCommonTasks `docs/2026-11-04-SMOKE_ROUND7/`): a session-only mode that
shows the attached panel on its own, so it can be seen (and a skin previewed on it) without the Group
Finder. Headless stand-ins: the `test mode:` cases (`tests/test_testmode.lua`).

- **TEST-1. The panel alone.** With the Group Finder closed, `/pgfe test` → one chat line saying test
  mode is on, and the filter panel shows in the middle of the screen as it looks docked under PGF's
  window (TEST-5), with the plain title *Premade Groups Filter Extension* (amended for TS-1 of `docs/test-sim/2026-12-26/`, 2026-12-26: the title text only, the bare name since WT-PGFE, as DIAG-6 checks; the Result stands) and the amber test
  strip under it (TEST-7; amended for TS-1 of `docs/test-sim/2026-12-09/`, 2026-12-09), with your
  current filters (key level, regions, presets, the readout). Change a filter, collapse and expand it
  → it works as under PGF. Hover
  **Apply** and **Clear** → both are grayed out and their tooltips say Premade Groups Filter's window
  is not showing its Dungeons filters. Open PGF's window and minimize it → the panel stays alone and
  the tooltips say the same, never that the window is closed. `/pgfe test` again → "Test mode off." and the panel is gone. `/pgfe test on`, `/pgfe test
  on`, `/pgfe test off` → on, still on, off. `/pgfe test maybe` → one line naming `on|off`. `/reload`
  with test mode on → it is off after the reload. Fail: the panel not showing, Apply or Clear
  clickable, the mode surviving a reload, or a Lua error. Result: pass (owner-marked 2026-12-10)
- **TEST-2. PGF's dialog docks it.** `/pgfe test`, then open the Group Finder on Dungeons → the panel
  jumps under PGF's dialog as usual, plain title, **Apply** works (press it: the search runs). Close the
  Group Finder → the panel is back in the middle, alone, Apply grayed. Open PGF on another category
  (Raids) → the panel stays alone in the middle. `/pgfe test` with PGF open on Dungeons → the panel
  stays where it is, docked. Fail: the panel left in the middle over an open dialog, Apply grayed while
  docked, or a Lua error. Result: Passed (owner, 2026-11-04)
- **TEST-3. The box and the launcher.** Settings → General → *Master controls*: the **Test mode** box,
  with a tooltip that says it shows the filter panel on its own. Tick it → the panel shows alone; untick
  → gone. `/pgfe test` → the box is ticked when the panel is reopened. Right-click the minimap button →
  a **Test mode** entry, checked while the mode is on, which toggles it; the button's tooltip reads
  `Test mode: On|Off`. With the mode on, General → *Reset all settings* → Yes → the mode is off.
  Fail: the box, the entry and the verb disagreeing, or a Lua error. Result: Passed (owner, 2026-11-04)
- **TEST-4. Combat and the off switch.** In combat (a target dummy), `/pgfe test` → "Test mode is not
  available in combat.", nothing shows. Out of combat turn it on, then pull the dummy → "Test mode
  ended: combat started." and the panel is gone; the box reads off. With the mode on, `/pgfe disable`
  → the panel is gone; `/pgfe test` → the one disabled line; the launcher's Test mode entry is grayed;
  `/pgfe enable` → nothing shows until you turn the mode on again. Fail: the panel staying up into
  combat, a start in combat, or a Lua error. Result: Passed (owner, 2026-11-04)
- **TEST-5. Alone, it looks like the docked panel (R7-PG2).** With the Group Finder closed, `/pgfe
  test` → the panel looks like smoke round 7's screenshot 74 (Ka0sAddonsCommonTasks
  `docs/2026-11-04-SMOKE_ROUND7/inputs/images/74.png`, the panel docked under PGF) but for its
  marker (amended for TS-1 of `docs/test-sim/2026-12-09/`, 2026-12-09): the same width, the header
  band with its gradient, the plain title centered and clear of the arrow, the same arrow, the amber
  test strip directly under the band, and every row laid out as docked below it, the panel taller by
  the strip (the Server regions, Playstyle and Composition dropdowns clear of their labels, *Copy into
  search box* clear of **Clear**, **Smart** inside the panel). Collapse and expand it → the same band
  and arrow as docked, the title reading *Test mode: Premade Groups Filter Extension* while
  collapsed (amended for TS-1 of `docs/test-sim/2026-12-26/`, 2026-12-26: the title text only, the bare name since WT-PGFE, as DIAG-6 checks; the Result stands). Open the Group Finder on Dungeons → it docks at the docked height, with no strip; close
  it → alone again, the same. Fail: a narrower panel, overlapping rows, a row under the strip, a
  title running into the arrow, or a Lua error. Result: pass (owner-marked 2026-12-10)
- **TEST-6. Reset all settings is the library's reset (PGE-41, 2026-12-08).** With the Group Finder
  closed, `/pgfe test` → the panel shows alone. General → *Reset all settings* → Yes → the settings
  page redraws at the defaults, and the first-run skin picker opens (a reset profile has not seen it)
  with the panel showing alone under it as its preview. Close the picker → the panel is gone and the
  Master controls **Test mode** box reads off. With `/pgfe debug` on, the reset writes one
  `reset profile '<name>' to defaults (<n> rows)` line. Fail: the picker up with no panel under it, the
  panel staying up after the picker closes, a second reset line, or a Lua error.
  Result: owner reported pass (2026-12-25)
- **TEST-7. The panel alone carries the test strip (TS-1 of `docs/test-sim/2026-12-09/`,
  preview-mode *Where the strip sits*, 2026-12-09; a MUST since v2.129.0, which has a surface the
  test mode alone puts on screen owe the marker even when it draws live data).** With the Group
  Finder closed, `/pgfe test` →
  directly under the panel's title band, full width inside its edge, an amber strip reading *Test
  mode: the panel on its own, with your current filters*; the first row starts below it, none covered.
  Repeat under WoW Default and EllesmereUI (if installed) → the strip sits under each skin's band. Click
  the collapse chevron → the strip goes with the body and the title reads *Test mode: Premade
  Groups Filter Extension*, the words *Test mode* readable even where the brand is cut short; expand →
  the strip is back and the title plain. Right-click the strip → a menu with *End test mode*; pick it →
  the panel is gone, and Settings → General → *Master controls* shows the **Test mode** box unticked.
  `/pgfe test`, then open the Group Finder on Dungeons → the panel docks with no strip and the plain
  title, at its docked height. Fail: no strip, a strip over a row or the title band, a collapsed panel
  alone with no *Test mode* in its title, a strip or the mode word on the docked panel, a right-click
  that leaves the mode on, or a Lua error. Result: pass (owner-marked 2026-12-10)
- **TEST-8. Test mode never shows your character's name or realm (RV-PGFE, LibKa0s#138, LibKa0s
  v1.132.0).** With the Group Finder closed, `/pgfe test` → read the whole panel: its title band, the
  test strip, every row, the Region tags preview lines on Settings → General → *Region tags*, and the
  tooltips of Apply, Clear and the title-bar marks. Collapse and expand it once. Nowhere does your
  character's name or your realm's name appear. `/pgfe test` again to end it. Fail: your character's
  name or realm anywhere on the panel, its strip or a tooltip while test mode is on, or a Lua error.
  Result: pass (owner-marked 2026-12-16)
- **TEST-9. Presets on the panel alone (TS-5 of `docs/test-sim/2026-12-14/`, PGFE-27, Retail).**
  `/reload` and do not open the Group Finder. `/pgfe test`, then *Save as* `t9` → *Saved preset
  "t9".* and one line saying Premade Groups Filter is not on the Dungeons category; the preset is in
  the list. `/pgfe test` to end it. Open the Group Finder on Dungeons, set an M+ Rating minimum in
  PGF's dialog, close the Group Finder, `/pgfe test`, then *Save as* `t9b` → no such line. End test
  mode, open PGF on Dungeons, change the rating, close it, `/pgfe test`, and pick `t9b` from the
  Presets menu → no line, no error. End test mode and open PGF on Dungeons → the rating is back to
  what `t9b` saved. Delete `t9` and `t9b`. Fail: a Lua error, two lines for one save, a line on
  `t9b`, or the rating not restored. Result: pass (owner-marked 2026-12-16)

## Profiles

- **PROFILE-1. Profiles page.** Create a profile, switch to it → no error; `/pgfe profile` lists
  both. Result: pass (owner-marked 2026-10-10)
- **PROFILE-2. Disabled profile.** In the new profile `/pgfe disable`, switch back to Default → the
  addon is enabled again (`/pgfe get enabled` is true); switch again → disabled. Result: pass (owner-marked 2026-10-10)

## Enable / disable

- **STATE-1. Disable stands down.** `/pgfe disable` → `enabled = false`; `/pgfe debug on` then
  `/pgfe diagnostics` → `stoodDown=true`, `holds` lists `disabled`; `/pgfe apply` and `/pgfe clear`
  answer with the disabled line; the attached panel is hidden even with PGF open on Dungeons.
  `/pgfe enable` → the panel comes back without a `/reload`. Result: pass (owner-marked 2026-10-10)
- **STATE-2. Launcher menu.** Right-click the minimap button → *Enabled* toggles the addon; the other
  entries gray while disabled; left-click opens Settings. Result: pass (owner-marked 2026-10-10)

## Combat

- **COMBAT-1. Apply refused in combat.** Attack a training dummy, press Apply (and type
  `/pgfe apply`) → the line `Cannot apply in combat.`; nothing in PGF changes and no search runs.
  Result: pass (owner-marked 2026-10-10)
- **COMBAT-2. Settings in combat.** In combat, `/pgfe config` → a gray refusal; no taint error after
  combat. Result: pass (owner-marked 2026-10-10)
- **COMBAT-3. Clear refused in combat (PGE-44, 2026-12-08).** Attack a training dummy, press Clear (and
  type `/pgfe clear`) → the line `Cannot clear in combat.`; nothing in PGF changes. Fail: the line
  `Cannot apply in combat.`, a changed filter expression, or a Lua error.
  Result: owner reported pass (2026-12-25)
- **COMBAT-4. The Reset all popup accepted in combat (options-ui-§2, LibKa0s v1.130.0 re-vendor,
  2026-12-09).** Out of combat, untick *Show region tags*, then Settings → General → *Master controls* →
  *Reset all settings* → the popup; leave it up, attack a training dummy, then press Yes → one gray line
  *settings are locked during combat*, no *all settings reset to defaults* line, and *Show region tags*
  still unticked after combat. Press the button again out of combat and Yes → the reset runs. Then in
  combat type `/pgfe resetall` and press Yes → the reset runs (the slash verb keeps its own rule). Fail:
  a reset in combat from the settings popup, a second gray line in one combat, or a Lua error.
  Result: pass (owner-marked 2026-12-10)

## Diagnostics

- **DIAG-1. Console.** `/pgfe debug` toggles the window; `/pgfe debug on` shows the `[Init]` line
  with the version, schema, profile and `PremadeRegions=false`. Result: pass (owner-marked 2026-10-10)
- **DIAG-2. Report.** `/pgfe diagnostics` with logging off → the report appends between two
  `Ka0s Premade Groups Filter Extension` markers and logging is now on; the `dependencies` line says
  PGF's namespace, dialog and dungeon panel are present. Result: pass (owner-marked 2026-10-10)
- **DIAG-3. Console icons.** `/pgfe debug` → the console's title bar draws the clear, copy and close
  glyphs (none blank, no fallback `x`); Copy opens the copy window and its close glyph draws too.
  Result: pass (owner-marked 2026-10-23)
- **DIAG-4. A clean load on LibKa0s v1.112.0, and the copy window is a companion (FB-PGFE-01;
  standalone-windows *A companion window carries no settings mark*, standard v2.119.0).** `/reload`
  → no Lua error naming a file under `libs/LibKa0s/`. `/pgfe debug`, then Copy → the copy window's
  title bar carries the close glyph alone, no gear; the console keeps its gear. Open the group finder
  with PGF → the attached panel still carries its collapse and settings marks (it is the addon's own
  window, not a companion), and its Apply, Clear, Save and Delete buttons look as before, disabled
  ones included. **Fail:** a Lua error, a gear on the copy window, or a mark missing on the panel.
  Result: owner reported pass (2026-12-25)
- **DIAG-5. The console folds to its title bar (LibKa0s v1.133.0, DebugLogWindow minor 6, LK-139).**
  `/pgfe debug` → the console's title bar reads, right to left, close, settings gear, minimize, Clear,
  Copy, and every mark draws its glyph (none a green square). Hover the minimize mark → the tip reads
  *Minimize window*. Click it → the window shrinks to its title bar, the title bar stays where it was,
  and the log, the scrollbar, the footer and the resize grip hide; the mark now shows the expand face
  with the tip *Expand window*. Click it again → the log comes back at the height it had. Drag the
  grip taller, fold and expand → the taller size comes back. Close and reopen the console while folded
  → it is still folded; `/reload` → it opens expanded (the console's fold is the session's, never
  saved). **Fail:** a blank or green mark, the title bar moving on a fold, a size lost on expand, or a
  Lua error.
  Result: pass (owner-marked 2026-12-16)
- **DIAG-6. Window titles read the bare name (WT-PGFE, owner ruling 2026-12-18).** Open the Group Finder
  on Dungeons → the attached panel's title reads *Premade Groups Filter Extension*. `/pgfe debug` → the
  console's title bar reads *Premade Groups Filter Extension — Debug*. Neither says "Ka0s"; Settings →
  AddOns and the minimap button's tooltip still read *Ka0s Premade Groups Filter Extension*. **Fail:**
  "Ka0s" on either title, or the brand gone from the settings list. Result: pass (owner-marked 2026-12-19)
- **DIAG-7. TIMING lines and the timing section (PL-R-PremadeGroupsFilterExtension, MEASURE,
  2026-12-20, Retail).** `/reload`, then `/pgfe debug on` before opening anything. Open the Group
  Finder on Dungeons → the console has `[TIMING] panel open (first): N ms (…) heap +X MB`; **record N**
  (the owner's budget is 50 ms; an "over the 50 ms budget" mark is a finding). Close and reopen the
  dialog → `panel show: N ms`, under 16 ms. Click the collapse chevron twice → two `panel fold` lines.
  Close the dialog, `/pgfe test` → `panel test mode: N ms`; `/pgfe test` again to end it. Settings →
  *Blocked Leaders* → `blocklist page (first): N ms`; close and reopen it → `blocklist page: N ms`,
  under 16 ms. Block and remove a made-up leader on the page → a `blocklist redraw` line each.
  `/pgfe diagnostics` → after the launcher line, a timing section listing each label with its count,
  first, last and largest ms. `/pgfe debug off`, open and close the dialog, `/pgfe diagnostics` → the
  counts went up although no TIMING line was written. Record every N in the Result. Fail: a missing
  line or label, a budget mark, a long-frame line naming this addon's work, or a Lua error.
  Result: owner reported pass (2026-12-25)
- **DIAG-8. Diagnostics queue behind a filling report (IR-R-PremadeGroupsFilterExtension, LibKa0s#154,
  DebugLogDiagnostics 19, 2026-12-22, Retail).** Block 150 made-up leaders (`/pgfe block
  Name-Realm` with 150 invented names, or a saved list that long), then `/pgfe blocklist` and, at
  once, `/pgfe diagnostics` → chat reads *Diagnostic report: 0 lines written to the debug console, N
  to come.* (the addon's own words, not "Diagnostics: … to come"); the console finishes the whole
  blocklist first, then the diagnostics report follows, its lines never mixed into the list. On its
  own, `/pgfe diagnostics` still lands at once with *Diagnostic report written to the debug console: N
  lines. Use Copy to share it.* (DIAG-2). Remove the made-up leaders afterwards. **Fail:** interleaved
  lines, the library's English line, a frame hitch on the run, or a Lua error.
  Result: owner reported pass (2026-12-25)
- **DIAG-9. The log explains the panel and the season data, and stays quiet (DC-2, DC-3, DC-4 and DC-5 of
  `docs/debug-coverage/2026-12-30/`, 2026-12-31, Retail).** `/reload`, then `/pgfe debug on`. Open the Group
  Finder on a category other than Dungeons → `[Panel] hidden: another category`. Go to Dungeons →
  `[Panel] shown` and `[Season] <n> dungeons, best timed <a> to <b>`, the levels matching the panel. Minimize
  Premade Groups Filter → `hidden: minimized`; close the Group Finder → `hidden: Premade Groups Filter's
  window is closed`. With it closed, `/pgfe test` → `shown alone (test mode)`; `/pgfe test` again → the closed
  line once more (added for TS-1 of `docs/test-sim/2026-12-31/`). Open Dungeons again and press **Apply** → one `[Apply] ok:` line naming the rows, the range and the filters you
  ticked, and not your own filter text; press **Clear** → one `[Clear] ok:` line. Run a dungeon with
  logging on and the Group Finder closed → the console gains no `[Panel]`, `[Season]` or `[Env]` lines
  while nothing changes. Fail: a wrong or missing reason, two lines for one press, your own text in a
  line, a line that keeps repeating, or a Lua error. Result:
- **DIAG-10. The report's pgf section (DC-10 of `docs/debug-coverage/2026-12-30/`, 2026-12-31, Retail).** With the
  Group Finder on Dungeons and the panel showing, click into Premade Groups Filter's advanced filter box
  and type a word, leave the cursor in it, and click the debug console's **Diagnostics** link → the word is
  still in the box. The report says `window shown=true category=dungeons
  minimized=false; panel shown=true folded=false`, `our filter in PGF=no` before an Apply and `=yes` after
  one, each dungeon of the season with your best timed level, your region, your spec and the chosen preset.
  Close the Group Finder, `/pgfe test` and run it again → `test mode=true`, `window shown=false` and `panel
  shown=true` (the last two added for TS-2 of `docs/test-sim/2026-12-31/`). `/pgfe disable` and run it → the section is still there
  with `panel shown=false`. Fail: a value that is not what is on screen, a box that lost its text, or a Lua
  error. Result:

## Window fade

The fade (FF-2 of Ka0sAddonsCommonTasks `docs/2026-12-15-FADE_AND_FOLDED_MARKER/`, LibKa0s#98, LibKa0s
v1.134.0). Defaults: on, 0.2 s in, 0.2 s out. To see a fade clearly, set both durations to 1 s first
(`/pgfe set window.fadeIn 1`, `/pgfe set window.fadeOut 1`) and put them back with
`/pgfe reset window.fadeIn` and `/pgfe reset window.fadeOut` after the theme. The panel's folded mode
word (TEST-7) is unchanged: the panel collapses behind its own chevron, not the library's fold.

- **FADE-1. The Window tab.** Settings → AddOns → Ka0s Premade Groups Filter Extension → General → the
  tab strip reads *Master controls*, *Filters*, *Region tags*, *Window*, *Skin*. *Window* holds *Fade
  windows and displays* (ticked), *Fade-in duration (s)* and *Fade-out duration (s)* (both 0.2, sliders
  0 to 1 in 0.05 steps), each with a tooltip. Untick the box → both sliders dim; tick it → they come
  back. `/pgfe list` names `window.fade`, `window.fadeIn` and `window.fadeOut`. **Fail:** a tab out of
  that order, a missing row or tooltip, sliders that stay live with the box off, or a Lua error.
  Result: pass (owner-marked 2026-12-16)
- **FADE-2. The docked panel fades in and out.** Durations at 1 s. Open the Group Finder → Premade
  Groups → Dungeons → the filter panel under PGF's dialog fades in over about a second, rows and title
  band together. Switch to another category → it fades out and is gone; back to Dungeons → it fades
  in again. **Fail:** the panel popping in or out, a part of it (a row, the test strip, a mark)
  fading on its own, or a Lua error.
  Result: pass (owner-marked 2026-12-16)
- **FADE-3. Reversal by a double switch.** Durations at 1 s, the panel shown on Dungeons. Switch to
  another category and straight back before the fade-out ends → the panel turns round from where it
  was and fades back in; it never vanishes and pops back. Close the Group Finder and reopen it at once
  → the panel comes back without a flicker. **Fail:** the panel hiding and reappearing, staying
  half-transparent, or a Lua error.
  Result: pass (owner-marked 2026-12-16)
- **FADE-4. The panel alone fades in and out where it stands.** Durations at 1 s, the Group Finder
  closed. `/pgfe test` → the panel fades in, alone, in the middle of the screen, with its amber test
  strip. `/pgfe test` again → it fades out in the middle of the screen; it does not jump under the
  Group Finder first. Open the Group Finder on Dungeons → the panel shows docked under PGF's dialog as
  usual. **Fail:** the panel snapping away instead of fading, showing at the wrong place afterwards,
  or a Lua error.
  Result: pass (owner-marked 2026-12-16)
- **FADE-5. A double toggle of the test mode.** Durations at 1 s, the Group Finder closed. `/pgfe test`,
  wait for it, then `/pgfe test` twice in quick succession (or untick and re-tick Master controls →
  *Test mode*) → the fade-out turns round and the panel stays up alone, at full strength, with its
  strip. `/pgfe test` to end it. **Fail:** the panel ending hidden, docked under a closed dialog, or
  stuck half-transparent.
  Result: pass (owner-marked 2026-12-16)
- **FADE-6. 0 s is instant.** `/pgfe set window.fadeIn 0` and `/pgfe set window.fadeOut 0`. Open and close
  the Group Finder on Dungeons, and `/pgfe test` on and off → the panel appears and disappears at once
  each time. Reset both durations. **Fail:** any fade at 0 s.
  Result: pass (owner-marked 2026-12-16)
- **FADE-7. The switch off.** Untick General → Window → *Fade windows and displays* → the docked panel,
  the panel alone (`/pgfe test`) and the debug console (`/pgfe debug`) all show and hide at once,
  whatever the durations say. Tick it again → they fade. **Fail:** a fade with the box off, or none
  with it on.
  Result: pass (owner-marked 2026-12-16)
- **FADE-8. The library's windows follow the addon's setting.** Durations at 1 s. `/pgfe debug` → the
  debug console fades in; Copy → the copy window fades in; close each with its close mark → each fades
  out. Escape still closes them at once. **Fail:** a library window ignoring this addon's durations or
  switch, or a Lua error.
  Result: pass (owner-marked 2026-12-16)
- **FADE-9. The stand-down and profiles.** Durations at 1 s, the Group Finder closed. `/pgfe test`, then
  `/pgfe disable` → the panel fades out with no Lua error; `/pgfe enable`, open the Group Finder on
  Dungeons → the panel shows docked, at full strength. Create a new profile → its Window tab reads the
  defaults (on, 0.2, 0.2); switch back → your 1 s durations are there. **Fail:** a Lua error, the
  panel left on screen or half-transparent, or a profile showing the other's values.
  Result: pass (owner-marked 2026-12-16)
- **FADE-10. The test mode's own paths with the fade (`docs/test-sim/2026-12-16/`, Retail).** Durations
  at 1 s. Run each step in turn, starting with the Group Finder closed.
  1. *Combat (TS-1).* `/pgfe test`, wait for the panel, then pull a target dummy → chat reads *Test
     mode ended: combat started.* and the panel leaves where it stands, fading out or gone at once (the
     fader may end a fade-out at the pull); it never jumps under the Group Finder first. In combat,
     `/pgfe test` → *Test mode is not available in combat.* and nothing shows. After combat, open the
     Group Finder on Dungeons → the panel is docked under PGF's dialog at full strength.
  2. *The skin picker (TS-2).* `/pgfe skin` → the panel fades in alone under the picker, with its
     strip. Close the picker → the panel fades out where it stands. `/pgfe skin` again and close it,
     then reopen it with `/pgfe skin` before the fade-out ends → the panel turns round and stays up
     at full strength. Close the picker → it fades out where it stands.
  3. *PGF's dialog while the mode is on (TS-3).* `/pgfe test`, wait for the panel, then open the Group
     Finder → Premade Groups → Dungeons → the panel is docked under PGF's dialog at full strength,
     with no strip. Close the Group Finder → the panel is alone in the middle of the screen at full
     strength, with its strip (it appears at once: a move, not a show). Press Alt-Z twice → the panel
     hides and comes back with the UI, still alone. `/pgfe test` → it fades out where it stands.
  4. *The collapsed panel (TS-4).* `/pgfe test`, collapse the panel with its chevron, then `/pgfe test`
     twice (off, on) → the collapsed panel fades out and back in as one piece, its title reading
     *Test mode: Premade Groups Filter Extension* the whole time and no strip under it (amended for TS-1 of `docs/test-sim/2026-12-26/`, 2026-12-26: the title text only, the bare name since WT-PGFE, as DIAG-6 checks; the Result stands). Expand
     it, and `/pgfe test` to end the mode.
  **Fail:** the panel staying up into combat, jumping before it goes, popping in or out under the
  picker, left half-transparent, docked under a closed Group Finder after Alt-Z, the collapsed title
  losing its *Test mode:* word at any point of a fade, a strip on the collapsed panel, or a Lua error.
  Result: pass (owner-marked 2026-12-17)
- **FADE-11. Tool window scale (RV-PG, LibKa0s#167).** Settings → General → Window → a fourth row, *Tool
  window scale*, 0.5 to 2, at 1. Set it to 1.5 with the debug console open (`/pgfe debug`) → the console
  grows around its own center. Open the copy window (the console's Copy) and the skin picker
  (`/pgfe skin`) → both are larger, and each opens where it did before. The filter panel does not change
  size. Fold the console → its title bar stays put. Set the row back to 1 → every open window returns to
  its size. **Fail:** a window that jumps, one that opens somewhere else or off screen, a filter panel
  that changes size, or a Lua error.
  Result: pass (owner-marked 2026-12-29)
- **FADE-12. A composed row's tooltip says its default (RV-PG, LibKa0s#168).** Hover three rows the library
  composes: General → Window → *Fade windows and displays*, *Fade-in duration (s)* and *Tool window
  scale*. Each tooltip gives the default once (*Default: on.*, *Default: 0.2 seconds.* and *Default: 1.*),
  after the row's own words. **Fail:** no default, the default twice, or a Lua error.
  Result: pass (owner-marked 2026-12-29)
- **FADE-13. Tool window scale names this addon's windows (R2-PG, LibKa0s#179).** Settings → General →
  Window → hover *Tool window scale* → "Scales this addon's debug console, copy and skin picker
  windows.", then *Default: 1.* Open each: `/pgfe debug`, the console's Copy and `/pgfe skin`. **Fail:** an
  export, simulator, performance or icon window named, Master scale named, one of the three missing, or a
  Lua error.
  Result:

## Degraded install

- **DEGRADED-1. LibKa0s absent.** Rename `libs/LibKa0s` and `/reload` → one line saying LibKa0s is
  missing; `/pgfe version` answers; `/pgfe config` says the panel is unavailable; no Lua error.
  Restore the folder afterwards. Result: pass (owner-marked 2026-10-10)

## Attached panel and Apply

Each is in *Pending sign-off* until it records a pass. The targeting checks use the owner's
character as the reference: at the time of writing its best timed level is 13 in AOF, RLP, BV and KR
and 14 or more in the other four dungeons. On another character, read the panel's readout first and
substitute its numbers.

- **APPLY-1. Attached, same width.** Open PGF's dialog on the Dungeons category → the panel sits
  directly under it, edge to edge. Switch PGF to Raids → the panel hides; back to Dungeons → it
  returns at the same width; close PGF → it hides. Resize the Group Finder (or change UI scale) →
  the panel still matches PGF's width. Result: pass (owner-marked 2026-10-10)
- **APPLY-2. Targeting at N=14.** Type `14` in the level box and press Enter (the value is kept
  only on Enter or when the box loses focus; `45` snaps back to the stored level), key targeting on,
  Apply → exactly AOF, RLP, BV and KR
  are ticked in PGF's dungeon list **and** in the game's own Filter → Dungeons menu; the readout shows
  those four in gold and the rest gray; the search runs; chat says 4 dungeons, range `14-14`.
  Result: pass (owner-marked 2026-10-10)
- **APPLY-3. Everything timed.** Key level 2, Apply → `Every dungeon is already timed at +2; nothing
  to target.`; PGF's checkboxes and expression are unchanged. Result: pass (owner-marked 2026-10-10)
- **APPLY-4. Regions.** US portal, server regions on with OCE only, Apply → the expression block holds
  `( oce )`; every listed leader is on an Oceanic realm (hover a few). With PremadeRegions enabled
  the result is the same. Regions on with no region ticked, Apply → no region clause in the block, no
  refusal, listings from every region. Result: pass (owner-marked 2026-10-10)
- **APPLY-5. Composition.** As a Beast Mastery hunter, *Composition* on with *No one with my spec* ticked in its dropdown, Apply → no listed
  group already has a Beast Mastery hunter. Then only *No one with my class + role* ticked instead (the button never reads Any with both ticked; Any unticks both) → no listed
  group has a damage-dealing hunter of any spec. Switch spec without re-applying and refresh the
  search → the exclusion follows the new spec. Result: pass (owner-marked 2026-10-10)
- **APPLY-6. User expression kept.** Type `voice` in PGF's advanced filter, Apply → the marked block
  wraps your text; Clear → exactly `voice` remains and the dungeon ticks are back as before the Apply (amended for PGE-50, 2026-12-08; APPLY-29). Repeat with
  `mprating > 2000 or partyfit` → results honor both the block and the `or`. Result: pass (owner-marked 2026-10-10)
- **APPLY-7. Presets across characters.** Save a preset with Save as…, log in on another character,
  pick it from the Presets menu → the options match; the first character's own options are
  unchanged; Delete asks for confirmation and removes it from both characters' menus. Result: pass (owner-marked 2026-10-10)
- **APPLY-8. Copy into search box.** The field sits at the right end of the Apply row, labeled
  *Copy into search box*; hovering the label or the field explains why the addon cannot fill the
  search box itself. The `N-N` field selects all on click and cannot be typed over;
  The `N-N` is centered in the field. Ctrl+C, click the Group Finder search box, Ctrl+V → it pastes `14-14`. Apply → keyboard focus stays where it was (you can move and type
  in chat at once). Keyboard chain: click the copy field → `14-14` selected; Ctrl+C, Enter → the cursor is in the Group
  Finder search box (if it stays in the copy field, the client refused the focus change: record
  it); Ctrl+V, Enter → the search runs with `14-14`, no Lua error and no "action blocked"
  (`/console taintLog 1`, then check `Logs/taint.log` for this addon). Untick *Untimed dungeons at
  key level* → the copy box and its label dim, the box is empty and cannot be focused; tick it again → both return. Result: pass (owner-marked 2026-10-10)
- **APPLY-9. Targeting at N=15.** Key level 15, Apply → all eight dungeons ticked in PGF and in the
  game's Filter → Dungeons menu. Result: pass (owner-marked 2026-10-10)
- **APPLY-10. Experienced leader.** *Experienced leader* on at N=14, Apply → the block holds
  `( mpmapintime and mpmapmaxkey >= 14 )`; open a few listed groups' leader tooltips → each has timed
  that dungeon at 14 or higher. Result: pass (owner-marked 2026-10-10)
- **APPLY-11. Maximum group age.** *Maximum group age* on, 5 minutes, Apply → no listing older than five
  minutes appears (PGF's age column or the listing tooltip). Result: pass (owner-marked 2026-10-10)
- **APPLY-12. PGF minimized.** Minimize PGF's dialog while on Dungeons → the attached panel hides;
  `/pgfe apply` → `Maximize the Premade Groups Filter dialog first; nothing was applied.`, no search
  runs, no Lua error; maximize PGF → the panel returns. Result: pass (owner-marked 2026-10-10)
- **APPLY-13. Not on Dungeons.** With PGF on Raids, `/pgfe apply` → `Open Premade Groups Filter on
  the Dungeons category first; nothing was applied.` Result: pass (owner-marked 2026-10-10)
- **APPLY-14. Collapse.** Clicking anywhere on the header strip (the title band, not the arrow)
  folds and unfolds the panel exactly like the arrow does. Expanded, the corner button shows the
  skin's up arrow. Press it → the panel folds to the skin's title band only (title and arrow, 30px
  on Ka0s Default, no empty body under it), and the button shows the skin's down arrow. The band's
  edge closes cleanly around it (no corner art past the band, no metal header pieces) and sits flush
  under PGF's dialog. `/reload` → it stays folded with the same arrow; press the arrow → the rows
  return, the edge looks exactly as before folding, and the arrow flips back. Result: pass (owner-marked 2026-10-30)
  The metal-panel version passed, owner-marked 2026-10-10; expectation changed 2026-10-30 (the metal
  header strip and its arrows retired with the metal panel), re-check owed.
- **APPLY-15. Layout.** Expanded, no label is covered by its input box (key level, min score, max
  age) or by the Smart checkbox. The Smart checkbox sits about 60px right of the level box, and its
  text is as far from its box as every other row's text is from its own box; the readout (`AOF 13  RLP 13 …`) is one line, not cut off, and the
  gap from it to the Server regions row matches the gap between the other rows. The Server regions,
  Playstyle and Composition dropdowns are equally wide (about half the panel) and share one
  right-hand column.
  The Presets dropdown, Save, Save as and Delete share one row: the three buttons right-aligned at
  one width, their text not clipped, and the dropdown filling the rest of the row. Apply and Clear are equally wide, with a little more space above
  them than between the rows above; the *Copy into search box* label does not touch Clear, and the
  Apply row sits inside the frame. Result: pass (owner-marked 2026-10-10)
- **APPLY-16. (Removed.)** The Min leader M+ score row is gone: PGF's own *M+ Rating* row covers the
  leader's rating. The panel has no such row, and Apply writes no `mprating` clause. Result: pass (owner-marked 2026-10-10)
- **APPLY-17. Multi-select dropdowns.** Open the Server regions dropdown → *Any* (ticked) heads
  the Ka0s menu, a divider under it, then this portal's regions; tick two → the menu stays
  open, *Any* unticks, the button reads e.g. `OCE, CHI`; click *Any* → the menu stays open and every
  region unticks, the button reads `Any`. Tick every region one by one → on the last one the
  regions untick, *Any* is ticked and the button reads `Any` (never `5 selected`). Same for
  Playstyle; three long names read `3 selected`. Result: Passed (owner, 2026-11-02)
- **APPLY-18. Playstyle.** Playstyle on with Relaxed ticked, Apply → the block holds `( relaxed )`;
  hover a few listings → each is listed as Relaxed. Result: pass (owner-marked 2026-10-10)
- **APPLY-19. Tooltips.** Hover each checkbox row, on the box and on its label → a tooltip names
  the option and says what it does (Untimed dungeons, Smart, Server regions, Playstyle,
  Composition, Experienced leader, Maximum group age); clicking the label
  toggles the box. Hover the three number boxes, the four dropdown buttons, Save, Save
  as…, Delete, Apply, Clear and the copy field → each has a tooltip. Open the Server regions, Playstyle
  and Composition menus and hover each row, *Any* included → the row names the entry and says what it
  does (OCE: Oceanic realms, in the Sydney data center); the button's own tooltip no longer lists the
  entries. No tooltip sticks after the pointer leaves or the menu closes.
  Result: Passed (owner, 2026-11-02)
  Amended by AD-92-PGFE (LibKa0s#92): where each of these tooltips opens is APPLY-27's; the content
  checked here is unchanged.
- **APPLY-20. Smart key level.** On a character that never used the addon, *Smart* is ticked and
  the panel matches the owner's defaults: Toggle, Untimed dungeons, Smart, Server regions, Playstyle and
  Composition ticked (all three dropdowns read Any); Experienced leader and Maximum group age (15)
  unticked. Note your best timed levels on the Mythic+ tab. Tick *Smart* →
  the level box grays out and cannot be focused or typed in (hovering it still shows its tooltip), and shows the lowest best timed level
  + 1 (best timed 12, 13, 13, 14 → 13; all four at 13 → 14); the readout and the copy field follow.
  Apply → that level is targeted. Time a key that raises your lowest best → after the key completes
  the level moves up by itself. `/pgfe apply` with Smart on uses the same level. Untick *Smart* →
  the box is editable again and keeps the last level. Save a preset with Smart on, load another
  without it, load the first → Smart is ticked again. Result: pass (owner-marked 2026-10-10)
- **APPLY-21. Enable the extension's filters.** It is the first row, ticked on a new profile, with a
  wider gap under it. Apply, then untick it → chat says the block was removed; PGF's advanced filter
  holds only your own text, the dungeon ticks are back as before the Apply (Clear's doing since PGE-50; the wording corrected 2026-12-31), Apply is grayed out and `/pgfe apply`
  refuses. Settings → General → Filters shows *Enable the extension's filters* unticked as well (and *Enable*
  still ticked). Load a preset → it stays unticked. Tick it on the settings page → the panel's box
  ticks and the block is written back (no search runs). Result: pass (owner-marked 2026-10-10). Labels and placement changed by item 020 (2026-10-24): re-checked under PANEL-4, pass (owner-marked 2026-10-24).
- **APPLY-23. Row spacing.** Every row, from Untimed dungeons to Presets (the dungeon readout
  included), is the same distance from the next as the Server regions and Playstyle rows are; only
  the gaps under the toggle row, around the Presets row and above Apply are wider, and the dungeon
  readout sits a little closer under the key-level row. Result: pass (owner-marked 2026-10-10)
- **APPLY-22. Title, flush.** The title reads *Premade Groups Filter Extension* (without Ka0s since WT-PGFE, 2026-12-18), centered. The
  panel sits flush under PGF's dialog: its edge meets PGF's bottom border with no gap and no overlap
  of the panel's body, and PGF's border never draws over the panel's title strip, expanded or
  collapsed. The panel's title is centered on the whole header strip, expanded
  and collapsed, and does not touch the arrow button. Result: pass (owner-marked 2026-10-30)
  The metal-panel version passed, owner-marked 2026-10-10; expectation changed 2026-10-30 (the panel no
  longer rises 3px into PGF's border, the metal panel's overhang, retired), re-check owed.
- **APPLY-24. Region tags.** With PremadeRegions disabled, search Mythic+ → every listing's dungeon
  name starts with the leader's colored region (OCE, LA, CHI, MEX, BZL on US; ENG, GER, ... on EU),
  matching what PremadeRegions showed; list your own group → each applicant's name starts with
  their region. Settings → General → Region tags → untick *Show region tags in the Group Finder*, refresh →
  no tags. Enable PremadeRegions again → exactly one tag per row (its own). No Lua error and no
  "action blocked" with `/console taintLog 1`. Result: pass (owner-marked 2026-10-10). Labels and placement changed by item 020 (2026-10-24): re-checked under PANEL-4, pass (owner-marked 2026-10-24).
- **APPLY-25. Season-data request, off-season and fresh login.** With `/etrace` (or an event trace
  addon) filtered to `CHALLENGE_MODE_MAPS_UPDATE`, log in fresh and open PGF on Dungeons → the
  readout says loading, then fills in; the trace shows a handful of updates, not a steady stream.
  Off-season (the map table empty), open the panel and leave it up a minute → the readout stays on
  loading and the trace stays quiet: exactly one `C_MythicPlus.RequestMapInfo` per loading screen,
  no request/reply loop. Zone through a loading screen → one more request, then quiet again.
  Headless stand-in: the `panel:` request-count cases (`m.mapInfoRequests`). Result: pass (owner-marked 2026-10-10)
- **APPLY-26. Region colors.** Settings → General → *Region tags* → *Show region tags in the Group
  Finder*, then an *Americas and Oceania (US realms)* heading with OCE LA CHI MEX BZL in their
  colors, the five pickers under it, then *Europe (EU realms)* with ENG ... RUS and seven pickers,
  then *Reset region tag colors*. Hover a picker → the
  region's description. Change OCE's color (drag in the color wheel, then Okay) → the preview line
  follows; search Mythic+ on a US character → OCE listings show the new color, others unchanged.
  Open the color wheel and Cancel → the old color stays. `/pgfe set regionColors.oce 255 0 128` →
  pink; *Reset region tag colors* → every tag back to its default, other settings untouched. The color
  wheel shows no opacity slider. Result: pass (owner-marked 2026-10-23). Labels and placement changed by item 020 (2026-10-24): re-checked under PANEL-4, pass (owner-marked 2026-10-24).
- **APPLY-27. The panel's tooltips open beside the panel (AD-92-PGFE, LibKa0s#92, standalone-windows
  *Tooltip placement*).** Open PGF's dialog on Dungeons with the panel showing, expanded, under Ka0s
  Default. Hover *Untimed dungeons* (the box, then its label), the key-level box, *Smart*, the Server
  regions dropdown button, the Presets dropdown, Save, Apply, Clear and the copy box and its label →
  each tooltip opens outside the panel's right edge, a hair (2px) off it, its top level with the
  hovered control's top; moving the pointer along the control does not move it, and it covers none of
  the panel's rows. The words are the same as before (APPLY-19). Drag the Group Finder (or move PGF's
  dialog) so the panel's right edge is near the screen's right edge → the same tooltips open outside
  the panel's left edge instead, never over the panel. Open the Server regions menu and hover *Any*
  and OCE → each entry's tooltip opens beside the menu, right of it (left near the screen's edge),
  level with the entry. `/pgfe test` with PGF's dialog closed → the panel alone shows the same
  placements. Hover the collapse chevron and the gear → their tooltips stay centered above the mark
  (SKIN-57). Degraded (DEGRADED-1's rename): an option's tooltip opens centered above it. Fail: a
  tooltip at the pointer, hung off a control's corner over the next rows, over the panel, or a Lua
  error. Result:
- **APPLY-28. The panel's tooltips through the library's PlaceOr and HideFor (RV124A-PGFE, LibKa0s
  v1.124.0, Tooltip minor 2).** Open PGF's dialog on Dungeons with the panel showing, expanded, under
  Ka0s Default. Repeat APPLY-27's hovers (*Untimed dungeons*, the key-level box, the Server regions
  dropdown button, Save, Apply, Clear, the copy box) → every tooltip opens exactly where APPLY-27 says,
  outside the panel's right edge (left near the screen's right edge), 2px off, its top level with the
  control, and the words are unchanged. Move the pointer from one control straight onto the next →
  the first tooltip goes, the next one opens, and none is left behind. Hover a control and move off it
  onto empty panel space → its tooltip goes. Hover a PGF row or a Group Finder control outside the
  panel right after leaving a panel control → that tooltip shows normally and is not blanked by the
  panel. Fail: a tooltip in a new place, a tooltip that stays after the pointer leaves its control, a
  tooltip of another frame that blinks out as the pointer leaves a panel control, or a Lua error.
  Result:
- **APPLY-29. Clear puts the dungeon ticks back (PGE-50, 2026-12-08).** Open PGF's dialog on Dungeons,
  tick two dungeons by hand and note which. Apply with key targeting on → the ticks change to the
  untimed dungeons. Apply again at another key level, then press Clear → exactly your two hand-picked
  dungeons are ticked again and the advanced filter holds only your own text. `/reload` between an
  Apply and a Clear → Clear still restores them. With key targeting off, Apply then Clear → the ticks
  are left as they were. Fail: Clear leaving Apply's ticks, restoring the first Apply's ticks instead
  of yours, or a Lua error. Result:
- **APPLY-30. The panel's edges after a scale change (RV-PremadeGroupsFilterExtension, LibKa0s#132,
  2026-12-08).** Open PGF's dialog on Dungeons with the panel under it; note the 1px edges of the four
  dropdowns (Region, Playstyle, Composition, preset). Change the UI scale in the game's settings and
  reopen the Group Finder → the dropdown edges are still one crisp pixel, not blurred or two pixels
  wide. Turn on the test mode (`/pgfe test`) with PGF closed, then off → the edges stay crisp in both
  placements. `/fstack` over the dialog shows nothing new, and no Lua error or taint message appears
  when opening the Group Finder or starting a search. Fail: a blurred or doubled edge, a Lua error, or
  an "interface action failed" message. Result:
- **APPLY-31. The Region tags preview line shows the unknown realm's mark (TS-2 of
  `docs/test-sim/2026-12-09/`, 2026-12-09).** Settings → General → *Region tags* → each portal's preview
  line (OCE LA CHI MEX BZL, then ENG ... RUS) ends in a `?` in the unknown-realm gray (Ka0s Default),
  after the last tag. Switch the skin (General → *Skin*) to another skin and back to the tab → the
  `?` takes that skin's disabled-text color, the same color as the `?` on a Group Finder listing whose
  leader's realm the addon does not know (SKIN-46). Changing a region's color moves its tag and
  leaves the `?` as it was. Fail: no `?`, a `?` in another color than the listing's, or a Lua error.
  Result: pass (owner-marked 2026-12-10)
- **APPLY-32. Clear's tooltip says what Clear does (RV-PGFE, LibKa0s#135 row PGFE-RM-1).** Open PGF's
  dialog on Dungeons with the panel showing, hover **Clear** → the tooltip reads *Remove this addon's
  block from Premade Groups Filter's advanced filter. It keeps your own text there and puts the dungeon
  checkboxes back the way they were before you pressed Apply.* Tick two dungeons yourself, press Apply,
  then Clear → the two ticks you made are back, as the tooltip says (APPLY-29). Fail: the old sentence
  saying the checkboxes stay as they are, a tooltip that does not match what Clear did, or a Lua error.
  Result: pass (owner-marked 2026-12-16)
- **APPLY-33. A preset keeps Premade Groups Filter's own Dungeons settings (PGFE-27, GitHub #27).**
  Open PGF's dialog on Dungeons with the panel showing. In PGF set an M+ Rating minimum, a Members
  range, a Tanks or Heals row, a difficulty, tick *Party fit*, tick two dungeons and type `voice` in the
  advanced filter. Press Apply, then *Save as* `p27` → one line, *Saved preset "p27".*, and nothing else.
  Change every one of those PGF rows, untick the dungeons, type other text, then pick `p27` from the
  Presets menu → every PGF row, the two dungeons you ticked yourself (not Apply's) and `voice` are back,
  the advanced filter holds no `[pgfe]` block, and no chat line. Apply → exactly one block is added.
  Minimize PGF's dialog (still on Dungeons), pick another preset saved the same way, maximize → its
  PGF rows show. Switch PGF to Raids and pick `p27` → the extension's options load and one line says
  Premade Groups Filter is not on the Dungeons category; Raids' rows are untouched. In combat, pick
  `p27` on Dungeons → one line says its settings cannot be loaded in combat. Pick a preset saved
  before this change → one line says it was saved without Premade Groups Filter's settings, and PGF's
  rows stay as they were. `/reload` and pick `p27` → still restored. Fail: a PGF row not restored, a
  doubled `[pgfe]` block, Apply's ticks saved instead of yours, more than one chat line, Raids' rows
  changed, or a Lua error. Result: pass (owner-marked 2026-12-16)
- **APPLY-34. The filters switch's new name and tooltip (settings review 2026-12-30, D-3, Retail).** Open
  PGF's dialog on Dungeons with the panel showing → its first box reads *Enable the extension's filters* on
  one line, and so does Settings → General → *Filters*. Hover each → the same tooltip, ending *Default: on.*
  Note PGF's dungeon ticks, press Apply so they change, then untick the box → the ticks are back as you
  noted them, as the tooltip says. `/pgfe apply` → the chat line says to tick *Enable the extension's
  filters* first. Tick it → the filters are written again. Fail: the old name anywhere, a label cut off,
  ticks that do not come back, or a Lua error. Result:

## Leader blocklist

PGFE-3 (GitHub #3). Retail, PGF's dialog on Dungeons with the panel showing, *Enable the extension's
filters* on, and Apply pressed once after this version loaded (the block then carries
`not pgfe_blocked`; check PGF's advanced filter shows it). Pick a leader you do not mind hiding, and
note their `Name-Realm`.

- **BLOCK-1. Block from the result list; the group leaves at once (PGFE-3).** Search, right-click a
  listing → the menu shows Blizzard's entries (and RaiderIO's or other addons' if installed), then a
  divider and *Block leader (PGFE)*. Pick it → one chat line, *Blocked Name-Realm. Groups they lead
  are hidden while Hide blocked leaders is on.*, and the listing leaves the results without a new
  search; any other listing by that leader is gone too. Search again → still hidden. Settings →
  Blocked Leaders → General: untick *Hide blocked leaders* → the group is back at once; right-click it
  → the entry now reads *Unblock leader (PGFE)*; pick it → *Unblocked Name-Realm.* Tick the switch
  again. Fail: no entry, the entry above Blizzard's, the group still listed after the block, a second
  chat line, or a Lua error. Result: pass (owner-marked 2026-12-16)
- **BLOCK-2. The tooltip line (PGFE-3).** Block a leader, untick *Hide blocked leaders*, hover their
  listing → after Premade Groups Filter's own lines the tooltip ends with *Blocked by PGFE* in the
  skin's red, and the tooltip is sized to fit it. Hover an unblocked group → no such line. Switch PGF
  to Raids, block a raid leader from its menu, hover the listing → the line shows there too. Fail: the
  line missing, cut off, on an unblocked leader, or a Lua error. Result: pass (owner-marked 2026-12-16)
- **BLOCK-3. The slash verbs (PGFE-3).** `/pgfe block Name-Realm left the key` → *Blocked …*.
  `/pgfe block name-realm` (other case) → *Name-Realm is already blocked.* `/pgfe block` → one usage
  line naming `/pgfe block Name-Realm [note]`. `/pgfe blocklist` → one chat line saying how many lines
  went to the debug console, and the console opens on a list of every blocked leader with the date
  added and *left the key*. `/pgfe unblock Name-Realm` → *Unblocked …*; again → *… is not on your
  blocklist.* With every leader removed, `/pgfe blocklist` → *No leaders are blocked.* in chat and no
  console. `/pgfe disable`, then `/pgfe block X` → the disabled line, nothing added; `/pgfe enable`.
  Fail: a list printed into chat, a wrong count, or a Lua error. Result: pass (owner-marked 2026-12-16)
- **BLOCK-4. The Blocked Leaders page (PGFE-3).** Settings → AddOns → this addon → *Blocked Leaders*
  sits between General and Profiles. Its strip reads *General | Blocked leaders*. General: the *Hide
  blocked leaders* box, the tooltip line's preview (BLOCK-8) and a note on how the list works. Blocked leaders: a *Block a leader* heading
  over a *Name-Realm* box, a *Note* box and *Block*, then a heading with the count and one line per
  leader, sorted by name: the name over the date it was added (gray), its note in a box, *Remove*.
  Type a name and press Enter → it joins the list; type a note on an entry and press Enter, close and
  reopen the page → the note stayed. *Remove* → the line goes and that leader's groups show again on
  the next look at the results. Header *Defaults* (with the switch off) → the switch is on again, the
  list unchanged; its tooltip says the list is kept. Master controls → *Reset all settings* → the
  list is still there. Log onto another character → the same list. Skins: with *Ignore settings
  panel* off, switch skins → the page's boxes and buttons follow the skin. Fail: the page missing or
  out of place, a widget left over after a Remove, a note lost, a reset that empties the list, a
  per-character list, or a Lua error. Result: pass (owner-marked 2026-12-16)
- **BLOCK-5. Realm names (PGFE-3).** Block a leader from your own realm (the listing shows no
  realm) → the page lists them as `Name-YourRealm` (spaces dropped), and their groups hide. Block one
  from a realm with a space, hyphen or apostrophe (Azjol-Nerub, Mal'Ganis, Area 52, Twisting Nether)
  from the menu → their groups hide; `/pgfe unblock` with the realm typed differently (`azjolnerub`,
  `Area52`) → *Unblocked …*. Then (TS-4 of `docs/test-sim/2026-12-14/`) block a leader whose name
  has an accented letter (É, Ö, Ñ and the like) from the menu → their groups hide, their tooltip
  shows *Blocked by PGFE*, and the page lists the name with its accent. Fail: a leader not matched
  because of how the realm or the name is written, an accent dropped from the listed name, or a Lua
  error. Result: pass (owner-marked 2026-12-16)
- **BLOCK-6. Sign-up, combat and other categories (PGFE-3).** With a leader blocked, sign up to
  another group by left-click (and with PGF's one-click sign-up if you use it) → the sign-up dialog
  and the application work as before; no *Interface action failed because of an AddOn* message and no
  `ADDON_ACTION_BLOCKED` in BugSack. Right-click a group and close the menu without picking → nothing
  happens. Enter combat (a training dummy), `/pgfe block Name-Realm` → *Blocked …*, no error (the
  list re-filters at the next search). On Raids or Custom, type `not pgfe_blocked` into PGF's advanced
  filter → the blocked leader's groups hide there too. Fail: a blocked action, a taint message, or a
  Lua error. Result: pass (owner-marked 2026-12-16)
- **BLOCK-7. Diagnostics (PGFE-3).** `/pgfe diagnostics` → the dependencies section has
  `blocklist: entries=N hide=true menu=true tooltip=true` with N your list's size. Untick *Hide
  blocked leaders* → `hide=false`. Fail: `menu=false` or `tooltip=false` on Retail, or a wrong
  count. Result: pass (owner-marked 2026-12-16)
- **BLOCK-8. The General tab previews the tooltip line (TS-1 of `docs/test-sim/2026-12-14/`,
  Retail).** Settings → AddOns → this addon → *Blocked Leaders* → General → under the *Hide blocked
  leaders* box and above the note, a line *A blocked leader's listing ends its tooltip with:* over
  *Blocked by PGFE* in the skin's red (Ka0s Default). With *Ignore settings panel* off, switch skins
  on the Skin tab and come back → the line is still there, in that skin's red. Block a leader and
  hover their listing (BLOCK-2) → the tooltip's last line looks the same as the preview. Fail: no
  preview, a preview in another color or wording than the live line, the preview below the note, or
  a Lua error. Result: pass (owner-marked 2026-12-16)
- **BLOCK-9. The Blocked leaders tab, empty and long (TS-2 of `docs/test-sim/2026-12-14/`, Retail).**
  With your list empty (remove every entry, or `/pgfe blocklist` says *No leaders are blocked.*),
  Settings → *Blocked Leaders* → *Blocked leaders* → under the add line, a heading *0 blocked
  leader(s):* and a line starting *No leaders are blocked yet.* Then block 25 obviously made-up names
  a letter apart on a realm that does not exist (`Zzfakea-Nowhererealm` to `Zzfakey-Nowhererealm`,
  typed in the add line or as a macro of `/pgfe block` lines) → the heading reads *25 blocked
  leader(s):*, the names are listed in alphabetical order whatever order you typed them, each with
  its date, note box and *Remove*, and the tab scrolls to the last one at the default panel size.
  Remove them all → the empty line is back. Made-up names hide no real player's group. Fail: no empty
  line, a wrong count, an unsorted or cut-short list, a tab that does not scroll, or a Lua error.
  Result: pass (owner-marked 2026-12-16)
- **BLOCK-10. The list scrolls in its own ten-line window (PL-R-PremadeGroupsFilterExtension, VIRT,
  2026-12-20, Retail).** Block 25 made-up leaders as in BLOCK-9 (`Zzfakea-Nowhererealm` to
  `Zzfakey-Nowhererealm`) and give `Zzfakeq-Nowhererealm` a note. Settings → *Blocked Leaders* →
  *Blocked leaders* → under the count heading, a box ten lines tall holds the first ten names, each
  line the name over its date (gray), its note box and *Remove*, with a scroll bar at its right edge in
  the skin's colors. Wheel over the lines and drag the bar → the window moves a few lines at a time
  through all 25, in order, the last fully in view at the bottom; the page itself scrolls when the
  pointer is outside the box. Scroll to *Zzfakeq* → its note is the one you typed; edit it and press
  Enter, scroll away and back, close and reopen the page → the new note stayed on *Zzfakeq* and on no
  other line. Scroll down and press *Remove* on *Zzfakep* → *Zzfakep* goes, the count reads 24 and
  every other name is still listed. Remove leaders until five remain → the box shrinks to five lines
  with the bar disabled; add one back from the add line → it joins in order. Switch skins on the Skin
  tab (with *Ignore settings panel* off) and come back → the lines' boxes and buttons wear the new
  skin; turn *Ignore settings panel* on → the lines go back to the stock look (the bar may keep the
  skin's colors: a known limit). Switch to another addon's settings page and back → no line of this
  list appears anywhere else. With `/pgfe debug on`, a *Remove* on this page writes a
  `blocklist redraw` TIMING line under 16 ms. Remove the made-up names when done. Fail: a note or a
  Remove reaching the wrong leader, a name missing or out of order while scrolling, rows left blank
  after a scroll, a line of this list on another page, the old skin on the rows, or a Lua error.
  Result: owner reported pass (2026-12-25)
- **BLOCK-11. A long `/pgfe blocklist` fills the console in steps (PL-R-PremadeGroupsFilterExtension,
  STEP, 2026-12-20, Retail).** With more than 99 leaders blocked (a macro of `/pgfe block
  Zzfake<n>-Nowhererealm` lines, made-up names on a realm that does not exist), `/pgfe blocklist` →
  one chat line reading *blocklist: N lines going to the debug console, K still to write. Use Copy to
  share it.*, the console opens, and the list fills in over a few frames with no hitch; every leader
  is there at the end, in order, and Copy carries the whole list. Run it again and type `/pgfe
  disable` at once → one line *… report line(s) not written: stopped* and nothing more is written;
  `/pgfe enable`. With fewer than 100 leaders the report lands at once as before (*N lines written to
  the debug console*). Remove the made-up names when done. Fail: a hitch on the verb, a line missing or
  out of order, lines still arriving after the disable, or a Lua error.
  Result: owner reported pass (2026-12-25)
- **BLOCK-12. A leader's note is a save box (SB-PGFE, LibKa0s v1.151.0, Retail).** `/pgfe block
  Zzfakea-Nowhererealm`, then Settings → *Blocked Leaders* → *Blocked leaders* → its empty note box has
  a plain edge and a muted **Save** inside its right end. Type `left the key` → orange edge, **Save**
  lit. Click elsewhere, click the *General* tab and back, close and open the window → the text is still
  there, still orange. Press **Enter** → green edge for two seconds with a check mark and **Saved**, then
  a plain edge and **Saved** stays. Change the text and click **Save** → the same. Change it and press
  **Escape** → the saved note is back. Empty the box and save → the muted **Save** again. Enter combat (a
  training dummy) with the page open, change the text and press **Enter** → the refusal in chat, and the text stays,
  still orange. The *Name-Realm* and *Note* boxes of the add line show no **Save**: *Block* is their button. Fail: a
  note stored or lost by clicking away, an edge and a word that disagree, text running under the button, or a Lua
  error. Result:
- **BLOCK-13. An unsaved note stays with its leader (SB-PGFE, LibKa0s v1.151.0, Retail).** Block 15
  made-up leaders (`Zzfakea-Nowhererealm` to `Zzfakeo-Nowhererealm`) and open the *Blocked leaders* tab.
  Type a note on *Zzfakeb* and do not save it. Scroll the list to the end and back → the text is on *Zzfakeb*, still
  orange, and no other line showed it. *Remove* *Zzfakea* → the lines move up and the text went with *Zzfakeb*.
  Switch skins on the Skin tab and come back → still there. *Remove* *Zzfakeb* and block it again → its note is
  empty. Type on *Zzfakec* without saving, then create a *Spare* profile on the Profiles page and switch back → every note
  reads what was saved and none is orange. Type again and `/reload` → the text is gone. Remove the
  made-up names and the *Spare* profile. Fail: unsaved text on another leader's line,
  kept after the profile switch, or a Lua error. Result:
- **BLOCK-14. The Blocked Leaders page's two tooltips (settings review 2026-12-30, D-5, Retail).** Settings →
  *Blocked Leaders* → *General*, hover *Hide blocked leaders* → the tooltip says blocked leaders' groups also
  show while the filters are off on the General page > Filters, and ends *Default: on.* Hover the header
  **Defaults** → *Restore every Blocked Leaders setting on this profile to its default: Hide blocked leaders.
  The blocklist itself is kept.* Untick *Enable the extension's filters* on the filter panel → a blocked
  leader's group shows again, marked in its tooltip; tick it and refresh the results → the group is gone. Fail: a sentence missing or
  twice, a group that does not follow the filters, or a Lua error. Result:
- **BLOCK-15. A block in combat, and names the client protects (DC-7 of `docs/debug-coverage/2026-12-30/`,
  2026-12-31, Retail).** `/pgfe debug on`, search on Dungeons, enter combat with a training dummy and `/pgfe
  block` a leader who is on the list → the group stays, and the line ends `shown groups not filtered again:
  in combat`. Leave combat and refresh → the group is gone. If the list was ever filled while the client
  protects names (in combat, or in an instance) → at most one `[Env] a leader's name could not be read`
  line, and no Lua error. Unblock the leader afterwards. Fail: no reason on the line, the protected-name
  line repeating, or a Lua error. Result:

## EllesmereUI skin

**Retired 2026-10-29 (the skinning rollout's PG-06, owner ruling O4).** `core/EUIBridge.lua`,
`modules/EUISkin.lua` and the *EllesmereUI skin* settings tab are gone: EllesmereUI is the Skin
tab's `eui` source, painted by LibKa0s's provider, and the stored `euiSkin` switch was migrated to
`skin.source`. The checks below are the record of the old bridge and are not re-run; the
EllesmereUI checks under the library's source replace them in *Skins* below (SKIN-24 to SKIN-28). PANEL-2 and
PANEL-4's *EllesmereUI skin* bullets are superseded the same way: the tab is now *Skin*, and the PGF
skin's link box is on the *Skin* tab while EllesmereUI is loaded.

Needs EllesmereUI (with EllesmereUI Blizzard Skin) and Premade Groups Filter - EllesmereUI Skin
installed, unless a check says otherwise. EllesmereUI's switches are under *Blizz UI Enhanced >
Blizzard Window Skins > Third-Party Addons*; check the wording there matches the hints on our
settings tab and record any difference.

- **SKIN-1. EllesmereUI absent.** Disable EllesmereUI, `/reload` → no Lua error; the panel looks
  exactly as without this feature (metal border, flush under PGF's dialog). Settings → General →
  *EllesmereUI skin*: four red lines (each with its hint), "a condition above is not met", the box
  checked but disabled; hovering it lists what is missing. `/pgfe set euiSkin false` works;
  `/pgfe set euiSkin true` is then refused with the reasons. Result: pass (owner-marked 2026-10-10)
- **SKIN-2. Everything on.** All four conditions on, *Use the EllesmereUI skin* ticked, `/reload`,
  open PGF on Dungeons → the panel wears the same flat shell as PGF's dialog, flush against it
  and neither drawn over the other; title white and centered in the 25px top bar; 16px
  checkboxes with the accent block and ring when ticked, Smart's text as far from its box as every
  row's (no tighter); flat number boxes (Smart's grayed level and
  the dimmed copy box keep their gray); flat dropdowns with EllesmereUI's arrow, opening
  EllesmereUI-styled menus; flat buttons (gray when disabled); the readout's gold/gray colors kept.
  The settings tab shows four green lines and "The skin is applied." Result: pass (owner-marked 2026-10-10)
- **SKIN-3. Collapse.** Fold the skinned panel → only the 25px bar is left, the border closes
  cleanly around it (no squashed atlas corners, no metal header pieces), and the glyph is a plus;
  unfold → a minus, the body back. The glyph brightens on hover. Result: pass (owner-marked 2026-10-10)
- **SKIN-4. Master off.** In EllesmereUI turn off *Skin Third-Party Addons*, `/reload` → the panel is
  stock; our tab shows the master line red and the box disabled. Turn it back on in EllesmereUI
  (no reload) → PGF's dialog and our panel are painted at once (or on the panel's next show). Result: pass (owner-marked 2026-10-10)
- **SKIN-5. Our entry off.** Untick *PremadeGroupsFilterExtension* in EllesmereUI's Third-Party
  Addons list, `/reload` → stock panel, that line red, box disabled. Result: pass (owner-marked 2026-10-10)
- **SKIN-6. PGF's skin off.** Untick *PremadeGroupsFilter* there (or disable Premade Groups Filter -
  EllesmereUI Skin), `/reload` → both windows stock; our pgf line red, box disabled. Re-tick it
  without a reload, then reopen PGF on Dungeons → our panel is painted on that show. Result: pass (owner-marked 2026-10-10)
- **SKIN-10. PGF's skin missing or disabled.** Remove the Premade Groups Filter - EllesmereUI Skin
  folder, restart → the pgf line reads *not installed* and a box right under it holds
  `https://www.curseforge.com/wow/addons/premade-groups-filter-ellesmereui`; click it → the link is
  selected, Ctrl+C copies it, typing puts it back. Reinstall it but disable it in the AddOns list →
  the line reads *installed but disabled*, no link box. Enable it and untick *PremadeGroupsFilter*
  in EllesmereUI → *turned off in EllesmereUI*. Result: pass (owner-marked 2026-10-10). The link box's place changed by item 020 (2026-10-24): re-checked under PANEL-4, pass (owner-marked 2026-10-24).
- **SKIN-7. Our switch.** Everything on, untick *Use the EllesmereUI skin*, `/reload` → stock panel,
  "The skin is off." Tick it → the panel is painted at once, no reload. Untick it again → a popup
  asks to reload; *Later* leaves the panel painted, *Reload* reloads into the stock panel. Result: pass (owner-marked 2026-10-10)
- **SKIN-8. Live re-read.** With the settings tab open in one window, change an EllesmereUI switch,
  come back and reopen the page → the lines and the box's disabled state follow without a reload.
  Result: pass (owner-marked 2026-10-10)
- **SKIN-9. Stand-down and theme.** `/pgfe disable` then `/pgfe enable` on a skinned panel → no
  error, still painted. Change EllesmereUI's accent color → the checkbox accent follows; change the UI
  scale → the accent block stays centered. `/pgfe diagnostics` → the dependencies section names the
  four conditions and `applied=true`. Result: pass (owner-marked 2026-10-10)

## Skins

The skinning rollout's checks (Ka0sAddonsCommonTasks `docs/2026-10-29-SKINNING_ROLLOUT/`, items
PG-01, PG-02, PG-04 and PG-06; each check names the items it verifies). Start from a **fresh client
start** after checking out the branch, with Premade Groups Filter on and the Group Finder open on
Dungeons unless a check says otherwise. Pick skins on `/pgfe config` → General → **Skin**. The nine
skins are Ka0s Default, Obsidian, Azeroth, Glass, High Contrast, Ember, WoW Default, WoW Midnight and
WoW Forever. Every check also fails on a Lua error or a taint warning (`/console taintLog 1`).

The addon draws no HUD, so the one-time HUD style reset (owner ruling O2) has nothing to reset here,
and the library follow-ups' rulings on HUD text (Ignore fonts reaching the HUD, a HUD face per skin)
have nothing to act on. Since the follow-ups (LibKa0s v1.81.0, owner ruling R-2) Ka0s Default looks
like Ka0s Default everywhere, the attached panel included: PGF's own metal look is gone from Ka0s
Default, and a player who wants the client's look picks **WoW Default** (SKIN-11).

- **SKIN-11. Ka0s Default wears the Ka0s look; WoW Default the client's (PG-01, PG-02; the
  follow-ups' PG-01).** On **Ka0s Default** (every profile's start), open PGF on Dungeons → the
  attached panel wears Ka0s Default like every other Ka0s window: the Ka0s edge and background flush
  under PGF's dialog (no metal border, no Blizzard background or title streaks), the gold centered
  title, the collapse arrow as the skin's page button, 24px Ka0s check boxes centered on their rows,
  the skin's number boxes, dropdowns and buttons, white labels and the readout's gold and gray, in
  Oxanium. Fold and unfold it → it folds to Ka0s Default's 30px title band and back (APPLY-14).
  LAYER-1's two `/dump` lines answer as they did. Pick **WoW Default** → the panel takes the client's
  look (its face Friz Quadrata), live. The settings pages are stock (*Ignore settings panel* is on in
  a new profile). The debug console (`/pgfe debug`) wears the library's Ka0s Default, the same look
  as every other Ka0s addon's console. Fail: the metal panel on Ka0s Default, a Lua error, a label
  overlapping its box, or a settings page skinned while *Ignore settings panel* is on. Result: pass (owner-marked 2026-10-30)
- **SKIN-12. The Skin tab (PG-01).** Settings → General → the tabs read *Master controls*, *Filters*,
  *Region tags*, **Skin**, Skin last. It shows **Skin source** (*Ka0s skins*, *EllesmereUI*), the
  nine skins with their swatches under a **Look** heading, **Font and texture** (**Font** and
  **Texture**, both on "Skin's default" in a new profile), the Scope (**Ignore settings panel** on,
  **Ignore fonts** off), **Copy to every Ka0s addon…** and the note. With EllesmereUI loaded, its own
  condition line names *PremadeGroupsFilterExtension* (the folder, as EllesmereUI's Third-Party
  Addons list shows it). `/pgfe get skin.skin` → `ka0s`; `/pgfe set skin.skin nonsense` is refused;
  `/pgfe set skin.skin obsidian` repaints the open panel at once. Result: Owner reported pass, 2026-10-31
- **SKIN-13. The first-run picker (PG-04; owner ruling O3; the follow-ups' ruling R-11).** On a
  profile that has never closed it (any profile right after the upgrade, old or new) log in → the
  library's skin picker shows once, titled **Choose a skin**, with *Ka0s Premade Groups Filter
  Extension* in full on its own line above the skin dropdown (the roster's longest name: nothing cut
  off, the window wide enough for it), no eye (the addon has no window of its own to preview) and a
  settings gear. Pick a skin → it previews on the attached panel if it is open. Close
  it without applying → the stored skin is worn again and `/pgfe get skin.pickerSeen` is `true`;
  `/reload` → no picker. On another unseen profile, **Apply** → the pick is stored (`/pgfe get
  skin.skin`). The gear saves and opens General on its **Skin** tab. With several Ka0s addons on unseen profiles, their
  pickers come one at a time. Result: pass (owner-marked 2026-10-30)
  Expectation changed 2026-11-04 (R7-PG): the picker now has an eye, and with PGF's dialog closed the
  panel shows alone in test mode while the picker is up (SKIN-53, SKIN-54); re-check owed.
- **SKIN-14. The picker waits: combat and the off switch (PG-04).** On an unseen profile (`/pgfe set
  skin.pickerSeen false`), log in while in combat (on a target dummy, `/reload` mid-fight) → no
  picker until combat ends, then it shows once. `/pgfe disable`, `/pgfe set skin.pickerSeen false`,
  `/reload` → no picker while disabled; `/pgfe enable` → nothing shows until the next login or
  profile event. With the picker open, `/pgfe disable` → it goes away and `skin.pickerSeen` stays
  `false`. Result: pass (owner-marked 2026-10-30)
- **SKIN-15. The attached panel, each skin live (PG-02; the follow-ups' PG-01).** With the panel
  open and expanded, pick each skin in turn, then Ka0s Default again → with **no reload** the one
  panel repaints in place, flush under PGF's dialog at the same width: the skin's window edge and
  background (no metal border, no Blizzard background or title streaks showing through), the title in
  the skin's title color and face, the collapse arrow as the skin's page button, 24px check boxes
  centered on their rows with each label at the same distance as before, the skin's number boxes,
  dropdowns and buttons, labels in the skin's body text. Back on Ka0s Default it is SKIN-11's Ka0s
  look, the same frame (no second panel). Fail: a surface on
  the old skin until `/reload`, metal art showing under any skin, or a label overlapping its box.
  Result: pass (owner-marked 2026-10-30)
- **SKIN-16. The panel folded under a skin (PG-02).** Under Ka0s Default, Azeroth and High Contrast fold the
  panel → only the skin's title band is left, closed cleanly with no metal header pieces; unfold →
  the body is back. Switch skin while folded → it stays folded at the new skin's band height. Result: pass (owner-marked 2026-10-30)
- **SKIN-17. The panel's states and the shared frames under a skin (PG-02).** Under a non-default
  skin: Smart on → the level box's text reads disabled gray; Smart off → normal; the copy box and its
  label dim when there is no range; Save and Delete gray when disabled; the readout's targeted
  dungeons in the skin's accent and the others gray; PGF minimized or unsupported shows the gray
  note. Hover any option → the tooltip's title and body take the skin's tooltip colors and the
  tooltip frame is Blizzard's. Open each dropdown → the menu wears the skin (SKIN-43). *Save as* and
  *Delete* → the popups are stock and draw over the panel (LAYER-2). Result: Passed (owner, 2026-11-02)
- **SKIN-18. The settings pages under each skin (PG-01, PG-04).** Untick **Ignore settings panel**,
  then walk the landing page, every General tab (Region tags: its headings, preview lines, color
  pickers in their rows and the reset button; Filters: the switch and its lines) and the Profiles
  page under several skins → each follows the skin, live. Tick it again → the pages are stock again,
  no reload. Open another Ka0s addon's settings and a non-Ka0s AceGUI addon's, and flip between them →
  only this addon's pages are skinned (the AceGUI pool leak check). Result: pass (owner-marked 2026-10-30)
- **SKIN-19. The debug console under each skin (PG-04; the follow-ups' LK-06b).** With a non-default
  skin, `/pgfe debug`, then its **Copy** window and `/pgfe diagnostics` → each wears this addon's
  skin: edge, title, log lines, scroll bar, and the title bar's labels (the toggle and the
  *Diagnostics* link) in the skin's face; the resize grip in the corner takes the skin's icon tint
  (the client's art on Ka0s Default and WoW Default). On Ka0s Default those title-bar labels are
  Oxanium where LibKa0s v1.80.0 drew Friz Quadrata. Switch back to Ka0s Default with the console open
  → it recolors with no reload. Result: pass (owner-marked 2026-10-30)
- **SKIN-20. Fonts and the overrides (PG-01; the follow-ups' PG-01).** On an English client each skin
  draws its own family on the attached panel and the console, with no empty squares (Ka0s Default's
  Prototype on the panel too). Tick **Ignore fonts** under Ember → every string on the panel and the
  console (its title-bar labels included) keeps the game's face and size and still takes the skin's
  colors. Untick it, set **Font** to another LibSharedMedia font → the panel's text takes it; clear it
  → "Skin's default" again. **Texture** changes nothing visible (the addon draws no bars). Result: Owner reported pass, 2026-10-31
- **SKIN-21. Profiles (PG-01, PG-04).** Give two profiles different skins and switch between them on
  the Profiles page → the panel and console follow each time, no reload. Create a new profile → the
  picker shows for it; reset a profile → Ka0s Default and the picker again. A profile switch with the
  picker open takes it down unmarked first. Result: pass (owner-marked 2026-10-30)
- **SKIN-22. Copy to every Ka0s addon (PG-01).** With another skin-adopting Ka0s addon loaded (for
  example LootHistory), **Copy to every Ka0s addon…** → its confirmation names this addon's brand;
  Yes → the other addon wears the same skin. With no other adopter loaded the button is disabled
  with its hint. Result: pass (owner-marked 2026-10-30)
- **SKIN-23. Stand-down under a skin (PG-02, PG-06).** Under a non-default skin, `/pgfe disable` →
  the panel hides; switch skin while disabled → no error, nothing shows; `/pgfe enable` → the panel
  comes back in the current skin. Result: pass (owner-marked 2026-10-30)
- **SKIN-24. The `euiSkin` migration (PG-06).** From a SavedVariables file saved before the run:
  with EllesmereUI loaded and the old *Use the EllesmereUI skin* left ticked, log in → `/pgfe get
  skin.source` is `eui` on every such profile; a profile that had it unticked → `ka0s`; without
  EllesmereUI loaded → `ka0s`. `/pgfe get euiSkin` names no setting. Result: pass (owner-marked 2026-10-30)
- **SKIN-25. EllesmereUI on (PG-06).** With EllesmereUI (and EllesmereUI Blizzard Skin) loaded, its
  third-party skinning on and *PremadeGroupsFilterExtension* ticked in its Third-Party Addons list →
  the Skin tab shows the four conditions met and **EllesmereUI** selectable; choosing it, then opening
  PGF on Dungeons → the panel in EllesmereUI's look, flush under PGF's dialog (which
  Premade Groups Filter - EllesmereUI Skin paints); folded, it is EllesmereUI's 25px bar. No accent
  ring, pixel mark or plus/minus glyphs (the old bridge's, retired). Result: pass (owner-marked 2026-10-30)
- **SKIN-26. EllesmereUI off (PG-06).** Untick *PremadeGroupsFilterExtension* in EllesmereUI's
  Third-Party Addons list (or turn off its third-party skinning, or disable EllesmereUI) and
  `/reload` → the Skin tab lists the failing condition with its fix, the EllesmereUI choice is not
  available, and the panel wears its Ka0s skin (SKIN-11's Ka0s look on Ka0s Default). Result: pass (owner-marked 2026-10-30)
- **SKIN-27. Back from EllesmereUI needs a reload (PG-06).** With EllesmereUI as the source and
  painted, pick **Ka0s skins** → a reload is offered; after it the Ka0s skin shows. A profile switch
  to a Ka0s-source profile prints one line asking for `/reload`. Result: pass (owner-marked 2026-10-30)
- **SKIN-28. Premade Groups Filter's own EllesmereUI skin (PG-06).** With EllesmereUI loaded, General
  → Skin ends, under the library's rows, with a line on Premade Groups Filter - EllesmereUI Skin:
  *loaded*; disabled in the AddOns list → *installed but disabled* with the fix; folder removed and the
  game restarted → *not installed* with a read-only box holding its CurseForge link (click selects it,
  Ctrl+C copies, typing puts it back). *Filters* ends at its note line either way. Without EllesmereUI
  loaded neither tab has such a line. Step path changed 2026-12-09 (settings rework D1: the line
  moved from *Filters* to *Skin*); the pass below was signed at the old place, and a re-check at the
  new place is owed. Result: pass (owner-marked 2026-12-10)
- **SKIN-29. Diagnostics (PG-06; the follow-ups' PG-01).** `/pgfe diagnostics` → the skin section
  shows the applied and stored choice, `drawsKey` (the library's answer: `ka0s` on Ka0s Default, the
  skin's key on another skin, `eui` while EllesmereUI paints the addon), `pendingReload`, the four
  EllesmereUI conditions, `ok`, `painted` and `refused`. Result: pass (owner-marked 2026-10-30)
- **SKIN-30. The minimap button (PG-01).** Under every skin, hover and right-click the minimap button
  → the button, its tooltip and menu look as before the run. Result: pass (owner-marked 2026-10-30)
- **SKIN-31. Degraded install (PG-01, PG-02; the follow-ups' PG-01).** As DEGRADED-1 (rename
  `libs/LibKa0s`, `/reload`) → no picker, no Lua error, and the attached panel works in PGF's
  template art with nothing painted (its border and background, Blizzard check boxes and arrows).
  Folded, the template's border is not cut to the strip (the metal header copies retired with the
  metal panel): record how it looks, it is not a failure. Restore the folder afterwards. Result: pass (owner-marked 2026-10-30)
- **SKIN-32. Other Ka0s addons unchanged.** With this addon on a non-default skin, open two other
  Ka0s addons' windows and settings pages → each wears its own choice, unchanged by this addon's.
  Result: pass (owner-marked 2026-10-30)
- **SKIN-33. The panel is a window under the Scope switches (the follow-ups' PG-01; decision D-01).**
  Under Obsidian with **Ignore settings panel** ticked (a new profile's default), open PGF on Dungeons
  → the attached panel still wears Obsidian: its edge, labels, readout and controls (the switch
  covers the settings pages only, SKIN-18). Untick and tick it again with the panel open → the panel
  does not change. Tick **Ignore fonts** → the panel's strings take the game's faces live, colors
  kept; untick → the skin's face back, no reload. Fail: the panel turning stock under *Ignore
  settings panel*, or a reload needed. Result: pass (owner-marked 2026-10-30)

The skin fonts and feedback run's checks (Ka0sAddonsCommonTasks `docs/2026-10-30-SKIN_FONTS_AND_FEEDBACK/`,
LibKa0s v1.82.0, item PG-01). Ka0s Default now draws Prototype where SKIN-11 says Oxanium, Obsidian
draws Expressway and WoW Forever Fira Sans Medium (titles SemiBold). The addon has no font setting of
its own (no size, color or flags row; the panel's strings follow the skin), so the From skin flag has
one place to show: the panel's text, outlined from the skin's Font outline.

- **SKIN-34. The Font outline setting (PG-01; ruling D-06).** `/pgfe config` → General → **Skin** →
  *Font and texture* shows **Font outline** under the two reset buttons, set to **HUD text only** on a
  new profile (the default since LibKa0s v1.83.0, D-10). Open PGF on Dungeons → no string on the
  attached panel is outlined (the panel is window text; the addon draws no HUD). Pick **All text** →
  every string (title, labels, readout, the copy label) takes the outline live; **Off** → it goes
  again; **All text** → back. `/reload` → the stored mode stands. `/pgfe set skin.outline thick` → refused, nothing changes. Switch to
  another profile → its own mode (HUD text only by default) applies; switch back → the first one's. Tick
  **Ignore fonts** → the dropdown grays out and the panel takes the game's faces. Fail: the outline
  not following the setting live, a mode lost on reload or a profile switch, or a Lua error.
  Result: Owner reported pass, 2026-10-31
- **SKIN-35. The panel's text and the Font outline (PG-01; ruling D-07, moved by PG-F01, D-10).** On a
  new profile under each of Ka0s Default, Obsidian and WoW Forever, open PGF on Dungeons → the panel's
  strings are not outlined (HUD text only). A profile that stored **All text** before LibKa0s v1.83.0
  keeps it: pick **All text**, `/reload` → the strings are outlined (the skin's *From skin* flag
  resolves to OUTLINE). The debug console (`/pgfe debug`) text is the monospace face, never outlined.
  Fail: an outlined panel string on a new profile, an unoutlined one under All text, a stored All text
  moved, an outlined console line, or a Lua error. Result: Owner reported pass, 2026-10-31
- **SKIN-36. The new faces (PG-01; rulings D-01, D-02; moved by PG-F01, D-01, D-06).** Ka0s Default →
  the panel draws Prototype; Obsidian → Expressway, its title the blue of its primary button; WoW
  Forever → Fira Sans Medium for the labels, Fira Sans SemiBold for the title; WoW Midnight → Segoe UI
  Semibold, title Segoe UI Bold; Azeroth → Open Sans Semibold, title Open Sans Bold; Ember → Emblem;
  High Contrast → Doris PP; Glass → Avant Garde; WoW Default → Friz Quadrata, visibly unlike Ka0s
  Default. No character on the panel draws as a box or a blank in any of the nine skins (the dungeon
  short names, the readout, the region names). Fail: a missing glyph, a face other than the one named,
  or a Lua error. Result: Owner reported pass, 2026-10-31
- **SKIN-37. The attached panel's width parity (PG-01; ruling D-08).** Open PGF on Dungeons and pick
  each of the nine skins in turn → the panel's labels, the dungeon rows, the readout and the copy
  label fit their places in every skin as they do in Ka0s Default, on the default Font outline and on All
  text: no label truncated, run into its control or wrapped where Ka0s Default's is not. Fail: any string clipped or overlapping
  in one skin and not in Ka0s Default. Result: Owner reported pass, 2026-10-31
- **SKIN-38. The collapse button: a chevron, on the band, in every skin (PG-02; ruling D-20,
  image-33/34, image-48..51).** Open PGF on Dungeons. Under each of the nine skins, and under
  EllesmereUI (source **EllesmereUI** with its four conditions met, after the reload): the button at
  the panel's top right is a small square box (20px) holding a chevron (12px), pointing **up** while
  the panel is expanded and **down** once folded, in the skin's arrow color (Ka0s Default gold).
  Never the words "up" or "down", never the rotated chat arrow. The box sits inside the title band,
  centered top to bottom on it, 4px in from its right end: not on the window edge, not overhanging
  the frame's right or top, not over the nine-slice border art under Glass or WoW Default, and the
  same size in every skin. Under EllesmereUI it sits on the 25px shell bar. Click it → the panel
  folds; click again → it unfolds; click the title band left of it → the same toggle; the button's
  own click still works at its left edge. Fail: text in the box, a chevron missing or pointing the
  wrong way, a box off the band or a different size in one skin, or a Lua error. Result: Owner reported pass, 2026-10-31
  Amended by AD-86-PGFE (LibKa0s#86): the box is retired. The toggle is one 18px mark with its 12px
  chevron and no box, 30px in from the band's right end, with the settings mark 6px in beside it; the
  rest of this check stands. SKIN-57 is the check for the new strip.

The font pickers and skin faces run's check (Ka0sAddonsCommonTasks
`docs/2026-10-31-FONT_PICKERS_AND_SKIN_FACES/`, LibKa0s v1.83.0, item PG-F01). This run also moved
SKIN-12, SKIN-20 and SKIN-34 to SKIN-37, and re-opened SKIN-12 and SKIN-20.

- **SKIN-39. The Skin tab's pickers preview (PG-F01, PG-F02; D-08).** Fully restart the client (new
  font files load only then). `/pgfe config` → General → **Skin** → *Font and texture*: open **Font**
  → the list starts with "Skin's default (X)", and every row is drawn in its own face, that first row
  too. Open **Texture** → every row shows its bar. Pick a font and a texture, then reset both → each
  reads "Skin's default" again and the panel is back. Fail: a row in the plain menu face, a missing
  swatch, the words "Skin's own", or a Lua error. Result: Owner reported pass, 2026-10-31

The findings remediation's check (Ka0sAddonsCommonTasks `docs/2026-10-31-FINDINGS_REMEDIATION/`, item
FX-PG-PERF). The collapse button is now anchored only when the title band moves, and its tint and the
EllesmereUI read took a shorter path; nothing should look different.

- **SKIN-40. The collapse button follows a live skin switch.** Open PGF's dialog on Dungeons with the
  panel showing. `/pgfe skin`, then pick skins with different title bands in turn (Glass, WoW Default,
  Ka0s Default) → after each pick the box stays centered on the band, its chevron takes the skin's arrow
  color, and the click band still ends at the box. Fold the panel and pick again → it refolds to the new
  band. With EllesmereUI painting the panel: switch the source to Ka0s skins → the box stays on the 25px
  shell bar until the reload the game asks for; turn EllesmereUI's third-party skinning off and press
  a filter checkbox → the same reload request appears. Fail: a box left on the old band, a stale chevron
  color, a missing reload request, or a Lua error. Result: owner reported pass (2026-12-25)
  Amended by AD-86-PGFE (LibKa0s#86): the box is retired. Read "the box" as the strip of two marks,
  collapse then settings (SKIN-57): after each pick both marks stay centered on the new band, the
  chevron and the gear take the skin's icon color, and the click band ends just short of the
  collapse mark. Under EllesmereUI both marks stay on the 25px shell bar until the reload. Fail: a mark
  left on the old band, a stale mark color, a missing reload request, or a Lua error.
- **SKIN-41. The panel's dropdowns are flat (PG-D1).** Open PGF's dialog on Dungeons with the panel
  showing, on Ka0s Default → Server regions, Playstyle, Composition and the Presets dropdown each draw
  a flat dark box with the skin's edge and one small gold triangle at the right end, the look of the
  dropdown in `/pgfe skin`: no gold button and no stock bevel. Each still opens its menu, its text reads
  up to the triangle and is not clipped, and its height matches Save beside it. The boxes keep no
  hover art now, as the skin picker's has none (this replaces APPLY-19's hover-art line). With
  `/pgfe skin` open, pick other skins in turn (Glass, Ember, WoW Default) → box and triangle take each
  skin's colors live. Tick *Ignore settings panel* → they stay skinned. With EllesmereUI painting the
  panel → one arrow only, EllesmereUI's. Fail: a gold button or bevel left, two arrows, a triangle on
  the wrong side or pointing the wrong way, a color that lags a pick, or a Lua error. Result: owner reported pass (2026-12-25)

- **SKIN-42. One media picker (M3-MEDIA; the owner's ruling of 2026-11-01).** This addon has no border
  row: its panel's media rows are the Skin tab's Font and Texture, so they stand in here. Fully restart
  the client with another addon that carries AceGUI-3.0-SharedMediaWidgets enabled, if you have one.
  Pick a non-default skin. `/pgfe config` -> General -> **Skin** -> *Font and texture*: open **Font**,
  then **Texture** -> each closed row and its pull-out wear the skin's colors and edge, with every row
  in its own face or beside its swatch, and none is a stock SharedMedia list. Pick an entry in each ->
  the first click selects and closes, and the row reads it. Reset both. Fail: a stock pull-out, a
  blank row on the first open, or a Lua error. Result: owner reported pass (2026-12-25)

- **SKIN-43. The panel's menus are the Ka0s menu (cause A2).** Open PGF on Dungeons. Open Server
  regions, Playstyle, Composition and Presets under Ka0s Default, then under Ember and Glass → each
  menu is the flat Ka0s menu in the skin's fill, edge, hover and text, never Blizzard's; ticked rows
  carry the Ka0s tick and the selected color, in the skin's body face. A tick keeps a multi-select
  open and the button's summary updates behind it. Hover a multi-select row → its tooltip, in the
  skin's tooltip colors; the divider under *Any* is the skin's. With no presets, Presets lists one row, *No
  presets saved*, and picking it changes nothing. Save a preset, then reopen → it is
  listed; pick it → the options load and the button reads its name. Save one with a 32-letter name
  and pick it → the button holds one line, cut short before the arrow, never wrapped. Open a menu,
  then collapse the panel by its band, or press Escape on PGF's dialog → the menu closes with it. With
  EllesmereUI
  painting the panel → one arrow on each dropdown, and the menu in EllesmereUI's derived colors. Fail:
  a Blizzard menu, a menu left floating, a wrapped button label, a selection that does not reach the
  filters, or a Lua error.
  Result: Passed (owner, 2026-11-02)
- **SKIN-44. The tooltip and input roles (cause L8).** Under Ka0s Default, hover any option → the
  name is white over a gold body, as before. Under Ember → name and body change with the skin. On
  Ka0s Default the level box with Smart off, the copy box and the *Copy into search box* label read
  the same 0.9 gray as the Age box and the other labels (they were white). Under Ember the same three
  match their neighbors. Fail: a box brighter than the Age box beside it, or a Lua error. Result: Passed (owner, 2026-11-02)
- **SKIN-45. The library's marks and the degraded install (cause L6, v1.85.0's icons line).** Scope
  cleared, walk the settings pages → the marks the library draws beside skinned controls show, none
  blank, under every skin. The minimap button's tooltip words follow the skin (L1). Fail: a blank
  square where a mark should be, which is how a name missing from `LibKa0s icons:` shows. Result: Passed (owner, 2026-11-02)
- **SKIN-46. The unknown realm's tag (the typed-value gate).** On a listing whose leader's realm the map
  does not know, the row leads with a gray `?`. Under Ka0s Default it is the same gray as before; under
  Ember the next repaint of the list draws it in the skin's disabled color. Fail: a `?` that stays
  `9d9d9d` under another skin, or a Lua error. Result: Passed (owner, 2026-11-02)

- **SKIN-47. The library paints the panel's dropdowns alone (SF-PG-1, LibKa0s #71).** The addon passes no
  `opts.stock` and keeps no `dd.arrow` of its own for the stock dropdown template; the library's flat
  dropdown is the only paint. Repeat SKIN-41 on Ka0s Default and Ember → the same flat box and one triangle.
  Fail: a gold button, two arrows, or a Lua error. Result: Passed (owner, 2026-11-02)
- **SKIN-48. A stored pick of the deleted Friz lands on Ka0s Ubuntu (R3-FRIZ, schema 3).** Before updating,
  set the Skin tab's **Font** to *Ka0s Friz Quadrata TT* in two profiles and log out. Update and fully
  restart the client (a new font file) → the filter panel draws in Ubuntu and the Font row reads *Ka0s
  Ubuntu*; switch to the other profile → the same. Fail: the game's default face, or the row still naming
  Ka0s Friz Quadrata TT. Result: owner reported pass (2026-12-25)

- **SKIN-49. The skin list closes on an outside press (R5-RV, LibKa0s R5-L4).** `/pgfe skin` → open the skin
  list. Press the picker window's body → the list closes. Open it again and press the game world → it closes.
  Open it again and press the **Font** dropdown → the list closes and the Font list opens. Repeat from
  `/pgfe config` → General → **Skin**. Escape still closes the window. Fail: a list that stays open after a
  press outside it, a Font press that needs a second click, or a Lua error. Result: owner reported pass (2026-12-25)

- **SKIN-50. The title and the collapse arrow share the band's middle (R5-PG1, images 42 and 43).** Open PGF
  on Dungeons. Under each of the nine skins in turn, Ember and High Contrast first (their title faces are
  the furthest off their own line box, so they show a face-level offset if there is one), then Ka0s
  Default, Obsidian, Azeroth, Glass, WoW Default, WoW Midnight and WoW Forever → the title's letters
  (ignore the descenders of "p" and "G") and the arrow's chevron are centered on the same line, the
  middle of the header band, within 1 px. Collapse and
  expand → the same. With EllesmereUI painting the panel → both on the middle of EllesmereUI's bar.
  `/dump PremadeGroupsFilterExtensionPanel.TitleContainer.TitleText:GetPoint(1)` → `CENTER`, a frame, `CENTER`,
  0, 0. Fail: the title visibly above or below the arrow in any skin, or a Lua error. Result: owner reported pass (2026-12-25)
- **SKIN-51. Collapsed, the panel is only the header band and its edges (R5-PG2, images 59 to 61).** Open
  PGF on Dungeons and collapse the panel. Under each of the nine skins in turn, Ka0s Default, Ember and WoW
  Midnight first (the owner's images), then Obsidian, Azeroth, Glass, High Contrast, WoW Default and WoW
  Forever → the bottom border is the panel's last line: no strip of black, body or band color shows
  below it, and the band fills the space between the top and bottom borders. Expand and collapse again →
  the same. With EllesmereUI painting the panel → the collapsed panel is EllesmereUI's 25px bar, nothing
  below it. `/dump PremadeGroupsFilterExtensionPanel:GetHeight()` collapsed under Ka0s Default → 32.
  Fail: any strip below the bottom border in any skin, or a Lua error. Result: owner reported pass (2026-12-25)

- **SKIN-52. The re-vendored picker, every close route (R6-RV, LibKa0s OptionsSkinPicker minor 11).** With
  PGF's dialog closed, `/pgfe skin` → the picker shows in front, with an eye and a settings gear, and the
  attached panel shows alone in test mode behind it. Pick another skin, then close the picker by each
  route in turn, reopening it with `/pgfe skin` each time: the close control, Escape, the gear (it opens
  General on its **Skin** tab), and **Apply** last. After each close but Apply → the stored skin is worn
  again (`/pgfe get skin.skin` unchanged); after Apply → the pick is stored; after every close the panel
  is gone and test mode is off. Repeat with PGF open on Dungeons → the same, and the attached panel
  previews the pick under PGF while the picker is up. Fail: a close that leaves the pick worn but
  unstored, or the panel up after a close, or a Lua error. Expectation changed 2026-11-04 (R7-PG: the
  eye and the test mode). Result: Passed (owner, 2026-11-04)
- **SKIN-53. The preview mode is test (R7-PG; R6-PV's no-preview case retired).** PGFE's mode is *test*.
  With PGF's dialog closed and test mode off, `/pgfe skin` → the picker shows with a lit eye, the
  attached panel shows alone in the middle of the screen in test mode (Apply and Clear grayed), behind the
  picker, which stays in front, and PGF's dialog stays closed. Hover a skin → the panel previews it. Close it by the close control → the panel
  is gone and `/pgfe` → Master controls shows *Test mode* unticked. Open PGF on Dungeons, then `/pgfe
  skin` → the eye is dimmed, nothing opens or moves (the panel is already shown, docked), and closing
  leaves PGF's dialog and the panel open, test mode off. Fail: no eye, the panel left up after the close,
  a mode turned on over the open dialog, or a Lua error. Expectation changed 2026-11-04 (R7-PG). Result: Passed (owner, 2026-11-04)
- **SKIN-54. The eye toggles test mode, and a mode you turned on stays (R7-PG).** With PGF's dialog
  closed, `/pgfe skin` → the panel shows alone. Click the eye → its tooltip changes and the panel goes
  away; click it again → the panel is back. Close the picker → the panel is gone (the picker found the
  mode off). Then `/pgfe test` first, and `/pgfe skin` → the eye is lit and nothing else moves; close the
  picker → the panel stays up in test mode until `/pgfe test` turns it off. Fail: the eye doing nothing,
  a close that turns off a mode you turned on yourself, or a Lua error. Result: Passed (owner, 2026-11-04)
- **SKIN-55. The collapse button's tooltip and colors (SR-PGFE; rulings 2 to 4 of smoke round 1).**
  Open PGF's dialog on Dungeons with the panel showing, under Ka0s Default. Hover the collapse button at
  the panel's top right → a one-line tooltip, *Collapse*, opens centered **above** the button (below it
  only when the panel sits against the top of the screen), in the skin's tooltip title color, and goes
  on leave. Click it, then hover the expand button → *Expand*, the same way. At rest the chevron is the
  skin's gray icon color (no longer gold); under the pointer the button keeps its highlight and the
  chevron turns the skin's link color (orange under Ka0s Default). `/pgfe skin`, pick Obsidian and one
  other skin → the same in each skin's own colors. Fail: no tooltip, a tooltip at the pointer or below
  the button with room above, a chevron that does not change color on hover, or a Lua error. SKIN-40's
  "the skin's arrow color" now reads "the skin's icon color". Result: owner reported pass (2026-12-25)
  Amended by AD-86-PGFE: the toggle is one mark whose chevron and tooltip follow the state, with no
  button highlight of its own; the settings mark beside it follows the same tooltip and color rule
  (SKIN-57).
- **SKIN-57. The title-bar marks: collapse · settings, on one strip (AD-86-PGFE, LibKa0s#86).** Open
  PGF's dialog on Dungeons with the panel showing, under Ka0s Default. At the panel's top right, left to
  right: the collapse chevron, then a gear (the settings mark), and no close X. Both are the same small
  size (no box behind them), on the title band's middle, the gear about 6px in from the band's right
  end and the chevron 6px left of the gear, the same pitch as the gear and X on the debug console
  (`/pgfe debug`). Hover the gear → *Open settings*, one line centered above it, in the skin's tooltip
  title color; at rest it is the skin's gray icon color and under the pointer the link color (orange
  under Ka0s Default), as the chevron. Click the chevron → the panel folds and the chevron points
  down, its tooltip *Expand*; click again → it unfolds, *Collapse*; click the title left of the
  chevron → the same toggle, and the gear keeps its own click. Click the gear → PGF's dialog and the
  panel close and this addon's settings open in front, unobscured. `/pgfe test` with PGF's dialog
  closed → the panel alone shows the same two marks; click the gear → the settings window opens over
  the panel. `/pgfe skin`, pick Obsidian, Glass and WoW Default → in each the marks stay on the band,
  in that skin's own colors, and the click band ends at the chevron. With EllesmereUI painting the
  panel → both marks on its 25px shell bar. Degraded (DEGRADED-1's rename): the chevron is a `-` that
  turns `+` when folded, no gear, and its tooltip still opens above it. Fail: a mark missing or out of
  order, a close X, a box behind a mark, settings opening behind PGF's dialog, a tooltip at the pointer
  or below the mark with room above, or a Lua error. Result: owner reported pass (2026-12-25)
- **SKIN-58. A dropdown's selected entry always stands apart (FB2-PGFE-01; LibKa0s v1.113.0, skinning-§4
  *A selected entry reads apart*, standard v2.120.0).** `/reload` → no Lua error naming a file under
  `libs/LibKa0s/`. Open PGF's dialog on Dungeons with the panel showing, save two presets and pick one.
  Under Ka0s Default open the Presets dropdown → the selected preset's name is gold and the other is the
  menu's plain text color. Tick one Playstyle entry and open its dropdown → the ticked entry is gold
  beside its tick, the unticked ones plain. `/pgfe skin`, pick Azeroth → both menus again show the
  selection in gold, now clearly apart from the parchment text (it used to read like every other row);
  pick Obsidian, Glass and WoW Forever → the selection is still Ka0s Default's gold, not the skin's own
  accent (WoW Forever's tan was the owner's failing case), and plainly differs from the other rows.
  The selection is gold in every skin (amended 2026-11-24 for the owner's ruling on round 2,
  FB2-PGFE-02, LibKa0s v1.113.0 re-cut). Pick Ka0s Default back. **Fail:** a selected entry the same color as the rows
  around it in any skin, a selection that shows only by its tick, or a Lua error.
  Result: owner reported pass (2026-12-25)
- **SKIN-59. The collapse chevron swaps through the mark's own art (RV124A-PGFE, LibKa0s v1.124.0,
  WidgetsHeader 3).** Open PGF's dialog on Dungeons with the panel showing, expanded, under Ka0s
  Default. The collapse mark is a chevron pointing up, the same size and place as in SKIN-57. Click it
  → the panel folds and the chevron points down, its tooltip *Expand*; click again → it points up,
  *Collapse*; click the title band left of the chevron → the same toggle. Each time the chevron keeps
  its size, stays centered on the band and takes the rest and hover colors SKIN-57 names (gray at
  rest, orange under the pointer). `/pgfe skin`, pick Obsidian and Glass, and fold and unfold in each
  → the same. `/reload` while folded → the panel comes back folded with the chevron pointing down.
  Fail: a chevron pointing the wrong way for the panel's state, a chevron that changes size or shifts
  off center when it flips, a blank mark, or a Lua error. Result: owner reported pass (2026-12-25)
- **SKIN-60. Under EllesmereUI the panel's checkboxes wear EllesmereUI's border on the box (RV-PGFE,
  LibKa0s v1.132.0, SkinEUI 5).** With EllesmereUI and its Blizzard Skin installed, `/pgfe skin`, pick
  EllesmereUI, `/reload`, and open PGF's dialog on Dungeons with the panel showing. Each checkbox on the
  panel (*Enable the extension's filters* and each filter row's box) shows EllesmereUI's border around the box itself,
  inset from the button's edge. Hovering a box changes nothing: the panel passes EllesmereUI no
  `hover` wash, as Premade Groups Filter's own skinned dialog does not (PGFE-REV). Fail: the border
  drawn on the button's outer edge, or a Lua error. Result: pass (owner-marked 2026-12-16)
- **SKIN-61. Beside Premade Groups Filter's EllesmereUI skin the panel's checkboxes match the dialog's
  (PGFE-28, GitHub #28).** With EllesmereUI, its Blizzard Skin and Premade Groups Filter - EllesmereUI
  Skin all enabled, `/pgfe skin`, pick EllesmereUI, `/reload`, and open PGF's dialog on Dungeons with
  the panel showing. Run `/pgfe diagnostics` and confirm the skin section says `EllesmereUI ok=true painted=true`. Then, side by
  side with a checkbox in PGF's dialog above: each checked box on the panel (*Enable the extension's
  filters* and the filter rows) shows a thin ring in your EllesmereUI accent color around the box and a
  solid accent-colored square in its middle, the same size and color as the dialog's; an unchecked box
  shows neither, only EllesmereUI's gray border. Tick and untick a few boxes → the ring and square come
  and go with the tick. In EllesmereUI's options change the accent color → the panel's rings and
  squares take the new color at once (or at the next open of the dialog), matching the dialog's. Take
  a side-by-side screenshot for the issue. Close the Group Finder, `/pgfe test` → the panel alone
  shows the same rings and squares on its checked boxes, centered in each box, and none on an
  unchecked one; `/pgfe test` again to end it (TS-6 of `docs/test-sim/2026-12-14/`). Then disable Premade Groups Filter - EllesmereUI Skin,
  `/reload` → the panel's boxes are EllesmereUI's own (tinted check glyph, no ring). Fail: a ring or
  square that differs from the dialog's in size, color or position, a ring shown on an unchecked box,
  the old check glyph still drawn on a checked box beside the skin, a ring with the skin disabled, or
  a Lua error. Result: pass (owner-marked 2026-12-16)
- **SKIN-62. The panel's dropdowns draw the Ka0s chevron (PGE-56).** Open PGF's dialog on Dungeons with
  the panel showing, on Ka0s Default → Server regions, Playstyle, Composition and Presets each show one
  small chevron pointing down at the right end, the same shape as the collapse mark's when the panel is
  folded and as the dropdowns in `/pgfe skin`. It replaces the filled triangle SKIN-41 and SKIN-47
  describe. Each chevron is centered on its row, clear of the edge, and no text runs under it. In
  `/pgfe skin` pick Ember, then Glass → the chevrons take each skin's color at once. With EllesmereUI
  painting the panel → one arrow only, EllesmereUI's. Fail: a sideways, blurred or missing chevron, two
  arrows, text under a chevron, or a Lua error. Result:
- **SKIN-56. A new profile wears the client's default skin (AD-DS-PGFE, skinning-§2).** Settings →
  Profiles: create a new profile and switch to it → the first-run skin picker shows with Ka0s Default
  selected, and `/pgfe get skin.skin` prints `ka0s`. Switch back to your own profile → its stored skin
  is worn unchanged (a stored choice is never rewritten). Nothing on screen differs from before on
  Retail: the default now comes from the library's `Skin:DefaultSkin()` rather than a literal. Fail: a
  new profile on another skin, a stored skin moved, or a Lua error. Result: owner reported pass (2026-12-25)

## Frame layering

The panel takes PGF's dialog strata by reading it, and a PGFE StaticPopup shown while the panel is
visible is lifted one strata above it, then put back on hide (`core/Constants.lua`,
`core/Popup.lua`; item 030 of the 2026-10-24 run). Headless stand-ins: the `layers:` cases.

- **LAYER-1. The panel layers with PGF's dialog.** Open PGF on Dungeons, on Ka0s Default.
  `/dump PremadeGroupsFilterExtensionPanel:GetFrameStrata(), PremadeGroupsFilterDialog:GetFrameStrata()`
  → the same value twice (FULLSCREEN today). `/dump PremadeGroupsFilterExtensionPanel:GetFrameLevel() - PremadeGroupsFilterDialog:GetFrameLevel()`
  → 5. The panel's title strip draws over PGF's bottom border, never under it, on several
  opens and with the panel collapsed. **Failure looks like:** PGF's border across the panel's title
  strip, or two different strata. Result: pass (owner-marked 2026-10-30)
  The metal-panel version passed, owner-marked 2026-10-24; expectation changed 2026-10-30 (the panel is
  the one skinned frame, the metal panel retired, still named `PremadeGroupsFilterExtensionPanel`),
  re-check owed.
- **LAYER-2. Preset popups over the panel.** Move PGF's dialog (PGF's *dialogMovable*) so it sits at
  the top center of the screen, under where StaticPopup1 opens. *Save as* → the popup draws over
  PGF's dialog and the panel, its edit box visible and typing into it works; Save. Select the new
  preset, *Delete* → the confirm draws over them too; No. Then, with the Group Finder closed, trigger
  any Blizzard popup (for example `/pgfe resetall`, then No) and `/dump StaticPopup1:GetFrameStrata()`
  → DIALOG: the lift did not stick to the shared frame. **Failure looks like:** a popup under the
  panel, or StaticPopup1 left at FULLSCREEN_DIALOG after the panel's popup closed. Result: pass (owner-marked 2026-10-24)
- **LAYER-3. Reset and reload prompts.** With PGF open on Dungeons, `/pgfe resetall` from chat → the
  confirm draws over the panel; No. Close the Group Finder, `/pgfe config` → General → *Reset all
  settings* → the confirm draws over the Settings window as before; No. With EllesmereUI's skin
  applied, untick *Use the EllesmereUI skin* while the Group Finder is open → the reload prompt is
  over the panel; *Later*. **Failure looks like:** any of the three under PGF's dialog or the panel,
  or a Lua error on show or hide. Result: pass (owner-marked 2026-10-24)

## Non-English client

The headless mock is enUS, so a path keyed off a localized string passes there whether it is right
or wrong. These are the addon's locale seams.

- **LOC-1. Realm names on a deDE/frFR client.** Leader names carry the realm as the client
  shows it, and the region lookup normalizes that string (lowercase, spaces and punctuation removed)
  against the realm map. On a deDE client, EU portal, regions on with GER only, Apply → the listed
  leaders are on German realms. **Failure looks like:** an empty result list, or leaders from
  English realms only, because a localized realm spelling (an umlaut or accent, `Aman'Thul` vs a
  translated name) did not normalize to the map's key. Headless stand-ins: the `regions:` cases for
  apostrophes, accents and the no-suffix leader. Signed off on English only if the leader names on
  that client are byte-identical to the enUS ones (check one German realm with `/pgfe debug on`).
  Result: pass (owner-marked 2026-10-10)
- **LOC-2. Dungeon names on a deDE/frFR client.** The panel's readout uses PGF's
  locale-independent keyword for each dungeon (by map id) and falls back to the localized name's
  initials only for an unknown map. On a deDE client the readout shows the same short names as on
  enUS (AOF, DON, …). **Failure looks like:** initials of German dungeon names in the readout, or a
  stray `%s`/`%d` in any panel line. Headless stand-in: the `season:` short-name cases. Sufficient on
  English for the format check; the keyword path needs the client. Result: pass (owner-marked 2026-10-10)

## Pending sign-off

On 2026-10-30 the owner reported that every check of the skinning rollout (Ka0sAddonsCommonTasks
`docs/2026-10-29-SKINNING_ROLLOUT/`), the skin overrides and picker and the skin library follow-ups
(`docs/2026-10-30-SKIN_LIBRARY_FOLLOWUPS/`, LibKa0s v1.81.0) passed: SKIN-11 to SKIN-33, with APPLY-14,
APPLY-22 and LAYER-1 re-checked, each recorded on its `Result:` line as `pass (owner-marked 2026-10-30)`.
PANEL-2 and PANEL-4's *EllesmereUI skin* bullets and LAYER-3's reload-prompt step are superseded by the
retired bridge (see *EllesmereUI skin*); their other steps stand.

Before those runs none was owed. On 2026-10-10 the owner marked every check in this file as passed, recorded on its
`Result:` line as `pass (owner-marked 2026-10-10)`; a check that already carried a dated owner pass
keeps it. On 2026-10-24 the owner reported that every check of the keybindings, settings layout and
frame layering run passed (LAYER-1..3 and PANEL-4, with PANEL-4's re-check of PANEL-2, APPLY-21,
APPLY-24, APPLY-26 and SKIN-10), recorded on each `Result:` line as `pass (owner-marked 2026-10-24)`.
A check added or rewritten after that date is listed here until its `Result:` line records a pass.

On 2026-10-31 the owner reported that every check of the skin fonts and feedback run
(`docs/2026-10-30-SKIN_FONTS_AND_FEEDBACK/`, LibKa0s v1.82.0) and the font pickers and skin faces run
(`docs/2026-10-31-FONT_PICKERS_AND_SKIN_FACES/`, LibKa0s v1.83.0) passed: SLASH-4, SKIN-12, SKIN-20
and SKIN-34 to SKIN-39, each recorded on its `Result:` line.

Owed from the findings remediation (`docs/2026-10-31-FINDINGS_REMEDIATION/`): SKIN-40, SKIN-41, SKIN-42, PANEL-5.

Owed from the full skinning run (Ka0sAddonsCommonTasks `docs/2026-11-01-FULL_SKINNING/`, LibKa0s v1.85.0): SKIN-43, SKIN-44, SKIN-45, SKIN-46, SKIN-47, and APPLY-17, APPLY-19 and SKIN-17, whose expected results changed with it.

Owed from the owner's third smoke round (Ka0sAddonsCommonTasks `docs/2026-11-02-SMOKE_ROUND3/`, R3-FRIZ): SKIN-48.

On 2026-11-02 the owner reported that every check on the smoke lists of the full skinning run and its smoke feedback batch (Ka0sAddonsCommonTasks `docs/2026-11-01-FULL_SKINNING/` and `docs/2026-11-01-SMOKE_FEEDBACK/`) passed, apart from DpsRace's clock font, the skinned look of the AceGUI Dropdown and the Ka0sMedia_Font and Ka0sMedia_Statusbar pickers, FadeNineSlice and IconBorder (`docs/2026-11-02-SMOKE_ROUND3/`, R3-SMOKE). Passed, recorded on each `Result:` line as `Passed (owner, 2026-11-02)`: APPLY-17, APPLY-19, SKIN-17, SKIN-43, SKIN-44, SKIN-45, SKIN-46 and SKIN-47.

Owed from the owner's fifth smoke round (Ka0sAddonsCommonTasks `docs/2026-11-03-SMOKE_ROUND5/`): SKIN-49, SKIN-50, SKIN-51.

Owed from the owner's sixth smoke round (Ka0sAddonsCommonTasks `docs/2026-11-03-SMOKE_ROUND6/`): PANEL-6 (SKIN-52 and SKIN-53, rewritten in the seventh round, passed 2026-11-04).

On 2026-11-04 the owner reported that every check of the seventh smoke round (Ka0sAddonsCommonTasks `docs/2026-11-04-SMOKE_ROUND7/`, R7-SMOKE, rows PG-1 to PG-12) passed: TEST-1, TEST-2, TEST-3, TEST-4, TEST-5 (R7-PG2), SKIN-52, SKIN-53 and SKIN-54, recorded on each `Result:` line as `Passed (owner, 2026-11-04)`.

Owed from smoke round 1 of the LibKa0s #75+ run (Ka0sAddonsCommonTasks `docs/2026-11-16-LIBKA0S_ISSUES_75_PLUS/`, SR-PGFE): SKIN-55.

Owed from the LibKa0s v1.105.0 adoption run (Ka0sAddonsCommonTasks `docs/2026-11-17-LIBKA0S_V1_105_ADOPTION/`, AD-DS-PGFE): SKIN-56; from its wave B (AD-86-PGFE): SKIN-57, with SKIN-38, SKIN-40 and SKIN-55 re-checked as amended; and from its wave C (AD-92-PGFE): APPLY-27, with APPLY-19 re-checked as amended.

Still owed from the seventh smoke round (no round-7 row covered them): PANEL-6 as rewritten for the Test mode box, and SKIN-13's re-check.

Owed from the feedback batch (Ka0sAddonsCommonTasks `docs/2026-11-24-FEEDBACK_BATCH/`, FB-PGFE-01, LibKa0s v1.112.0, 2026-11-24): DIAG-4, new.

Owed from round 2 of the feedback batch (Ka0sAddonsCommonTasks `docs/2026-11-24-FEEDBACK_BATCH/R2_SMOKE_FEEDBACK.md`, FB2-PGFE-01, LibKa0s v1.113.0, 2026-11-24): SKIN-58, new. No sim check: this addon runs no sim mode.

Owed from the LibKa0s v1.124.0 re-vendor run (Ka0sAddonsCommonTasks `docs/2026-12-01-REVENDOR_LIBKA0S_V1_124/`, RV124A-PGFE, 2026-12-01): APPLY-28 and SKIN-59, new.

Owed from the collection sweep (Ka0sAddonsCommonTasks `docs/2026-12-08-COLLECTION_SWEEP/`, 2026-12-08): TEST-6 (PGE-41), COMBAT-3 (PGE-44) and APPLY-29 (PGE-50), new; APPLY-6 re-checked as amended (PGE-50). From its LibKa0s v1.129.0 re-vendor (RV-PremadeGroupsFilterExtension): APPLY-30 and PANEL-7, new.

Owed from the test and sim mode re-look (`docs/test-sim/2026-12-09/`, 2026-12-09): TEST-7 (TS-1) and APPLY-31 (TS-2), new; TEST-1 and TEST-5 re-checked as amended for the test strip (TS-1), their 2026-11-04 passes cleared.

Owed from the LibKa0s v1.130.0 re-vendor (`docs/revendor/2026-12-09-v1.130.0/`, 2026-12-09): COMBAT-4, new.

Owed from the LibKa0s v1.132.0 re-vendor (`docs/revendor/2026-12-13-v1.132.0/`, RV-PGFE of Ka0sAddonsCommonTasks `docs/2026-12-13-ISSUE_BATCH/`, 2026-12-13): TEST-8, APPLY-32 and SKIN-60, new.

Owed from the 2026-12-13 issue batch (Ka0sAddonsCommonTasks `docs/2026-12-13-ISSUE_BATCH/`, PGFE-28, GitHub #28): SKIN-61, new. From its PGFE-27 (GitHub #27): APPLY-33, new. From its PGFE-3 (GitHub #3): BLOCK-1 to BLOCK-7, new.

Owed from the LibKa0s v1.133.0 re-vendor (`docs/revendor/2026-12-14-v1.133.0/`, RV133-PGFE of Ka0sAddonsCommonTasks `docs/2026-12-13-ISSUE_BATCH/M6_MINIMIZE_ROLLOUT.md`, 2026-12-14): DIAG-5, new.

Owed from the test and sim mode re-look of the 2026-12-13 batch features (`docs/test-sim/2026-12-14/`, 2026-12-14): BLOCK-8 (TS-1) and BLOCK-9 (TS-2), new; BLOCK-4 re-checked as amended for the preview (TS-1); BLOCK-5 with its accented-name step (TS-4); TEST-9 (TS-5), new; SKIN-61 with its panel-alone step (TS-6).

Owed from the fade and folded marker run (Ka0sAddonsCommonTasks `docs/2026-12-15-FADE_AND_FOLDED_MARKER/`, FF-2, LibKa0s v1.134.0, 2026-12-15): FADE-1 to FADE-9, new. No folded-marker check: the panel keeps its own folded word (FF-3 does not apply).

Owed from the test and sim mode re-look of the fade (`docs/test-sim/2026-12-16/`, 2026-12-16): FADE-10 (TS-1 to TS-4), new.

Owed from the window titles ruling (Ka0sAddonsCommonTasks `docs/2026-12-18-WINDOW_TITLES/`, WT-PGFE, 2026-12-18): DIAG-6, new; APPLY-22 and TEST-7 re-read for the bare-name title.

Owed from the perf, loads and windows rollout (Ka0sAddonsCommonTasks `docs/2026-12-19-PERF_LOADS_WINDOWS/`, PL-R-PremadeGroupsFilterExtension, 2026-12-20): BLOCK-10, BLOCK-11 and DIAG-7, new; BLOCK-4 and BLOCK-9 re-checked for the list's ten-line window (it now scrolls inside its own box rather than with the page); BLOCK-3 and DIAG-2 re-read (a short report and the diagnostics report land as before).

Owed from the Item Search redesign and LibKa0s #140+ run (Ka0sAddonsCommonTasks `docs/2026-12-21-IS_REDESIGN_LK140/`, IR-R-PremadeGroupsFilterExtension, LibKa0s v1.138.0, 2026-12-22): PANEL-9 and DIAG-8, new. No icon-crop check: the addon draws no game icon art (`docs/ARCHITECTURE.md`, skinning-§11).

Owed from the LibKa0s v1.148.0 re-vendor (`docs/revendor/2026-12-28-v1.148.0/`, RV-PG of Ka0sAddonsCommonTasks `docs/2026-12-28-ISSUE_BATCH/`, 2026-12-28): FADE-11 (Tool window scale) and FADE-12 (a composed row's default sentence), new.

Owed from the LibKa0s v1.149.0 re-vendor (`docs/revendor/2026-12-29-v1.149.0/`, R2-PG of Ka0sAddonsCommonTasks `docs/2026-12-29-ISSUE_BATCH_2/`, 2026-12-29): FADE-13 (the windows Tool window scale's tooltip names), new.

Owed from the save box run (Ka0sAddonsCommonTasks `docs/2026-12-31-SAVE_BOXES/`, SB-PGFE-01 and SB-PGFE-02, `docs/revendor/2026-12-31-v1.151.0/`, 2026-12-31): BLOCK-12 and BLOCK-13, new. No check of the library's own text rows: this addon draws none.

Owed from the settings review (`docs/settings/2026-12-30/`, 2026-12-31): PANEL-10 (D-2), APPLY-34 (D-3), PANEL-11 (D-4) and BLOCK-14 (D-5), new.

Owed from the debug coverage check (`docs/debug-coverage/2026-12-30/`, 2026-12-31): DIAG-9 (DC-2 to DC-5), DIAG-10 (DC-10) and BLOCK-15 (DC-7), new.
