# 02 Candidates: PremadeGroupsFilterExtension, v1.138.0 -> v1.139.0

Sources: the tag's `CHANGELOG.md` v1.139.0 block and the `Since` markers in the new `docs/api/` pages it links.

## Class A, delivered on the copy

- WidgetsVirtualBand 2 (no redraw inside its own pass) and TooltipBlock 5 / TooltipBlockRoles 2 (role fonts kept
  across another addon's `OnShow`): bytes only here, since this addon draws no band and no tooltip block.

## Class B, host change required

| Candidate | Evidence | Recommendation |
|---|---|---|
| ReorderPool kinds, heights, host widgets, stepped build (WidgetsReorder 9, WidgetsReorderPool 2) | `CHANGELOG.md` v1.139.0, *The pooled reorder list takes kinds...* | deferred, out of scope: the addon has no reorder list |
| `O.KeepOwn` / `O.KeepDefer` (OptionsTabbed 6) | `CHANGELOG.md` v1.139.0, *A kept tab body carries...* | deferred, out of scope: no kept tab |

## Class C, whole-module adoption

| Candidate | Recommendation |
|---|---|
| Export (ExportWindow 4, ExportChat 1: Print to Chat, host rows, memory) | deferred, out of scope: the addon exports nothing |
