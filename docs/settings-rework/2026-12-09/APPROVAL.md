# Settings rework 2026-12-09 — Approval

Lead approval on the owner's behalf (owner ruling), 2026-12-09, of `02_PROPOSAL.md` (commit
`b315072`), checked against the standard v2.128.0 (options-ui, skinning) and the addon's
`settings/Panel.lua` and `locales/enUS.lua` at that commit.

## Decision

**approve-amended.** Phase 2b may run, with the four amendments below.

## Answers

- **D1. Move the PGF EllesmereUI skin line from Filters to Skin? Yes, now: alternative (a), the
  wrapped render.** The line tells a player whether PGF's own window will match the EllesmereUI
  source. That is a skin question, and the Skin tab is where the source and its four conditions are
  shown. On *Filters* it sits under a filter switch it has nothing to do with, so the player
  troubleshooting the skin never finds it. Filters keeps two lines, its floor (options-ui-§13).
  The wrap is inside the standard. skinning-§3 already expects a host to draw the Skin tab's body
  itself through `O.AppearanceRows(ctx, spec, parent)`, so calling the library's `render` and then
  drawing one host line follows the same pattern. It draws no picker, so anti-pattern #47 does not
  apply. It changes none of the library's words and adds no heading, and the tab keeps its label,
  its key `Appearance` and its place at the end of the strip.
  Waiting for LibKa0s v1.130.0 (alternative b) would leave the misplacement in a release only to
  wait for a field. Keeping the line on Filters (alternative c) does not hold either. DECISIONS D2
  put it there as a fallback because the library offered no hook, not because Filters is where a
  player looks. The library hook and the skinning-§3 sentence are already filed in
  `Ka0sAddonsCommonTasks/docs/2026-12-09-ADDON_POLISH/plan-data/gaps/PremadeGroupsFilterExtension.md`.
  When the library ships `AppearanceTab{ after }`, a later re-vendor swaps the wrap for that field.
- **D2. Add the dependent-row tail to the twelve region color tooltips? Yes, as proposed.**
  options-ui-§21 (*Dependent rows*) SHOULD. Every color goes unread while the switch is off
  (`modules/RegionTags.lua:57-61`). The tail quotes the switch label exactly as `L.SHOW_REGION_TAGS`
  (`locales/enUS.lua:96`) has it, and the parent is on the same tab, so no location tail is needed.
  Only a value changes, so no key is added or retired. The text is built as `REGION_TIP_<KEY> ..
  "\n\n" .. L.REGION_COLOR_TOOLTIP` (`settings/Panel.lua:143`), so the tail ends up last, where the
  rule puts it.
- **Not dimming the pickers (recorded as Claude's call): ratified.** Graying is a MAY
  (options-ui-§17, §22). A player can set the colors before turning the tags on and see them in the
  live preview line, and graying the pickers would hide that preview behind gray swatches. The
  tooltip tail states the dependency.
- **SF-1 (stale PANEL-2 / PANEL-4 smoke text): no row edit, nothing filed.** The proposal missed that
  `docs/smoke-tests.md:419-421` already marks both rows' *EllesmereUI skin* bullets as superseded.
  Their Results are history, signed for their dates, and are left alone. The same note says the link
  box is on *Filters*, though, and D1 makes that false. Amendment 2 fixes it.
- **SF-2 (`docs/settings-panel.md` bullet out of tab order): absorbed by D1.** The Filters bullet
  (`docs/settings-panel.md:72-76`) moves under the Skin entry in Phase 2b's doc pass, in tab order.
  Nothing is left to file.

No side finding is worth keeping beyond these, so nothing is added to
`plan-data/side-findings/PremadeGroupsFilterExtension.md`.

## Amendments

1. **Copy the library's tab entry; don't restate it field by field.** Build the Skin host entry as a
   shallow copy of every field of `SKIN_TAB`, replacing only `render`. The new `render` passes
   every argument through to the library's `render`, then calls `renderPGFSkinAdvice(ctx)`. Listing
   `key`, `label`, `tooltip` and `before` by hand would silently drop any field a later LibKa0s adds
   to the entry. Keep the `type(SKIN_TAB) == "table"` guard so that no tab is listed without the
   library, and remove `AFTER_GROUP[FILTER_GROUP]` in the same change.
2. **Fix the retired-bridge note in the smoke doc.** In `docs/smoke-tests.md:419-421`, "the PGF
   skin's link box is on the *Filters* tab while EllesmereUI is loaded" becomes the *Skin* tab, in
   the same change as SKIN-28, PANEL-5 and PANEL-7. Do not touch PANEL-2's or PANEL-4's text or
   Result.
3. **Pin the tooltip tail too.** Add one headless case that walks all twelve `regionColors.*` rows
   and asserts each tooltip ends with `"Needs " .. L.SHOW_REGION_TAGS .. "."`, with `-- red under:`
   the tooltip left without the tail. Then the label is checked against the switch's real string, not
   against a copy that could drift. The case count goes up by two (this pin and the strip-order pin),
   and `docs/test-cases.md` and the README badge are regenerated to match.
4. **The strip-order pin also checks the tab's identity.** The new case asserts more than that
   Filters ends at its note row and the advice follows the library's rows. It also asserts that the
   Skin entry's `key` is still `Appearance`, that its `label` matches the library's, and that it is
   last in the strip. That catches a broken copy in amendment 1 and a stored active-tab key that
   would stop resolving.

Everything else in `02_PROPOSAL.md` stands as written: no schema path, default, type, page key or
group name moves, so nothing migrates, and the smoke rows owe new sign-offs for the new place
without any Result being filled in.
