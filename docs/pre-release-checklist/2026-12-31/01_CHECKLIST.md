# PremadeGroupsFilterExtension: release checklist, 2026-12-31

Last release: 2.2.0-release (2026-12-26), 25 commits since. HEAD 980a084 on feat/2026-12-30-pre-release.
Moment: check. Standard v2.153.1, fetched from its default branch.

| Id | Check | State | Evidence |
|---|---|---|---|
| releasing-§2.B1 | Clean, current branch | pass | `git status --porcelain` empty; after `git fetch`, `git rev-list --count HEAD..origin/master` prints 0. HEAD is on feat/2026-12-30-pre-release, 7 commits ahead of origin/master, which is allowed before the bump |
| releasing-§2.B2 | Vendored LibKa0s is the newest tag | pass | CLAUDE.md:74 names v1.150.0 = newest remote tag; payload byte-identity ran inside B4's gate |
| releasing-§2.B3 | Standard reference current | pass | all three places present; docs/midnight-quirks.md stamped v2.153.1 = current |
| releasing-§2.B4 | Four-suite battery | block | Quick gate at HEAD green: `ka0s-bounded lua tests/run.lua` 718 passed, 0 failed, 1 skipped; `--jobs auto` the same (16 shards); `ka0s-bounded luacheck .` 0 warnings / 0 errors in 84 files. No release bundle: `prerelease.py holds --step tests --version 2.3.0` prints "there is no release battery for 2.3.0 under docs/automated-tests/". The tests step's trial was green on all four suites, but it was held back for DC-1, DC-2 and DC-3 (ids below) |
| releasing-§2.B5 | Interface numbers current | pass | PremadeGroupsFilterExtension.toc `120107`, shape matches roster `retail`; `retail=120107` was given by the chain, and the owner confirmed the same number on 2026-12-26; badge Midnight 12.1.7 matches |
| releasing-§2.B6 | Quirks catalogs current | pass | docs/midnight-quirks.md present, stamped v2.153.1; no docs/forever-quirks.md, and none expected |
| releasing-§2.B7 | Dual-client load check | n/a | roster Clients is Retail only |
| releasing-§2.B8 | No smoke debt since the tag | block | 3 checks new since 2.2.0-release: FADE-11 and FADE-12 cleared; FADE-13 (docs/smoke-tests.md:421, Result :426) blank |
| releasing-§2.B9 | No open critical or high bug | pass | `gh issue list --repo tusharsaxena/PremadeGroupsFilterExtension --state open --label bug` with severity:critical and with severity:high: both empty |
| releasing-§2.B10 | Schema change has an upgrade test | n/a | `schema.changed` false: SCHEMA_VERSION 3 at the tag and at HEAD (core/Database.lua:10). `window.toolScale` is a new key with a default |
| releasing-§2.B11 | Changed hot paths have a fresh capture | n/a | no hot path changed, and the addon holds the performance-§12 exemption (docs/ARCHITECTURE.md:434, docs/performance.md:3); note below |
| releasing-§2.B12 | Version named everywhere | owed | after the bump; TOC and README top row read 2.2.0 today |
| releasing-§2.B13 | No doc drift outside the README | block | 12 open findings, each already a question (list below) |
| releasing-§2.B14 | CurseForge page matches the repo | owed | docs/curseforge.json is at HEAD and parses; the page is owed after the bump (`/dev-copilot:wow-update-curseforge-project apply`) |
| releasing-§2.B15 | Test and sim data re-looked at | block | the re-look is done (docs/test-sim/2026-12-30/03_FIX_LIST.md:3, no P1 and no P2), but the row is read from the release battery's ANALYSIS.md, which B4 says does not exist yet |
| releasing-§2.B16 | README passes the README check | block | one finding: README.md:125 never names the Tool window scale setting (question README:Tool window scale). Every other rule passes; table below |
| releasing-§2.B17 | No open MUST deviation at Medium or above | pass | docs/audits/2026-12-30/02_DEVIATIONS.md (standard v2.153.1): 0 High, 0 Medium, 6 Low |
| releasing-§2.B18 | The log can explain a bug, no unsafe line | block | docs/debug-coverage/2026-12-30/ still covers the tree (`holds`). Open: DC-1, DC-2, DC-3, and audit row PGE-57, which 03_FIX_LIST.md:5-8 counts as blocking too. Read again at HEAD: none is changed, and docs/debug.md has no `## Not traced on purpose` |
| releasing-§2.W1 | Older smoke debt | warn | 5 checks, all blank (list below) |
| releasing-§2.W2 | Open lesser bugs and enhancements | warn | medium and low bugs: 0. Enhancements: 3 (#29 leader blocklist import and export, #2 PvP support, #1 Raid support) |
| releasing-§2.W3 | Screenshots older than the look | warn | media/screenshots last changed 2026-12-27; b31f2b6 (2026-12-28) added a Tool window scale row to the Window tab. No filter panel drawing changed. Showcase: captured at 4aa7a82 (2026-12-13), 23 UI commits since. Re-run /dev-copilot:wow-screenshot-showcase to refresh the screenshots. |
| releasing-§2.W4 | Nothing for players changed | pass | `pkgmeta.nothing_for_players` false |
| releasing-§2.W5 | Seed lists against the current build | n/a | no docs/validate-seeds.md. The realm map (defaults/Realms.lua) has its own manual check, last recorded 2026-10-09 |
| releasing-§2.W6 | Open MUST deviations graded Low | warn | 6: PGE-53 to PGE-58; no commit after the audit claims one |
| releasing-§2.W7 | Noisy debug output, and small gaps | warn | 9 open rows in this addon (1 noise, 8 missing) and 1 in LibKa0s; list below. Counts: 85 lines in a normal session, 0 in a steady state, 49 in the report |

Every id described in the command matched the fetched list; none is new or retired.

## B4, B18: the questions the battery waits for

- DC-1 `DEBUG:unsafe:modules/EnvInject.lua:RefreshPlayer`: modules/EnvInject.lua:52, modules/Apply.lua:34 and :88, modules/Blocklist.lua:103, core/PGFE.lua:80
- DC-2 `DEBUG:missing:modules/Panel.lua:UpdateVisibility`: modules/Panel.lua:668
- DC-3 `DEBUG:missing:modules/Season.lua:GetDungeons`: modules/Season.lua:36, :46, :52
- `PGE-57` (B18 only; its own question is marked as not blocking the release): modules/Filters.lua:12

## B8: checks new since 2.2.0-release

- FADE-11 docs/smoke-tests.md:408: cleared (new since tag)
- FADE-12 docs/smoke-tests.md:416: cleared (new since tag)
- FADE-13 docs/smoke-tests.md:421: blank (new since tag)

## B11: hot paths

The base is 2.2.0-release; there is no perf bundle (exempt). The addon's own changed files are core/PGFE.lua and
core/WidgetsSetup.lua (comments only), defaults/Profile.lua (one new default), settings/OptionsSetup.lua (a comment) and
settings/Panel.lua (the Window rows). In libs/LibKa0s/, the changed lines set or change no `OnUpdate`, event or tooltip-fill
handler; the only handlers added are four mouse `OnEnter` / `OnLeave` ones that show a text tooltip.

## B13: open findings

The docs step ran the full sync-docs analysis at 12c5182. Only the attempt file has changed since, so it was not repeated
whole; the lines below were read again at HEAD and all still stand. That step checked docs/smoke-tests.md by script (verbs,
check ids, paths) and read only its first part in full.

- `PGE-53`: docs/ARCHITECTURE.md:34
- `PGE-54`: docs/ARCHITECTURE.md:370
- `PGE-58`: docs/ARCHITECTURE.md:141
- `DOCS:core/WidgetsSetup.lua:modules/Panel.lua`: core/WidgetsSetup.lua:16
- `DOCS:PremadeGroupsFilterExtension.toc:modules\Panel.lua calls NS.MakeDropdown`: PremadeGroupsFilterExtension.toc:53
- `DOCS:settings/Schema.lua:EllesmereUI skin row`: settings/Schema.lua:8
- `DOCS:settings/Panel.lua:four tabs`: settings/Panel.lua:6
- `DOCS:core/SkinSetup.lua:ONE-SHOT PRIVATE FRAME`: core/SkinSetup.lua:239
- `DEAD:modules/Blocklist.lua:Blocklist.Store`: modules/Blocklist.lua:33
- `DEAD:modules/Blocklist.lua:Blocklist.ForgetEntries`: modules/Blocklist.lua:98
- `DEAD:modules/Presets.lua:Presets.PGF_PART_VERSION`: modules/Presets.lua:76
- `DEAD:core/SkinSetup.lua:NS.SkinPaintAce`: core/SkinSetup.lua:580

Listed, not counted: five more exports have no caller (`NS.SafeRegisterUnitEvent`, `NS.SafeRegisterEvents`,
`NS.MakeCloseButton`, `NS.SKIN`, core/CoreSetup.lua:83-97, and `NS.DebugOnce`, core/DebugLogSetup.lua:167). They pass on the
LibKa0s interface, so the docs step raised no question. The test count agrees everywhere: 718 in docs/test-cases.md:927, in
the README badge and in the gate.

## B16: README check (README.md, 202 lines)

| Rule | Result |
|---|---|
| H1, badge row, linked badges, keep-in-sync | pass (12.1.7, 718/718) |
| Section order, no logo, description, clients sentence | pass |
| Usage split, budgets, headings, skin sentence, configuration line | pass |
| What the addon does today | 1 finding: README.md:125 leaves out Tool window scale |
| How it works, FAQ, Troubleshooting, Reporting a bug, Issues | pass |
| Version History, Credits, no library inventory | pass (top row 2.2.0 = TOC) |
| No numbered lists, no placeholders, slash parity, links | pass |
| De-AI, check mode | pass, nothing plainly generated |

| Usage part | Words |
|---|---|
| (lead) | 0 |
| Getting started | 262 |
| Presets | 93 |
| Server regions | 54 |
| The leader blocklist | 145 |
| Test mode | 88 |
| Skins | 229 |
| (configuration line, README.md:128) | 25 |
| **Total** (cap 1500) | 896 |

## W1: older open checks (docs/smoke-tests.md, all blank)

- PANEL-6 :108, Master controls
- APPLY-27 :577 and APPLY-28 :592, the panel's tooltips
- APPLY-29 :604, Clear puts the dungeon ticks back
- APPLY-30 :611, the panel's edges after a scale change

## W7: open rows that do not block

- `DEBUG:missing:modules/Apply.lua:Run`: modules/Apply.lua:88
- `DEBUG:noise:modules/Apply.lua:OnFiltersToggled`: modules/Apply.lua:126
- `DEBUG:missing:settings/Schema.lua:New:regionColors`: settings/Schema.lua:95
- `DEBUG:missing:core/PGFBridge.lua:Refilter`: core/PGFBridge.lua:243
- `DEBUG:missing:modules/Presets.lua:PruneSelection`: modules/Presets.lua:46
- `DEBUG:missing:core/SkinSetup.lua:MaybeShowSkinPicker`: core/SkinSetup.lua:376
- `DEBUG:missing:diagnostics:pgf`: modules/Diagnostics.lua:25
- `DEBUG:missing:settings/Slash.lua:runTest`: settings/Slash.lua:244
- `DEBUG:missing:modules/EnvInject.lua:Apply`: modules/EnvInject.lua:64
- `DEBUG:unsafe:LibKa0s/Schema.lua:ResetCounted`: libs/LibKa0s/Schema.lua:739

## Commits since 2.2.0-release

See 03_VERSION.md.
