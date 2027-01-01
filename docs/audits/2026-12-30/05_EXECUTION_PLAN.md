# 05. Execution plan: Ka0s Premade Groups Filter Extension

Follows `04_TECHNICAL_DESIGN.md`. The counts match `02_DEVIATIONS.md`: 6 roots, all Low, 6 MUST failures, no
dependents.

Before every commit: `lua tests/run.lua`, the same with `--jobs auto`, and
`~/.claude/dev-copilot/bin/ka0s-bounded luacheck .` (0/0). Regenerate `docs/test-cases.md` and the README
Tests badge when the case count moves.

| Step | Deviation | Work | Files | Check |
|---|---|---|---|---|
| S1 | PGE-53 | Remove the stale versions, shorten the re-vendor narrative, complete the General row | `docs/ARCHITECTURE.md`, `docs/module-map.md`, `CLAUDE.md`, `docs/settings-panel.md` | `grep -n 'v1\.145' docs/*.md` is empty; the provenance and icons lines are unchanged; vendor-sync green |
| S2 | PGE-54 | Correct the map's list of stores | `docs/ARCHITECTURE.md` | Every named store exists, and every store is named |
| S3 | PGE-58 | Name the second writer | `docs/ARCHITECTURE.md`, `docs/schema.md` | The names match `grep -n 'dungeonSnapshot = '` |
| S4 | PGE-55 | Relabel the Blocklist line, correct the Compat comment | `PremadeGroupsFilterExtension.toc` | `test_toc_paths` green; no file line moved |
| S5 | PGE-57 | Add the debug lines, with tests | `modules/Filters.lua`, `modules/Blocklist.lua`, `modules/Panel.lua`, `docs/debug.md`, tests | New cases: one line per change, one per refusal, none with logging off; perf budgets hold |
| S6 | PGE-56 | Take the library's arrow, or record the row | `modules/PanelRows.lua`, `core/WidgetsSetup.lua`, `tests/test_skin.lua`, `docs/smoke-tests.md` | Suite green; one new smoke row with a blank Result |

S1 to S4 change no game behavior and can be one commit. S5 and S6 are separate commits. None blocks the
release: no failed MUST is graded Medium or higher.
