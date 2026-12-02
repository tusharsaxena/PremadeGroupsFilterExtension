# 05 Summary: PremadeGroupsFilterExtension, LibKa0s v1.113.0 -> v1.124.0

Written 2026-12-01 by RV124-PGFE, milestone M1 of `Ka0sAddonsCommonTasks/docs/2026-12-01-REVENDOR_LIBKA0S_V1_124/`.
This item ran Steps 0 to 4 only. Candidates and adoptions are the run's milestone M2, which added `02_CANDIDATES.md`,
`03_DECISIONS.md` and `04_EXECUTION_PLAN.md` to this folder (the run decided them upfront); see *M2, adoptions* below.

## The copy

- Both payloads copied whole from `git archive v1.124.0` (library and kit revision 68). Before the prune, both
  content and byte diffs against the extract were empty in both directions.
- `tools/prune-icons.lua` (the tag's own): icons kept to the twelve declared names; `media/sounds/` removed whole
  (no `LibKa0s sounds:` line, so none; 362 files). After the prune the only differences from the extract are the
  `Only in <extract>/media/icons` and `media/sounds` lines for what the addon does not declare.
- `CLAUDE.md` provenance rolled to v1.124.0; the `LibKa0s icons:` line under it unchanged. README credits
  unchanged (Open Iconic only, before and after).
- No file was removed upstream, so nothing else was deleted inside `libs/`.

## Blockers fixed in the same commit

1. `tests/loader.lua`: the LIBKA0S list regenerated from the v1.124.0 `LibKa0s.xml`, 86 to 107 files in XML order.
2. `tests/run.lua`: the kit suite `{ name = "test_toc_paths", dir = "tests/_kit/" }` (toc-file-§5).
3. `settings/OptionsSetup.lua`: the library-absent Helpers stub gains `IconChooser`, `IconChooserLease`
   (and its `__iconChooserLease` alias), `IconChooserStandDown`, `IconChooserStandUp` and `IconChooserIsStoodDown`,
   so `tests/test_surface_parity.lua`'s Options case holds.

No contract change (3g), no exact-minor pin to move, every TOC comment path resolves.

## Gate

- `ka0s-bounded luacheck .`: 0 warnings / 0 errors in 77 files.
- `ka0s-bounded lua tests/run.lua`: 589 passed, 0 failed, 1 skipped, 590 total (the skip is the kit's
  diagnostics-contract opt-out case, which does not apply to this addon). Retail-only: no Forever run is owed.
- 1500-line cap: the longest tracked file outside the vendored payloads is 1420 lines; the longest Lua file is
  `modules/Panel.lua` at 1344.

## Also recorded

The span bundle `docs/revendor/2026-12-01-v1.109.0-v1.113.0/` back-fills the three tags this addon vendored without a
bundle.

## M2, adoptions (RV124A-PGFE)

Three candidates, all adopted under the owner's clear-win ruling (`03_DECISIONS.md`); no decline.

- `tipplaceor`: `placeTip` in `modules/Panel.lua` calls `Tip.PlaceOr(tip, widget, "body", Panel.frame)`; the host's
  PlaceBeside-then-attach-above wrapper is retired, the library-absent attach above kept.
- `tiphidefor`: the panel controls' OnLeave calls `Tip.HideFor(GameTooltip, self)`, so a tooltip another frame took
  survives; a plain `Hide` without Tooltip minor 2.
- `headersetart`: `syncCollapseMark` swaps the chevron through the mark's own `SetArt`, so `GetArt` matches what is
  drawn; `SetTexture` for an older mark, the glyph label when degraded.

Tests: three characterization cases (the chevron's texture, a leave hiding its own tooltip, and the no-geometry case
widened to stub `PlaceAttached`) and four new ones (`GetArt`, `PlaceOr` with kind and group, a foreign-owned tooltip
surviving a leave, an older mark without `SetArt`). Gate: luacheck 0 warnings / 0 errors; `lua tests/run.lua` 595
passed, 0 failed, 1 skipped, 596 total; `modules/Panel.lua` 1359 lines, under the cap; `tests/perf.lua` recorded
(the panel's tooltips are not among its scenarios). `docs/test-cases.md` regenerated and the README badge set to
595/595. No icon newly drawn. Smoke owed: APPLY-28 and SKIN-59 in `docs/smoke-tests.md`.
