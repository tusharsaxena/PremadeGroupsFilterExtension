# Settings review 2026-12-30: findings

## Coverage now

33 elements and knobs, on Retail. Every filter is on the panel, and every switch, color, fade and look has a row or a skin
token. What nothing reaches is a rule or a piece of layout, and none of it is written down as fixed (SC-1).

This is the addon's first bundle that covers coverage, so these are coverage items and not violations
(options-ui-§25, *Commencement*).

## Missing (SC)

- **SC-1** (P3). **No fixed-by-design register.** `docs/settings-panel.md` has no `## Fixed by design` section, which
  options-ui-§27 asks of every addon. The elements and rules marked with a dash in `01_INVENTORY.md` have no recorded
  reason. `03_PROPOSAL.md` drafts fifteen rows. None is worth a setting today: most follow Premade Groups Filter's
  window or the game's own rules, and no player has asked for one.

## Misplaced (SL)

None. Every row is on the tab that names what it changes, the fixed tabs are in order, and no tab is over a ceiling.

## Badly worded (SR)

### General > Master controls

- **SR-1.** *Enable Ka0s Premade Groups Filter Extension* (`enabled`, `settings/Panel.lua:56`) is 43 characters, over the
  40 of options-ui-§35. The library writes "Enable" and the addon supplies its name, here the full brand. Fix: supply the
  short name the panel's title already uses, so the row reads *Enable Premade Groups Filter Extension*, 38 characters.
  Several other Ka0s addons leave the brand out here, for example *Enable Bank Ledger*.

### General > Filters

- **SR-2.** *Use the extension's filters* (`filtersActive`, `locales/enUS.lua:149`) is a *Use <feature>* name, which the
  glossary lists under *Not* for a switch that turns a feature on. Rule: options-ui-§33 (Enable), anti-pattern #147.
- **SR-3.** Its tooltip (`locales/enUS.lua:150`) is **wrong about the dungeon checkboxes.** It says they "are left as they
  are" when the filters go off. Since 2026-12-08, turning the filters off while the Dungeons panel is open runs Clear, and
  Clear puts them back the way they were before Apply (`modules/Apply.lua:102`). Rule: options-ui-§32 (side effects).
- **SR-4.** The same tooltip has no *Default: on.* sentence, and it says "Settings (General > Filters)". The Blocked Leaders
  page has a *General* tab too, so the place has to read "the General page > Filters". Rules: options-ui-§32,
  options-ui-§21 (*Location strings*).

### General > Region tags

- **SR-5.** *Show region tags in the Group Finder* (`showRegionTags`, `locales/enUS.lua:153`) has no default sentence. Rule:
  options-ui-§32.

### Blocked Leaders > General

- **SR-6.** *Hide blocked leaders* (`hideBlockedLeaders`, `locales/enUS.lua:100`) has no default sentence, and does not say
  that blocked leaders' groups show while the extension's filters are off, because the block that hides them is then out
  of Premade Groups Filter. Rules: options-ui-§32, options-ui-§21 (*Dependent rows*). The row should not gray with that
  switch: a player who typed `not pgfe_blocked` for another category still uses it.
- **SR-7.** The page's **Defaults** tooltip (`settings/Blocklist.lua:308`) does not follow the glossary's sentence, and does
  not say it is this profile that changes. Rule: options-ui-§33 (Reset to defaults).

### Checks with no hit

- **Tooltips.** Every drawn row has one. The twelve color swatches may leave the default out, because the swatch shows it
  (options-ui-§32).
- **Dependent rows.** The two fade sliders gray with the fade. The region colors name their switch.
- **Label length, density, names, order.** One label over (SR-1), nothing else.
- **Live and safe.** Every row writes through the one seam and refreshes the page in place. Combat is the library's lock.
- **Reset.** One act and one wording for *Reset all settings*, **Defaults** and `/pgfe resetall`.

## Upstream items

Both are in words the library writes for every addon, and another addon's review of today already asks about each. They
are not asked again here.

- **U-1.** The *Skin* tab's rows do not say their defaults (KickCD's bundle, its U-1).
- **U-2.** *Minimap button* is stored for the whole account and its tooltip does not say so (PanelMaster's bundle, its SR-34).

## Side findings

- **APPLY-21 in `docs/smoke-tests.md` says the dungeon ticks are unchanged** when the filters go off. It has the same error
  as SR-3. Its wording is updated with D-3 if that is ruled in; its sign-off stays.
- **Already in today's audit**, so not raised again: the *Window* settings missing from the page table of
  `docs/settings-panel.md` (PGE-53), the dropdown arrow (PGE-56) and the filter changes with no debug line (PGE-57).

## Taste notes

- The list's heading reads "3 blocked leader(s):". A heading with a colon and "(s)" is unusual next to the other pages.
- The *Blocked Leaders* page has a tab of nearly the same name, *Blocked leaders*.

## For another part

None: all three parts ran.

## Carried forward

| Item | Ruling | Reason |
|---|---|---|
| The line about Premade Groups Filter's EllesmereUI skin sits on *Skin* (D1 of 2026-12-09) | built | It is where that ruling put it. |
| The region colors name their switch in the tooltip (D2 of 2026-12-09) | built | All twelve do. |
| The region colors stay live while their switch is off | keep, 2026-12-09 | A player can pick colors first and see them in the preview. options-ui-§17 still leaves dimming a color row optional. |
| The filter options are not settings rows | ratified, 2026-10-10 | `docs/ARCHITECTURE.md`, architecture-§5 row. |
| No *General visibility* row | ratified, 2026-10-10 | `docs/ARCHITECTURE.md`, options-ui-§15 row. |
