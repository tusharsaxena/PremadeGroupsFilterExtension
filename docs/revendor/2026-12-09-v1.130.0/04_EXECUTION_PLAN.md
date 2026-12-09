# 04 Execution plan: PremadeGroupsFilterExtension, LibKa0s v1.130.0

Each adopted candidate gets its own commit after the re-vendor commit (`9ec0570`). Each gate runs in the
foreground: `~/.claude/dev-copilot/bin/ka0s-bounded luacheck .` at 0/0, then
`~/.claude/dev-copilot/bin/ka0s-bounded lua tests/run.lua` green. This addon is Retail-only (its `CLAUDE.md` names
no `KA0S_KIT_CLIENT`), so no Forever pass runs. Every commit also checks the 1500-line cap and CRLF per
`git check-attr eol`. When the count moves, `docs/test-cases.md` is regenerated with
`lua tests/run.lua --list > docs/test-cases.md` and the README badge follows it. `.luacheckrc` excludes `libs/` and
`tests/_kit/`, and every file each candidate touches (`settings/`, `modules/`, `tests/test_*.lua`) is inside the
checked set.

| # | Files | Characterization test (written first) | The assertion that proves it | Commit boundary |
|---|---|---|---|---|
| B2 | `settings/Schema.lua`, `settings/Slash.lua`, `tests/test_reset.lua`, `docs/settings-panel.md`, `docs/smoke-tests.md` (COMBAT-4), `docs/test-cases.md`, `README.md` badge | Two cases in `tests/test_reset.lua`. The first was red before the change (`nothing was written` failed: the accept reset the profile in combat). The second was strengthened to fail on a missing `Settings.RESET_FROM_SLASH` | In combat, the settings-opened accept leaves `filtersActive` false, prints no reset line and exactly one library gray notice, and stays at one notice on a second accept. Out of combat it resets. The slash-raised popup carries the marker as its data and resets in combat | One commit; count 637 -> 639 |
| B1 | `settings/Panel.lua`, `tests/test_testmode.lua` | `row.default == false` added to *the Master controls box is a session row* and run green against the host override first | The composed row still carries `default = false` with the override gone, and *Reset all settings ends it* still ends the mode | One commit; count unchanged |
| B4 | `settings/Panel.lua` (comment), `docs/settings-panel.md` | none (comment and doc only) | n/a | One commit |
| B5 | `modules/Panel.lua` (comment), `docs/smoke-tests.md` (TEST-7 heading) | none (comment and doc only) | n/a | One commit; TEST-7 has no recorded result to clear |
| B3 | `docs/ARCHITECTURE.md` (Documentation map) | none (doc only) | n/a | One commit |

The re-vendor commit's own count change came from kit 73's one new prose self-test (636 -> 637). It was missed on the
first pass and folded into that commit with `--amend` before any candidate commit, so the re-vendor commit stays
atomic.
