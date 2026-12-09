# 03 Decisions: PremadeGroupsFilterExtension, LibKa0s v1.130.0

The run lead decided these under the 2026-12-09 addon polish's ruling for this re-vendor (Ka0sAddonsCommonTasks
`docs/2026-12-09-ADDON_POLISH/`, P4 follow-up). The ruling: adopt every candidate `GAPS.md` names for this addon in a
consumer list (G-11, G-18, G-23, G-42), plus any other candidate whose value clearly beats its cost, and decline the
rest with a reason here. No owner was present and no interview was held. This run makes no GitHub writes, so a
decline is recorded here and nowhere else. A decline worth tracking would be a row in the run's
`plan-data/side-findings/PremadeGroupsFilterExtension.md`; none of these is (each is "no such surface here"), so no
row was written.

Each decision is recorded in the order it landed.

| # | Decision | Source | Reason | Commit |
|---|---|---|---|---|
| B2 | adopt | lead (value beats cost) | A live defect: the Reset all popup's Yes reset the profile mid-combat. Owed under options-ui-§2 and anti-pattern #132 from this re-vendor | `a6cc386` |
| B1 | adopt | GAPS G-11 consumer list | The library now declares the default, so the host override is redundant | `8aec1d6` |
| B4 | adopt | GAPS G-42 consumer list | The comment and doc promised a library seam that will not come | `c219f92` |
| B5 | adopt (addon-side text) | GAPS G-18 consumer list | TS-1 is now a MUST, and the comment and smoke row say so. The standards reference itself is `/dev-copilot:wow-revendor-standards`' work | `b30f412` |
| B3 | adopt | GAPS G-23 consumer list | Both stores were already named. The sentence now calls both frozen | `3868394` |
| B6 | decline | lead | No composed group: `needs` has nothing to reach | n/a |
| B7 | decline | lead | No page band | n/a |
| B8 | decline | lead | No bespoke editor container | n/a |
| B9 | decline | lead | No suite simulates a secret value | n/a |
| C1 | decline | lead | No call-out | n/a |
| C2 | decline | lead | No waypoint arrow | n/a |
| C3 | decline (settled) | `docs/scope.md`, TS-3 (`1b1ba48`) | No simulator ships, premise unchanged | n/a |

Nothing was left unreached.
