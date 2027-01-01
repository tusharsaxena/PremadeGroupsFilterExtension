# PremadeGroupsFilterExtension: release checklist, 2027-01-01

Last release: 2.2.0-release (2026-12-26), 87 commits since (79 without merges). HEAD 3ae217f on feat/2026-12-30-pre-release.
Moment: check. Standard v2.154.0, fetched from its default branch.

| Id | Check | State | Evidence |
|---|---|---|---|
| releasing-§2.B1 | Clean, current branch | pass | `git status --porcelain` empty; after `git fetch`, `git rev-list --count HEAD..origin/master` prints 0. HEAD is on feat/2026-12-30-pre-release, which is allowed before the bump |
| releasing-§2.B2 | Vendored LibKa0s is the newest tag | pass | CLAUDE.md:57 names v1.152.0, the newest remote tag; payload byte-identity passed in the gate at this HEAD (B4) |
| releasing-§2.B3 | Standard reference current | pass | all three places present; docs/midnight-quirks.md stamped v2.154.0, the current version |
| releasing-§2.B4 | Four-suite battery | pass | Quick gate at 3ae217f: `lua tests/run.lua` 745 passed, 0 failed, 1 skipped; the same with `--jobs 4` (the machine was shared, so 4 shards stood in for `auto`) 745 passed, 0 failed, 1 skipped; `ka0s-bounded luacheck .` 0 warnings / 0 errors in 84 files. The skip is the diagnostics opt-out case, which does not apply to this addon. Battery: docs/automated-tests/20270101-025814/manifest.json, release 2.3.0: four suites pass, 0 failed, 0 functions above CCN 15, blindFiles 0, crashedFiles 0; `holds --step tests --version 2.3.0` prints `holds` |
| releasing-§2.B5 | Interface numbers current | pass | PremadeGroupsFilterExtension.toc:1 `120107`, shape matches roster `retail`; `retail=120107` was given by the chain; badge Midnight 12.1.7 matches |
| releasing-§2.B6 | Quirks catalogs current | pass | docs/midnight-quirks.md present, stamped v2.154.0; no docs/forever-quirks.md, and none expected |
| releasing-§2.B7 | Dual-client load check | n/a | roster Clients is Retail only |
| releasing-§2.B8 | No smoke debt since the tag | pass | 14 checks new or changed since 2.2.0-release, all cleared: 10 on the owner's word of 2027-01-01 (b1e3b4a), 4 earlier (list below) |
| releasing-§2.B9 | No open critical or high bug | pass | `gh issue list --repo tusharsaxena/PremadeGroupsFilterExtension --state open --label bug` with severity:critical and with severity:high: both empty |
| releasing-§2.B10 | Schema change has an upgrade test | n/a | `schema.changed` false: SCHEMA_VERSION 3 at the tag and at HEAD (core/Database.lua:10). `window.toolScale` is a new key with a default |
| releasing-§2.B11 | Changed hot paths have a fresh capture | n/a | no hot path changed, and the addon holds the performance-§12 exemption (docs/ARCHITECTURE.md:436); note below |
| releasing-§2.B12 | Version named everywhere | owed | after the bump; TOC and README top row read 2.2.0 today |
| releasing-§2.B13 | No doc drift outside the README | pass | The two findings of this morning's first record are fixed by 12788ee, read at HEAD in docs/panel-chrome.md:80-83 and docs/scope.md:48-50 against modules/Blocklist.lua:271-277 and modules/Apply.lua:118-150. No code changed since that full analysis; the other lines 12788ee changed (docs/scope.md, docs/settings-panel.md, docs/schema.md) agree with modules/Apply.lua:142-150 |
| releasing-§2.B14 | CurseForge page matches the repo | owed | docs/curseforge.json is at HEAD and parses; the page is owed after the bump (`/dev-copilot:wow-update-curseforge-project apply`) |
| releasing-§2.B15 | Test and sim data re-looked at | pass | docs/automated-tests/20270101-025814/ANALYSIS.md, *Preview and simulation data*: Current. docs/test-sim/2026-12-31-2/03_FIX_LIST.md has no open row, so no P1 |
| releasing-§2.B16 | README passes the README check | pass | README.md is byte for byte the file checked at 6113eb3 earlier today, against the same standard v2.154.0: 205 lines, no finding; the counter's rows are below |
| releasing-§2.B17 | No open MUST deviation at Medium or above | pass | docs/audits/2026-12-31-2/02_DEVIATIONS.md (standard v2.154.0): 0 High, 0 Medium, 3 Low, and all three Low rows are closed (below) |
| releasing-§2.B18 | The log can explain a bug, no unsafe line | pass | docs/debug-coverage/2026-12-31-2/03_FIX_LIST.md: nothing to fix, plan closed; `holds --step debug` prints `holds`. The last built row was read at HEAD: modules/Diagnostics.lua:81, :89 and :96 |
| releasing-§2.W1 | Older smoke debt | warn | 5 checks, all blank (list below) |
| releasing-§2.W2 | Open lesser bugs and enhancements | warn | medium and low bugs: 0. Enhancements: 3 (#29 leader blocklist import and export, #2 PvP support, #1 Raid support) |
| releasing-§2.W3 | Screenshots older than the look | warn | The images date from 2026-12-27 and the captures behind them from 2026-12-13; a5cd52d touched only showcase.json there. Since then 407e074 changed the panel's dropdown arrows, a5cd52d renamed its first checkbox, and 74f3362 and b31f2b6 changed settings rows. Showcase: captured at 4aa7a82 (2026-12-13), 50 UI commits since. Re-run /dev-copilot:wow-screenshot-showcase to refresh the screenshots. |
| releasing-§2.W4 | Nothing for players changed | pass | `pkgmeta.nothing_for_players` false |
| releasing-§2.W5 | Seed lists against the current build | n/a | no docs/validate-seeds.md |
| releasing-§2.W6 | Open MUST deviations graded Low | pass | none open: PGE-59, PGE-60 and PGE-61 are closed |
| releasing-§2.W7 | Noisy debug output, and small gaps | pass | no open row in this addon. Counts: 102 lines in a normal session, 0 in a steady state, 55 in the report. One LibKa0s row (libs/LibKa0s/Schema.lua:739) was reported upstream |

The fetched list has no id the command does not describe, and none is retired.

## B8: checks new or changed since 2.2.0-release

- PANEL-10 docs/smoke-tests.md:142: cleared 2027-01-01 (new since tag)
- PANEL-11 docs/smoke-tests.md:146: cleared 2027-01-01 (new since tag)
- DIAG-9 docs/smoke-tests.md:331: cleared 2027-01-01 (new since tag)
- DIAG-10 docs/smoke-tests.md:342: cleared 2027-01-01 (new since tag)
- DIAG-11 docs/smoke-tests.md:352: cleared 2027-01-01 (new since tag)
- FADE-11 docs/smoke-tests.md:442: cleared 2026-12-29 (new since tag)
- FADE-12 docs/smoke-tests.md:450: cleared 2026-12-29 (new since tag)
- FADE-13 docs/smoke-tests.md:455: cleared 2027-01-01 (new since tag)
- APPLY-15 docs/smoke-tests.md:531: cleared 2026-10-10 (id line changed since tag)
- APPLY-21 docs/smoke-tests.md:572: cleared 2026-10-10 (id line changed since tag)
- APPLY-34 docs/smoke-tests.md:683: cleared 2027-01-01 (new since tag)
- BLOCK-14 docs/smoke-tests.md:804: cleared 2027-01-01 (new since tag)
- BLOCK-15 docs/smoke-tests.md:811: cleared 2027-01-01 (new since tag)
- SKIN-62 docs/smoke-tests.md:1290: cleared 2027-01-01 (new since tag)

## B11: hot paths

The base is 2.2.0-release; there is no perf bundle (exempt). No changed line in the addon's own files or in libs/LibKa0s/
sets or changes an `OnUpdate`, a combat event handler or a tooltip fill that runs in this addon. New library code has a
header and hint for tooltip blocks (TooltipBlockRoles.lua), which this addon does not use, and mouse handlers on charts and
save boxes, which it does not draw. modules/EnvInject.lua's per-result hook gained one check that returns at once while
debug logging is off; it runs during a Group Finder search and is none of the three kinds.

## B13: how it was read

The full report-only analysis ran at 6113eb3 earlier today. Nothing outside docs/ has changed since. The
record before this one read what did change: the four documents of 12788ee, line by line against the code, and the `Result:`
lines of docs/smoke-tests.md. Since that record only this folder changed, so its reading stands.

Listed, not counted: `Blocklist.LeaderOf`, `Settings.BlocklistPage` and `Settings.BlocklistList` are called only by the
tests. The table of figures in docs/performance.md is dated 2026-12-20 and says so; this release's figures are in the battery.

## B16: README check (README.md, 205 lines)

| Rule | Result |
|---|---|
| H1, badge row, linked badges, keep-in-sync | pass (12.1.7, 745/745) |
| Section order, no logo, description, clients sentence | pass |
| Usage split, budgets, headings, skin sentence, configuration line | pass |
| How it works, FAQ, Troubleshooting, Reporting a bug, Issues | pass |
| Version History, Credits, no library inventory | pass (top row 2.2.0 = TOC) |
| No numbered lists, no placeholders, slash parity, links | pass |
| De-AI, check mode | pass, nothing plainly generated |

| Usage part | Words |
|---|---|
| (lead) | 0 |
| Getting started | 264 |
| Presets | 93 |
| Server regions | 54 |
| The leader blocklist | 145 |
| Test mode | 88 |
| Skins | 262 |
| (configuration line, README.md:130) | 25 |
| **Total** | 931 |

## B17, W6: the audit's rows, closed

- PGE-59, c5e99a5: read at tests/perf.lua:427-428, which gives the measured figures, the date and the library version
- PGE-60, 15f0af5: read at docs/ARCHITECTURE.md:439, the register row for the two number boxes
- PGE-61, 12d60d7: read at docs/panel-chrome.md:65, which counts two number boxes; docs/smoke-tests.md APPLY-15 agrees

## W1: older open checks (docs/smoke-tests.md, all blank)

PANEL-6 :109, APPLY-27 :611, APPLY-28 :626, APPLY-29 :638, APPLY-30 :645

## Commits since 2.2.0-release

See 03_VERSION.md.
