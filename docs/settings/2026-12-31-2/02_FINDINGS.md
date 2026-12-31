# Settings review 2026-12-31, second bundle: findings

## Coverage now

34 elements and knobs, on Retail, the same as in the last bundle. Each has a row, a skin token, a control on the filter
panel, a row in `## Fixed by design`, or belongs to the client or a rule. The code added since then writes debug lines and
report lines only; it draws nothing and decides nothing a player could want to change.

## Missing (SC)

None. No *Re-open when* in the register has happened.

## Misplaced (SL)

None. No row, tab or section moved, and no count changed.

## Badly worded (SR)

None. One tooltip changed: the note box says "Your note for this leader. Press Enter to keep it.", which is what it does.

The new rule, options-ui-§36, is met. The page's text boxes are AceGUI's own: the note is stored on Enter or *Okay*, and
nothing in the addon calls the library's save box.

## Upstream items

Neither is asked here.

- **U-1.** The *Skin* tab's rows do not say their defaults. Carried, filed as LibKa0s#187.
- **U-2.** *Minimap button* is stored for the whole account and its tooltip does not say so. Carried, in LibKa0s#187 too.

U-3 of the last bundle is dropped: it was about the save box's two green seconds, and this addon no longer draws one.

## Side findings

- PGE-60, the filter panel's two number boxes, and PGE-61, a third box named in the docs, are with the owner already. Both
  are about the filter panel, a window, and not a settings page.
- The comment above `renderAddLine` in `settings/Blocklist.lua` says Enter in the name box blocks too. It does so in the note
  box as well. A comment only; `docs/settings-panel.md` has it right.

## Taste notes

Both carried, neither changed:

- The list's heading reads "3 blocked leader(s):".
- The *Blocked Leaders* page has a tab of nearly the same name, *Blocked leaders*.

## For another part

None: all three parts ran.

## Carried forward

| Item | Ruling | Reason |
|---|---|---|
| D-1 to D-5 of 2026-12-30 | built, 2026-12-31 | "yes, as recommended". Smoke rows PANEL-10, PANEL-11, APPLY-34 and BLOCK-14 came with them. |
| The region colors stay live while their switch is off | keep, 2026-12-09 | A player can pick colors first and see them in the preview. |
| The filter options are not settings rows | ratified, 2026-10-10 | `docs/ARCHITECTURE.md`, architecture-§5 row. |
| No *General visibility* row | ratified, 2026-10-10 | `docs/ARCHITECTURE.md`, options-ui-§15 row. |
