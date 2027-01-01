# 05. Execution plan: Ka0s Premade Groups Filter Extension

Follows `04_TECHNICAL_DESIGN.md`. The counts match `02_DEVIATIONS.md`: 7 roots, all Low, 7 MUST failures, no dependents. S1
to S6 keep the numbers of the 2026-12-30 plan, which the owner's answers name.

Before every commit: `lua tests/run.lua`, the same with `--jobs`, and
`~/.claude/dev-copilot/bin/ka0s-bounded luacheck .` (0/0). Regenerate `docs/test-cases.md` and the README Tests badge when
the case count moves.

| Step | Deviation | Ruling | Work | Files | Check |
|---|---|---|---|---|---|
| S1 | PGE-53 | Yes, 2026-12-31 | Shorten the re-vendor narrative, complete the General row, drop the repeated version | `CLAUDE.md`, `docs/settings-panel.md`, `docs/ARCHITECTURE.md`, `docs/module-map.md` | The provenance, icons and forever lines are unchanged; vendor-sync green |
| S2 | PGE-54 | Yes, 2026-12-31 | Correct the map's list of stores | `docs/ARCHITECTURE.md` | Every named store exists, and every store is named |
| S3 | PGE-58 | Yes, 2026-12-31 | Name the second writer | `docs/ARCHITECTURE.md`, `docs/schema.md` | The names match `grep -rn 'dungeonSnapshot = ' core modules settings` |
| S4 | PGE-55 | Yes, 2026-12-31 | Relabel the Blocklist line, correct the Compat comment | `PremadeGroupsFilterExtension.toc` | `test_toc_paths` green; no file line moved |
| S5 | PGE-57 | Yes, 2026-12-31 | Add the debug lines, with tests | `modules/Filters.lua`, `modules/Blocklist.lua`, `modules/Panel.lua`, `docs/debug.md`, tests | New cases: one line per change, one per refusal, none with logging off; perf budgets hold |
| S6 | PGE-56 | Yes, 2026-12-31 | Take the library's arrow | `modules/PanelRows.lua`, `core/WidgetsSetup.lua`, `tests/test_skin.lua`, `docs/smoke-tests.md` | Suite green; one new smoke row with a blank Result |
| S7 | PGE-59 | Open | Set the four blocklist ceilings from fresh figures, after S5 | `tests/perf.lua` | `lua tests/perf.lua` exits 0 with each of the four at about 2% of room |

S1 to S4 change no game behavior. None blocks the release: no failed MUST is graded Medium or higher.
