# PremadeGroupsFilterExtension: pre-release checklist, 2026-12-26

Standard v2.142.0 (fetched STANDARDS.md names v2.142.0; sections read from the sibling WowAddonStandards
checkout, clean, HEAD 10ff37b = `git ls-remote origin master`). Re-run of releasing-§4 step 7 after the
owner's 2.2.0 re-version: the re-version commit is on master and pushed, so B4's bump half, B12, B14 and
B15 evaluate against it.

Last release: 2.1.0-release (2026-12-17), 56 commits since. HEAD 3cabf32 on master.

| Id | Check | State | Evidence |
|---|---|---|---|
| releasing-§2.B1 | Clean, current default branch | pass | on master (default); porcelain empty (record left out); `git fetch` ok, 0 ahead / 0 behind origin/master |
| releasing-§2.B2 | Vendored LibKa0s is the newest tag | pass | CLAUDE.md:73 v1.142.0 = newest remote tag v1.142.0 |
| releasing-§2.B3 | Standard reference current | pass | three places present (TOC X-Standard, README badge, CLAUDE.md); docs/midnight-quirks.md stamp v2.142.0 = current (`standard.stamps_current: true`) |
| releasing-§2.B4 | Four-suite battery | pass | check: `ka0s-bounded lua tests/run.lua` 709 passed, 0 failed, 1 skipped (710), the same with `--jobs auto` 709/0/1 (16 shards); `ka0s-bounded luacheck .` 0 warnings / 0 errors in 84 files. bump: docs/automated-tests/20261226-134107/manifest.json (release 2.2.0, at 1fe5e26, clean, committed in 3cabf32): lint, tests, perf, complexity all `pass`, complexity warnings 0, blindFiles 0, verdict green |
| releasing-§2.B5 | Interface numbers current | pass | PremadeGroupsFilterExtension.toc `120107`, shape matches roster `Retail`; 120107 confirmed by the owner (`interface=120107`); badge Midnight 12.1.7 matches (`badges_match: true`) |
| releasing-§2.B6 | Quirks catalogs current | pass | docs/midnight-quirks.md expected, present, stamped v2.142.0; no forever-quirks.md (not expected, none present) |
| releasing-§2.B7 | Dual-client load check | n/a | roster Clients `Retail` |
| releasing-§2.B8 | No smoke debt since the tag | pass | 7 checks new since 2.1.0-release, all cleared; `smoke.blocking` empty |
| releasing-§2.B9 | No open critical/high bug | pass | `timeout 30 gh issue list --repo tusharsaxena/PremadeGroupsFilterExtension --state open --label bug --label severity:critical` and `severity:high`: both empty |
| releasing-§2.B10 | Schema change has an upgrade test | n/a | `schema.changed: false`; core/Database.lua:10 SCHEMA_VERSION 3 at tag and HEAD |
| releasing-§2.B11 | Changed hot paths have a fresh capture | n/a | performance-§12 no-combat-path exemption held (docs/performance.md:3, docs/ARCHITECTURE.md Documented deviations); both bumps changed only `NS.version` (core/PGFE.lua:12) |
| releasing-§2.B12 | Version named everywhere | pass | PremadeGroupsFilterExtension.toc:7 `## Version: 2.2.0`; README.md:189 top row `2.2.0 \| 2026-12-26`; core/PGFE.lua:12 `NS.version = "2.2.0"`; docs/ARCHITECTURE.md:41 `State at v2.2.0`; CLAUDE.md:43-44 names the 2.2.0 release run (20261226-134107); the README's only version badge is CurseForge's live one |
| releasing-§2.B13 | No doc drift outside the README | pass | report-only analysis below: no finding |
| releasing-§2.B14 | CurseForge page matches the repo | pass | published (TOC X-Curse-Project-ID 1736636); docs/curseforge.json at HEAD; Ka0sAddonsCommonTasks/docs/2026-12-26-RELEASE/CF_SYNC.md, *Second pass, after every addon was re-versioned to 2.2.0*: the lead's apply after the push, save PUT answered 200 carrying the 2.2.0 row, the public page shows `2.2.0 2026-12-26`, name/slug/summary equal the repo, no other managed source changed since the 2026-12-24/25 sync. No browser opened by this run |
| releasing-§2.B15 | Test and sim re-look | pass | docs/automated-tests/20261226-134107/ANALYSIS.md:71 `## Preview and simulation data`, :73 Refreshed (carried from the 2.1.1 run, from the re-look bundle docs/test-sim/2026-12-26/, TS3-1 99430af) |
| releasing-§2.B16 | README passes wow-readme check | pass | README.md 202 lines, no finding; Usage outline below |
| releasing-§2.W1 | Older smoke debt | warn | 5 checks (below) |
| releasing-§2.W2 | Open lesser bugs and enhancements | warn | bugs medium/low: 0; enhancements 3: #29 Leader blocklist import and export, #2 PvP support, #1 Raid support |
| releasing-§2.W3 | Screenshots older than the look | warn | media/screenshots last 2026-12-13; 65212de (panel and console title read "Premade Groups Filter Extension", no Ka0s) and 398f5fc (Blocked Leaders page rows through the virtual list). Fix: `/dev-copilot:wow-screenshot-showcase` |
| releasing-§2.W4 | Nothing for players changed | pass | `pkgmeta.nothing_for_players: false` |

## B8: checks new since 2.1.0-release (all cleared)

PANEL-9 :130, DIAG-6 :295, DIAG-7 :300, DIAG-8 :313, APPLY-22 :529 (why: id line changed since tag),
BLOCK-10 :713, BLOCK-11 :733 (docs/smoke-tests.md; why: new since tag unless stated).

## W1: older open checks (docs/smoke-tests.md, all blank Results)

- Panel: PANEL-6 :108
- Apply panel tooltips and edges: APPLY-27 :558, APPLY-28 :573, APPLY-30 :592
- Clear: APPLY-29 :585

## B11 note

modules/Blocklist.lua `IsBlocked` (452bb48, the IsEmpty fast path) runs inside the search-entry tooltip
fill (hooked on `LFGListUtil_SetSearchEntryTooltip`); the change is behavior-equivalent. The row is n/a
because the addon holds the performance-§12 exemption, not because no tooltip code changed. The only new
OnUpdate is the debug-gated long-frame watch (core/DebugLogSetup.lua, libs/LibKa0s/DebugLogTiming.lua:201-216).
No perf bundle exists (exempt).

## B13: report-only sync-docs analysis

- Since the record commit 1fe5e26 only the re-version 3cabf32 landed: TOC, README Version History row, `NS.version`, CLAUDE.md:43-44 (newest automated-test record `docs/automated-tests/20261226-134107/`, the release run for 2.2.0), docs/ARCHITECTURE.md:41 (`State at v2.2.0`), test literals, the 20261226-134107 bundle and its RESULTS.md row (docs/automated-tests/RESULTS.md:35). The same places the 2.1.1 bump rolled; none left at 2.1.1. docs/ARCHITECTURE.md:46 "Added in 2.1.0" and docs/performance.md:90 "Measured ... at v2.1.0" are dated history and stay true. docs/automated-tests/README.md:12 `--release 0.1.0` is the scaffold's syntax example (unchanged since 5939cc7, never rolled by a bump), not a version claim.
- Count claims: README Tests badge 709/709 = docs/test-cases.md Totals 709 = the release run's 709 passed.
- Command parity: docs/slash-dispatch.md covers every NS.COMMANDS verb (settings/Slash.lua:46).
- Comment and doc path citations: unchanged since the earlier run; unresolved path tokens name files in Premade Groups Filter, LibKa0s or the standard, or retired files named as retired. No in-repo citation past end of file.

## B16: wow-readme check (README.md, 202 lines)

| Rule | Result | Findings |
|---|---|---|
| Section order | pass | |
| No logo | pass | |
| H1 (item 1) | pass | `# Premade Groups Filter Extension (Retail)` |
| Badge row, keep-in-sync (item 2, #59) | pass | Midnight 12.1.7, CF 1736636, Tests 709/709 |
| Description and clients sentence (item 3) | pass | "Retail only." plus reason |
| Usage (item 5, #148) | pass | outline below |
| How it works (item 6) | pass | `## How the filtering works` |
| FAQ, Troubleshooting (items 7, 8) | pass | report row present |
| Reporting a bug (item 9) | pass | |
| Issues (item 10) | pass | |
| Version History (item 11) | pass | top row 2.2.0 (2026-12-26) = TOC, bulleted highlights; the 2.1.1 row was retitled, not left beside it |
| Credits (item 12), no inventory (#58) | pass | PGF credit, Open Iconic |
| Screenshots (item 4) | pass | 3 images |
| No numbered lists, no placeholders | pass | the 2.2.0 row carries neither |
| Slash parity (slash-commands-§4) | pass | all player verbs named; config named beside the bare `/pgfe` (README.md:128); settings CLI and version left to help by owner ruling 2026-12-26 |
| Links resolve | pass | #reporting-a-bug |
| De-AI (check mode) | pass | nothing plainly generated |

Usage outline (unchanged by the re-version; the README diff since 1fe5e26 is the Version History row label):

| # | Sub-section | Words |
|---|---|---|
| — | (lead) | 0 |
| 1 | Getting started | 262 |
| 2 | Presets | 93 |
| 3 | Server regions | 54 |
| 4 | The leader blocklist | 145 |
| 5 | Test mode | 88 |
| 6 | Skins | 229 |
| — | (configuration line, README.md:128) | 25 |
| | **Total** (target about 1250, cap 1500) | 896 |

## Commits since 2.1.0-release

See 03_VERSION.md.
