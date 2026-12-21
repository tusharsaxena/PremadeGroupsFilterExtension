# 03 Decisions: PremadeGroupsFilterExtension, LibKa0s v1.138.0

No interview: the run's bundle (Ka0sAddonsCommonTasks `docs/2026-12-21-IS_REDESIGN_LK140/`) pre-decides adoption.
No GitHub issue filed (the run files none).

| Candidate | Decision | Source |
|---|---|---|
| Icon crop sites and the zoom floor | adopt: this run (IR-R-PremadeGroupsFilterExtension) | `03_SPEC.md` §1.4, `04_EXECUTION_PLAN.md` M3 |
| #154 check (`stepReports`) | adopt: this run (IR-R-PremadeGroupsFilterExtension) | `04_EXECUTION_PLAN.md` M3 adoption matrix |
| #160 kept bodies (`keep`, `ViewSwitch`, `KeepProbe`) | adopt: this run, as far as IR-R names it | owner R17, `04_EXECUTION_PLAN.md` M3 |
| `W.ReorderPool` / `IsDragging()` | not applicable (no reorder list) | `grep -rn 'ReorderList\|\.dragging' --include='*.lua' --exclude-dir=libs --exclude-dir=_kit .` |
| `W.VirtualBand`, `Skin:RelayTitle` | deferred, out of scope | this run's scope |
| TooltipBlock roles, WaypointArrow provider, Export job | deferred, out of scope | this run's scope |
| ForeverDB, Recipes | settled: not applicable (`LibKa0s forever: no.`) | roster Clients value (Retail) |
