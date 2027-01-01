# 05. Execution plan: Ka0s Premade Groups Filter Extension

Follows `04_TECHNICAL_DESIGN.md`. The counts match `02_DEVIATIONS.md`: 3 roots, all Low, 3 MUST failures, no dependents. S7
keeps the number the owner's answer names.

Before every commit: `lua tests/run.lua`, the same with `--jobs`, and `~/.claude/dev-copilot/bin/ka0s-bounded luacheck .` (0/0).

| Step | Deviation | Ruling | Work | Files | Check |
|---|---|---|---|---|---|
| S7 | PGE-59 | Yes, 2026-12-31 | Write the measured figures, date and library version beside the four ceilings | `tests/perf.lua` | `lua tests/perf.lua` exits 0 with each of the four at about 2% of room, and the comment's figures match its output |
| S8 | PGE-60 | Open | Add the register row for the two number boxes | `docs/ARCHITECTURE.md` | The row names the rule, the reason, the date and the trigger; suite green |
| S9 | PGE-61 | Open | Correct the count of number boxes | `docs/panel-chrome.md`, `docs/smoke-tests.md` | `grep -rnE 'three number boxes\|min score' docs/*.md` answers nothing; no Result cell changes |

None changes game behavior and none blocks the release: no failed MUST is graded Medium or higher.
