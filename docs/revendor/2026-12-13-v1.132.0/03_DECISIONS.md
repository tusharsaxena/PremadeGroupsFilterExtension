# 03 Decisions: PremadeGroupsFilterExtension, LibKa0s v1.132.0

No owner interview in this run: the plan (Ka0sAddonsCommonTasks `docs/2026-12-13-ISSUE_BATCH/`, item RV-PGFE,
and `plan-data/m1-adoption-notes.md`) pre-decides the adoptions, and the executor decides the rest. Declines are
recorded here, not filed as GitHub issues (the run's rule).

| Candidate | Decision | Why |
|---|---|---|
| LibKa0s#138 sample "you" (`Sim.SampleYouAs`) | nothing to swap; guard adopted | No test-mode surface names the player (02_CANDIDATES.md B). The `T.guardRealName` case in `tests/test_testmode.lua` keeps it so. |
| OptionsTabs 19 `muted` | not applicable | No parent-switched tab. |
| WidgetsHeader 5 minimize / `W.Fold` | not now | The panel's collapse is its own docked chevron; LibKa0s#137's per-addon rollout is a later follow-up. |
| WidgetsFramePick 1 | not applicable | No frame-anchor setting. |
| Sim, Perf (whole module) | settled decline | No sim mode; performance-§12 exemption. |

LibKa0s#135, this addon's one row (PGFE-RM-1, `locales/enUS.lua:192`): still open at HEAD, fixed in this run:
`L.CLEAR_TOOLTIP` now says Clear removes the addon's block, keeps the player's own text and puts the dungeon
checkboxes back as they were before Apply, matching `Apply.Clear` (`modules/Apply.lua:102-115`).
