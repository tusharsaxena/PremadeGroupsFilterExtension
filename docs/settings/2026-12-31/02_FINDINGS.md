# Settings review 2026-12-31: findings

## Coverage now

34 elements and knobs, on Retail: the 33 of the last bundle and the note's save box. Each has a row, a skin token, a
control on the filter panel or a row in `## Fixed by design`. The last bundle's rulings are applied, so anti-patterns
#141 and #145 to #147 bind this addon from now on.

## Missing (SC)

None.

## Misplaced (SL)

None. No row, tab or section moved, and no count changed.

## Badly worded (SR)

None. The rows that were changed are inside the rules: *Enable Premade Groups Filter Extension* is 38 characters, the three
switches end with their default, and the Blocked Leaders page's **Defaults** names the profile. The note's new tooltip,
"Your note for this leader. Press Enter or click Save to keep it.", says how it is stored.

## Upstream items

None of these is asked here.

- **U-1.** The *Skin* tab's rows do not say their defaults. Carried from the last bundle, and since filed as LibKa0s#187.
- **U-2.** *Minimap button* is stored for the whole account and its tooltip does not say so. Carried, and in LibKa0s#187 too.
- **U-3.** The save box stays green for two seconds (`SAVE_BOX.JUST` in LibKa0s `WidgetsSaveBox.lua`), and the library's
  `docs/fixed-by-design.md` at v1.151.1 has no row for it. The gap is the library's, not this addon's (options-ui-§25, *The
  library first*). A register row there is enough.

## Side findings

- PGE-59 and the question about `Blocklist.Store` are with the owner already. Neither touches a setting.

## Taste notes

Both carried, neither changed:

- The list's heading reads "3 blocked leader(s):".
- The *Blocked Leaders* page has a tab of nearly the same name, *Blocked leaders*.

## For another part

None: all three parts ran.

## Carried forward

| Item | Ruling | Reason |
|---|---|---|
| D-1 to D-5 of 2026-12-30 | built, 2026-12-31 | "yes, as recommended". Smoke rows PANEL-10, PANEL-11, APPLY-34 and BLOCK-14 are owed. |
| The region colors stay live while their switch is off | keep, 2026-12-09 | A player can pick colors first and see them in the preview. |
| The filter options are not settings rows | ratified, 2026-10-10 | `docs/ARCHITECTURE.md`, architecture-§5 row. |
| No *General visibility* row | ratified, 2026-10-10 | `docs/ARCHITECTURE.md`, options-ui-§15 row. |
