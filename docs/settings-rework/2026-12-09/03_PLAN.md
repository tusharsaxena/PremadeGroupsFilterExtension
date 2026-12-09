# Settings rework 2026-12-09 — 03 Plan

Phase 2b of `/dev-copilot:wow-settings-rework`, run from `02_PROPOSAL.md` as approved in
`APPROVAL.md` (decision **approve-amended**, four amendments). `01_INVENTORY.md`, `02_PROPOSAL.md`
and `APPROVAL.md` are frozen from approval on; only the ledger below moves.

Branch: the run's `feat/2026-12-09-addon-polish` (the run lead's fence: no branch of its own).
Standard v2.128.0, LibKa0s v1.129.0.

## Approved layout

General keeps its four tabs, same names, same order: *Master controls*, *Filters*, *Region tags*,
*Skin*. No schema path, default, type, page key or group name moves, so nothing migrates.

- *Filters* loses the PGF EllesmereUI skin line and ends at its note row.
- *Region tags* keeps every row; each of the twelve `regionColors.<key>` tooltips gains the tail
  "Needs Show region tags in the Group Finder." (options-ui-§21).
- *Skin* is the library's tab, then, while EllesmereUI is loaded, the PGF EllesmereUI skin line (and
  its link box while that addon is missing), drawn by a host entry copied from the library's entry
  with only `render` wrapped.

## Owner's answers (lead approval on the owner's behalf)

- **D1**: move the line now, through the wrapped render (alternative a).
- **D2**: add the dependent-row tail to the twelve region color tooltips.
- **SF-1**: no row edit, nothing filed; the retired-bridge note's *Filters* claim is fixed by
  amendment 2.
- **SF-2**: absorbed by D1 (the settings-panel bullet moves under Skin).
- **Amendments**: 1, copy every field of `SKIN_TAB`, replace only `render`, keep the guard, remove
  `AFTER_GROUP[FILTER_GROUP]`; 2, the smoke doc's retired-bridge note names the *Skin* tab;
  3, a headless case pins the tail on all twelve rows against `L.SHOW_REGION_TAGS`; 4, the
  strip-order pin also checks the Skin entry's key, label and place.

## Claude's calls

- **Not dimming the pickers** (graying is a MAY, options-ui-§17/§22): ratified by the approval.
- The tail is written into `L.REGION_COLOR_TOOLTIP`'s value (a symbol key, so no key moves); the
  amendment-3 case checks it against `L.SHOW_REGION_TAGS`, so a renamed switch fails the case.
- The existing PGF-skin cases were retargeted in place (Filters → Skin) rather than split, so the
  case count moves by exactly the two new cases (631 → 633).
- The link-box focus case now gives every EditBox its own inner frame and checks the link box's,
  because the Skin tab also draws the library's Font and Texture boxes.
- Smoke: SKIN-28 keeps its signed Result as the record of the old place and states that a re-check
  at the new place is owed; PANEL-5 and PANEL-7 step paths updated; a new PANEL-8 row covers the
  tooltip tail; the index's stale `PANEL-1..6` range became `PANEL-1..8`. No Result was filled.
- `docs/settings-rework/<date>/` is named in `docs/ARCHITECTURE.md`'s Documentation map as an
  out-of-scope bundle store, beside `docs/revendor/`.

## Side findings left alone

None beyond SF-1 and SF-2, both disposed of by the approval. Nothing was added to
`plan-data/side-findings/PremadeGroupsFilterExtension.md`.

## Upstream gaps

Already filed by Phase 2a in
`Ka0sAddonsCommonTasks/docs/2026-12-09-ADDON_POLISH/plan-data/gaps/PremadeGroupsFilterExtension.md`:
the LibKa0s host seam `AppearanceTab{ after = fn }` and the skinning-§3 sentence permitting a host
line under the library's Skin tab. When the library ships the seam, a re-vendor swaps the wrap in
`settings/Panel.lua` (`withPGFSkinAdvice`) for that field.

## Ledger

| # | Step | Status | Commit |
|---|---|---|---|
| 1 | Plan (this file) | done | (this commit) |
| 2 | Rows: none move; no `page`, `group`, `subgroup`, `solo` or order change | done (nothing to change) | (this commit) |
| 3 | Hooks: `AFTER_GROUP[FILTER_GROUP]` removed; the Skin entry copied from `SKIN_TAB` with `render` wrapped (amendment 1) | done | (this commit) |
| 4 | Duplicates: none | done (nothing to change) | (this commit) |
| 5 | Words: `L.REGION_COLOR_TOOLTIP` gains the tail; no key added or removed; no location string names a moved tab | done | (this commit) |
| 6 | Tests: PGF-skin cases retargeted to Skin; strip-order pin (amendment 4); tooltip-tail pin (amendment 3); `docs/test-cases.md` and the README badge 631 → 633 | done | (this commit) |
| 7 | Docs: `settings-panel.md` (page table, Filters, Region tags, Skin), `module-map.md`, `scope.md`, `ellesmereui-seams.md`, `DEPENDENCIES.md`, `ARCHITECTURE.md` (Documentation map), `settings/Panel.lua` header comments; smoke SKIN-28, PANEL-5, PANEL-7, PANEL-8, the retired-bridge note (amendment 2) | done | (this commit) |
| 8 | Gate: luacheck 0/0; `lua tests/run.lua` 633 passed, 0 failed, 1 skipped | done | (this commit) |
| 9 | Finish: one commit; smoke rows owed SKIN-28 (re-check), PANEL-5, PANEL-7, PANEL-8 | done | (this commit) |
