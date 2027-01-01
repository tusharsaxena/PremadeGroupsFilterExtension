# PremadeGroupsFilterExtension: release checklist, 2027-01-02

HEAD 436c506c on master. Moment: after-bump. Standard v2.154.0. Carried rows speak of the commit they were read at, and their lists are in the ready record: `git show 48f99bd5^:docs/pre-release-checklist/2027-01-01/01_CHECKLIST.md`.

| Id | Check | State | Evidence |
|---|---|---|---|
| releasing-§2.B1 | Clean, current branch | pass | `git status --porcelain` empty; on master; HEAD and origin/master are both 436c506c after `git fetch` |
| releasing-§2.B2 | Vendored LibKa0s is the newest tag | pass | carried from the ready record of 2027-01-01: CLAUDE.md:57 names v1.152.0, the newest remote tag; payload byte-identity passed in the gate at this HEAD (B4) |
| releasing-§2.B3 | Standard reference current | pass | carried from the ready record of 2027-01-01: all three places present; docs/midnight-quirks.md stamped v2.154.0, the current version |
| releasing-§2.B4 | Four-suite battery | pass | The gate on this tree, in a clone (48f99bd5, the same tree as HEAD): Total: 0 warnings / 0 errors in 84 files; 745 passed, 0 failed, 1 skipped, 746 total (4 shards). The battery docs/automated-tests/20270101-025814 for 2.3.0 still covers it (`holds --step tests` prints `holds`) |
| releasing-§2.B5 | Interface numbers current | pass | carried from the ready record of 2027-01-01: PremadeGroupsFilterExtension.toc:1 `120107`, shape matches roster `retail`; `retail=120107` was given by the chain; badge Midnight 12.1.7 matches |
| releasing-§2.B6 | Quirks catalogs current | pass | carried from the ready record of 2027-01-01: docs/midnight-quirks.md present, stamped v2.154.0; no docs/forever-quirks.md, and none expected |
| releasing-§2.B7 | Dual-client load check | n/a | carried from the ready record of 2027-01-01: roster Clients is Retail only |
| releasing-§2.B8 | No smoke debt since the tag | pass | carried from the ready record of 2027-01-01: 14 checks new or changed since 2.2.0-release, all cleared: 10 on the owner's word of 2027-01-01 (b1e3b4a), 4 earlier (list below) |
| releasing-§2.B9 | No open critical or high bug | pass | `gh issue list --repo tusharsaxena/PremadeGroupsFilterExtension --state open --label bug` with `severity:critical`, then `severity:high`: both list nothing |
| releasing-§2.B10 | Schema change has an upgrade test | n/a | carried from the ready record of 2027-01-01: `schema.changed` false: SCHEMA_VERSION 3 at the tag and at HEAD (core/Database.lua:10). `window.toolScale` is a new key with a default |
| releasing-§2.B11 | Changed hot paths have a fresh capture | n/a | carried from the ready record of 2027-01-01: no hot path changed, and the addon holds the performance-§12 exemption (docs/ARCHITECTURE.md:436); note below |
| releasing-§2.B12 | Version named everywhere | pass | `PremadeGroupsFilterExtension.toc` and the README Version History top row (2027-01-02) say 2.3.0, and so does `core/PGFE.lua:12` |
| releasing-§2.B13 | No doc drift outside the README | pass | Only the files changed since the ready record were looked at, 7 of them: each change is the version number (and its release date), the README row. None misstates the code |
| releasing-§2.B14 | CurseForge page matches the repo | pass | The live project, read on authors.curseforge.com after the last save, against master at 436c506c: all 19 fields `same` (`preview` false) |
| releasing-§2.B15 | Test and sim data re-looked at | pass | carried from the ready record of 2027-01-01: docs/automated-tests/20270101-025814/ANALYSIS.md, *Preview and simulation data*: Current. docs/test-sim/2026-12-31-2/03_FIX_LIST.md has no open row, so no P1 |
| releasing-§2.B16 | README passes the README check | pass | carried from the ready record of 2027-01-01: README.md is byte for byte the file checked at 6113eb3 earlier today, against the same standard v2.154.0: 205 lines, no finding; the counter's rows are below |
| releasing-§2.B17 | No open MUST deviation at Medium or above | pass | carried from the ready record of 2027-01-01: docs/audits/2026-12-31-2/02_DEVIATIONS.md (standard v2.154.0): 0 High, 0 Medium, 3 Low, and all three Low rows are closed (below) |
| releasing-§2.B18 | The log can explain a bug, no unsafe line | pass | carried from the ready record of 2027-01-01: docs/debug-coverage/2026-12-31-2/03_FIX_LIST.md: nothing to fix, plan closed; `holds --step debug` prints `holds`. The last built row was read at HEAD: modules/Diagnostics.lua:81, :89 and :96 |
| releasing-§2.W1 | Older smoke debt | warn | carried from the ready record of 2027-01-01: 5 checks, all blank (list below) |
| releasing-§2.W2 | Open lesser bugs and enhancements | warn | carried from the ready record of 2027-01-01: medium and low bugs: 0. Enhancements: 3 (#29 leader blocklist import and export, #2 PvP support, #1 Raid support) |
| releasing-§2.W3 | Screenshots older than the look | warn | carried from the ready record of 2027-01-01: The images date from 2026-12-27 and the captures behind them from 2026-12-13; a5cd52d touched only showcase.json there. Since then 407e074 changed the panel's dropdown arrows, a5cd52d renamed its first checkbox, and 74f3362 and b31f2b6 changed settings rows. Showcase: captured at 4aa7a82 (2026-12-13), 50 UI commits since. Re-run /dev-copilot:wow-screenshot-showcase to refresh the screenshots. |
| releasing-§2.W4 | Nothing for players changed | pass | carried from the ready record of 2027-01-01: `pkgmeta.nothing_for_players` false |
| releasing-§2.W5 | Seed lists against the current build | n/a | carried from the ready record of 2027-01-01: no docs/validate-seeds.md |
| releasing-§2.W6 | Open MUST deviations graded Low | pass | carried from the ready record of 2027-01-01: none open: PGE-59, PGE-60 and PGE-61 are closed |
| releasing-§2.W7 | Noisy debug output, and small gaps | pass | carried from the ready record of 2027-01-01: no open row in this addon. Counts: 102 lines in a normal session, 0 in a steady state, 55 in the report. One LibKa0s row (libs/LibKa0s/Schema.lua:739) was reported upstream |

## B13: the files changed since the ready record

- `PremadeGroupsFilterExtension.toc`
- `README.md`
- `core/PGFE.lua`
- `docs/ARCHITECTURE.md`
- `tests/test_disabled.lua`
- `tests/test_setup.lua`
- `tests/test_slash.lua`
