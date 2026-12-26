# PremadeGroupsFilterExtension: pre-release checklist, 2026-12-26

Standard v2.142.0 (sibling WowAddonStandards checkout, clean, HEAD 10ff37b = origin/master). Run as
`/dev-copilot:bump-version` Step 0b: B4, B12 and B15 are owed to later steps of the bump.

Last release: 2.1.0-release (2026-12-17), 53 commits since. HEAD 6352246 on master.

| Id | Check | State | Evidence |
|---|---|---|---|
| releasing-§2.B1 | Clean, current default branch | pass | on master (default); porcelain empty (record left out); `git fetch` ok, 0 ahead / 0 behind origin/master |
| releasing-§2.B2 | Vendored LibKa0s is the newest tag | pass | CLAUDE.md:73 v1.142.0 = newest remote tag v1.142.0 |
| releasing-§2.B3 | Standard reference current | pass | three places present (TOC X-Standard, README badge, CLAUDE.md); docs/midnight-quirks.md stamp v2.142.0 = current (`standard.stamps_current: true`, restamped in 79b3af5) |
| releasing-§2.B4 | Four-suite battery | owed — Step 2 | bump-version's battery decides both halves; commit gate not run here |
| releasing-§2.B5 | Interface numbers current | pass | PremadeGroupsFilterExtension.toc `120107`, shape matches roster `Retail`; 120107 confirmed by the owner (`interface=120107`, 00_PLAN.md of the 2026-12-26 release); badge Midnight 12.1.7 matches (`badges_match: true`) |
| releasing-§2.B6 | Quirks catalogs current | pass | docs/midnight-quirks.md expected, present, stamped v2.142.0; no forever-quirks.md (not expected, none present) |
| releasing-§2.B7 | Dual-client load check | n/a | roster Clients `Retail` |
| releasing-§2.B8 | No smoke debt since the tag | pass | 7 checks new since 2.1.0-release, all cleared; `smoke.blocking` empty |
| releasing-§2.B9 | No open critical/high bug | pass | `timeout 30 gh issue list --repo tusharsaxena/PremadeGroupsFilterExtension --state open --label bug --label severity:critical` and `severity:high`: both empty |
| releasing-§2.B10 | Schema change has an upgrade test | n/a | `schema.changed: false`; core/Database.lua:10 SCHEMA_VERSION 3 at tag and HEAD |
| releasing-§2.B11 | Changed hot paths have a fresh capture | n/a | performance-§12 no-combat-path exemption held (docs/performance.md:3, docs/ARCHITECTURE.md Documented deviations) |
| releasing-§2.B12 | Version named everywhere | owed — Step 4 | TOC and README top row both 2.1.0 until the bump |
| releasing-§2.B13 | No doc drift outside the README | pass | report-only analysis below: no finding |
| releasing-§2.B14 | CurseForge page matches the repo | owed — after the bump (/dev-copilot:wow-update-curseforge-project apply) | published (TOC X-Curse-Project-ID 1736636); docs/curseforge.json present at HEAD; evaluated once the bump commit is on master and pushed |
| releasing-§2.B15 | Test and sim re-look | owed — Step 1b | asked and recorded by bump-version Step 1b |
| releasing-§2.B16 | README passes wow-readme check | pass | README.md 201 lines, no finding; Usage outline below |
| releasing-§2.W1 | Older smoke debt | warn | 5 checks (below) |
| releasing-§2.W2 | Open lesser bugs and enhancements | warn | bugs medium/low: 0; enhancements 3: #29 Leader blocklist import and export, #2 PvP support, #1 Raid support |
| releasing-§2.W3 | Screenshots older than the look | warn | media/screenshots last 2026-12-13; 65212de (panel and console title read "Premade Groups Filter Extension", no Ka0s) and 398f5fc (Blocked Leaders page rows through the virtual list). Fix: `/dev-copilot:wow-screenshot-showcase` |
| releasing-§2.W4 | Nothing for players changed | pass | `pkgmeta.nothing_for_players: false` |

## B8: checks new since 2.1.0-release (all cleared)

PANEL-9 :130, DIAG-6 :295, DIAG-7 :300, DIAG-8 :313, APPLY-22 :529, BLOCK-10 :713, BLOCK-11 :733
(docs/smoke-tests.md; why: new since tag).

## W1: older open checks (docs/smoke-tests.md, all blank Results)

- Panel: PANEL-6 :108 (Result :115)
- Apply panel tooltips and edges: APPLY-27 :558, APPLY-28 :573, APPLY-30 :592
- Clear: APPLY-29 :585

## B11 note

modules/Blocklist.lua `IsBlocked` (452bb48, the IsEmpty fast path) runs inside the search-entry tooltip
fill (modules/Blocklist.lua:244-259, hooked on `LFGListUtil_SetSearchEntryTooltip`); the change is
behavior-equivalent. The row is n/a because the addon holds the performance-§12 exemption, not because no
tooltip code changed. The only new OnUpdate is the debug-gated long-frame watch (core/DebugLogSetup.lua,
libs/LibKa0s/DebugLogTiming.lua:201-216). No perf bundle exists (exempt).

## B13: report-only sync-docs analysis

- Docs last synced by SD-FIN-10 (2f6c35f, 2026-12-25); since then README.md changed (9553296, aafe90b, 105390a), which is B16's; 79b3af5 restamped the quirks catalog; 99430af amended three smoke rows to the panel's bare-name title, which matches locales/enUS.lua since 65212de (DIAG-6).
- Count claims: README Tests badge 709/709 = docs/test-cases.md Totals 709.
- Command parity: docs/slash-dispatch.md covers every NS.COMMANDS verb (settings/Slash.lua:46).
- Comment and doc path citations: unresolved path tokens name files in Premade Groups Filter (UI/Dialog.lua and the like, core/PGFBridge.lua), LibKa0s or the standard, or retired files named as retired (core/SkinSetup.lua:75). No in-repo citation past end of file.

## B16: wow-readme check (README.md, 201 lines)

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
| Version History (item 11) | pass | top row 2.1.0 = TOC |
| Credits (item 12), no inventory (#58) | pass | PGF credit, Open Iconic |
| Screenshots (item 4) | pass | 3 images |
| No numbered lists, no placeholders | pass | |
| Slash parity (slash-commands-§4) | pass | all player verbs named; config named beside the bare `/pgfe` (README.md:128); settings CLI, version excluded by owner ruling 2026-12-26 |
| Links resolve | pass | #reporting-a-bug |
| De-AI (check mode) | pass | nothing plainly generated |

Usage outline:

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
