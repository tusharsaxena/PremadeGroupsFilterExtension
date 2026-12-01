# 04 Execution plan

Milestone M2 of Ka0sAddonsCommonTasks `docs/2026-12-01-REVENDOR_LIBKA0S_V1_124/`. One item for this addon.

| Item | What | Commit subject |
|---|---|---|
| RV124A-PGFE | `tipplaceor`, `headersetart`, `tiphidefor`: the panel's tooltips through `Tip.PlaceOr(..., "body", panel)` and `Tip.HideFor`, the collapse chevron through the mark's `SetArt` | `RV124A-PGFE: ...` |

Steps, in order:

1. Characterization tests, green on the old code: the collapse chevron's drawn texture follows the state
   (`tests/test_titlebar.lua`); leaving a panel option hides the tooltip it owns (`tests/test_tooltips.lua`); the
   no-geometry fallback case also stubs `PlaceAttached` so it pins the relative attach above under either code.
2. New-behavior tests, red on the old code: `GetArt()` answers `"chevron-down"` after a collapse; an option's tooltip
   is placed by `PlaceOr` with kind `"body"` and the panel as the group; a tooltip another frame took survives an
   option's leave. Plus an older-mark case (no `SetArt` member) that still swaps the texture.
3. `modules/Panel.lua`: `placeTip`, the `tooltip()` OnLeave hook and `syncCollapseMark` adopt the surfaces,
   feature-detected; the host's PlaceBeside wrapper and the hand-written mark texture retired.
4. Gate (`ka0s-bounded luacheck .` 0/0, `ka0s-bounded lua tests/run.lua`, the 1500-line cap, `tests/perf.lua`
   recorded), `docs/test-cases.md` regenerated, the README test badge, smoke checks APPLY-28 and SKIN-59, this bundle.
