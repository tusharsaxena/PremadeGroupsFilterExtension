# Execution plan (review 2026-12-08)

All work lands in this repo. There is **no upstream milestone**, because no `[upstream]` finding was raised. The branch is decided by the owner: default-branch work, or `feat/<date>-<topic>` when isolated (versioning-git). Every commit passes the green gate: `lua tests/run.lua` plus `ka0s-bounded luacheck .` at 0/0.

## M1: correctness first
**Done when:** C-01 and C-08 are merged, the suite is green, and the inventory and badge have moved with the new cases.

| Task | Role | Implements | Files |
|---|---|---|---|
| T1.1 | lua-fixer | C-01 (F-001) | `modules/Expression.lua`, `modules/Apply.lua`, `locales/enUS.lua`, `tests/test_expression.lua`, `tests/test_apply.lua`, `docs/test-cases.md`, `README.md` (badge) |
| T1.2 | lua-fixer | C-08 (F-008) | `modules/Apply.lua`, `locales/enUS.lua`, `tests/test_apply.lua`, `docs/test-cases.md`, `README.md` (badge) |

Serialize T1.1 → T1.2, because both touch `modules/Apply.lua`, `locales/enUS.lua`, `tests/test_apply.lua` and the inventory.

**Checkpoint A (human):** run smoke tests C-01 and C-08 in the client before any refactor starts.

## M2: one reset implementation
**Done when:** C-03 is merged, `tests/test_reset.lua` is green with no case removed, and smoke C-03 passes.

| Task | Role | Implements | Files |
|---|---|---|---|
| T2.1 | lua-refactorer | C-03 (F-003) | `settings/Schema.lua`, `settings/OptionsSetup.lua`, `tests/test_reset.lua` |

This can run in parallel with M1, since its file set is disjoint.

## M3: release gate and panel split
**Done when:** the fresh sighted complexity run shows 0 warnings, `modules/Panel.lua` is under 1000 lines, and the suite is green with no test edits beyond the new characterization case.

| Task | Role | Implements | Files |
|---|---|---|---|
| T3.1 | test-author | C-02 characterization (first) | `tests/test_testmode.lua`, `docs/test-cases.md`, `README.md` (badge) |
| T3.2 | lua-refactorer | C-02 (F-002): `Panel.UpdateVisibility` | `modules/Panel.lua` |
| T3.3 | lua-refactorer | C-04 (F-004): row builders out | `modules/PanelRows.lua` (new), `modules/Panel.lua`, `PremadeGroupsFilterExtension.toc`, `docs/module-map.md`, `docs/ARCHITECTURE.md` |
| T3.4 | test-refactorer | C-02: `build`, `extent` | `tests/loader.lua`, `tests/test_skin.lua` |
| T3.5 | perf-fixer | C-05 (F-005) | `modules/Panel.lua` (or `modules/PanelRows.lua` after T3.3), `modules/Filters.lua`, `tests/perf.lua`, a panel test file, `docs/test-cases.md`, `README.md` |

- **Serialize:** T3.1 → T3.2 → T3.3 → T3.5. All touch `modules/Panel.lua`, and T3.2 must land on the characterization.
- **Parallelizable:** T3.4, which touches tests only and is disjoint from T3.2/T3.3.

**Checkpoint B (human):** run smoke tests C-02, C-04 and C-05. Re-run `ka0s-bounded bash tests/_kit/run-automated-tests.sh --suite complexity --no-bundle` to scratch and confirm 0 warnings. Do not write a bundle.

## M4: hygiene
**Done when:** every change below is merged, the suite is green, and the inventory and badge are current.

| Task | Role | Implements | Files |
|---|---|---|---|
| T4.1 | docs | C-06 (F-006) | `README.md`, `docs/data-flow.md` |
| T4.2 | test-maintainer | C-07 (F-007) | `tests/test_disabled.lua` |
| T4.3 | lua-cleanup | C-09 (F-009) | `core/CoreSetup.lua`, `core/DebugLogSetup.lua`, `core/LauncherSetup.lua`, `core/SkinSetup.lua`, `settings/OptionsSetup.lua`, `settings/Panel.lua`, `settings/SchemaSetup.lua`, `settings/Slash.lua` |
| T4.4 | lua-fixer | C-10 (F-010) | `core/PGFE.lua`, `tests/test_setup.lua` |
| T4.5 | perf-fixer | C-11 (F-011) | `modules/Regions.lua`, `modules/RegionTags.lua` |
| T4.6 | lua-fixer | C-12 (F-012) | `modules/Presets.lua`, `tests/test_presets.lua` |
| T4.7 | lua-fixer | C-13 (F-013) | `core/SkinSetup.lua`, `docs/performance.md`, a skin-setup test file |
| T4.8 | lua-fixer | C-14 (F-014) | `settings/Slash.lua`, `tests/test_slash.lua` |

- **Serialize:** T4.3 → T4.7 (both `core/SkinSetup.lua`), T4.3 → T4.8 (both `settings/Slash.lua`), and T4.1 after M1's badge edits (`README.md`).
- **Parallelizable:** T4.2, T4.4, T4.5 and T4.6 have disjoint files. Every task that adds a case also touches `docs/test-cases.md` and the README badge, so land those **one at a time** and regenerate the inventory with `lua5.1 tests/run.lua --list` in each commit.

**Checkpoint C (human):** the full `03_SMOKE_TESTS.md` regression suite plus the sign-off table.

## Commit strategy (one commit per task)

- `fix(expression): refuse an expression whose joined form holds a -- comment (F-001)`
- `fix(apply): say "Cannot clear in combat" for a refused Clear (F-008)`
- `refactor(settings): Reset all through the library's O.RestoreAllDefaults (F-003)`
- `test(panel): characterize UpdateVisibility's four outcomes (F-002)`
- `refactor(panel): UpdateVisibility by placement, CCN 21 -> under 16 (F-002)`
- `refactor(panel): row builders to modules/PanelRows.lua (F-004)`
- `refactor(tests): peel loader build and test_skin extent (F-002)`
- `perf(panel): one season read per event; no hidden readout (F-005)`
- `docs: Clear leaves the dungeon checkboxes as Apply set them (F-006)`
- `test(disabled): current red-under citations (F-007)`
- `refactor: one NS.BRAND constant (F-009)`
- `fix(init): [Init] line reads NS.Version() (F-010)`
- `perf(regiontags): one concat probe per row; realm cached (F-011)`
- `fix(presets): GetSelected writes nothing (F-012)`
- `fix(skin): notice waits on PLAYER_REGEN_ENABLED, not a timer poll (F-013)`
- `fix(slash): degraded dispatcher refuses feature verbs while stood down (F-014)`

The version is not bumped and nothing is tagged without the owner's instruction. The tag gate (automated-tests-§3) is evaluated by `/dev-copilot:bump-version` after M3.
