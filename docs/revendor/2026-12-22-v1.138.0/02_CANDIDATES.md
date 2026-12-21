# 02 Candidates: PremadeGroupsFilterExtension, LibKa0s v1.137.0 -> v1.138.0

Sources: the tag's `CHANGELOG.md` v1.138.0 block and the moved majors' `docs/api/` documents. Non-interactive run:
the run's bundle (Ka0sAddonsCommonTasks `docs/2026-12-21-IS_REDESIGN_LK140/`, `04_EXECUTION_PLAN.md` M3 adoption
matrix: "PanelMaster, PremadeGroupsFilterExtension, PrettyChat | #154: check", plus every addon's icon crop sites
and #140/#160 through the library) decides adoption.

## A. Delivered on the re-vendor alone

- WidgetsHeader 8 / SkinPaintExtras 20 / SkinPaintTitle 1 (#140): a header title is bounded against its far-side
  controls.
- SkinEUI 6, `S.Font` role (#143): nothing for this addon to pass.
- Options 43 / OptionsFlow 5 / OptionsTabbed 5 / OptionsScroll 15 / OptionsNav 8 (#160): kept bodies survive every
  view switch for pages with `keep`, and a first visit draws above the fold.
- Widgets 35 `W.IconText` at the 0.08 crop; OptionsIdList 10, OptionsIconChooser 3, IconBrowserWindow 4: crops.
- DebugLog 27 / DebugLogDiagnostics 19 (#154): `RunDiagnostics` steps on a console with `stepReports = true`.

## B. Host change required

| Candidate | Evidence | Files | Recommendation | Blast radius |
|---|---|---|---|---|
| Icon crop sites onto `Core.CropIcon` / `Core.SetIcon` / `W.IconText`, zoom floor `Core.IconFloor` (R10, R11, R18) | CHANGELOG v1.138.0, *The icon crop at 0.08* | any hand-written `SetTexCoord` of game icon art | adopt: this run (IR-R-PremadeGroupsFilterExtension step 1) | replaces host code where it exists |
| #154 check: diagnostics report stepped (`stepReports`) | CHANGELOG, *The diagnostics report fills a step a frame* | `core/DebugLogSetup.lua` | adopt: this run (IR-R-PremadeGroupsFilterExtension, the matrix's "#154: check") | additive |
| `keep`, `O.ViewSwitch`, `O.KeepProbe` (#160) | CHANGELOG, *Kept tab bodies across every switch* | tabbed settings pages | adopt: this run (IR-R, as far as the run's spec names it; else nothing owed) | additive |
| `W.ReorderPool`, `IsDragging()` (#161) | CHANGELOG, *A pooled reorder list* | none (the addon builds no ReorderList) | n/a | n/a |
| `W.VirtualBand` (#162) | CHANGELOG, *A virtual band* | none | deferred, out of scope | n/a |
| `Skin:RelayTitle` (#140) | CHANGELOG, *A header title bounded* | a header whose title text changes after `S.Header` | deferred, out of scope (not in the matrix) | additive |

## C. Whole-module adoption

- TooltipBlock roles (#142), WaypointArrow provider (#141), Export job (#159): not consumed; not in this addon's
  matrix row. Deferred, out of scope.
- ForeverDB, Recipes: settled, not applicable. The addon is Retail-only and reads neither; `LibKa0s forever: no.`
