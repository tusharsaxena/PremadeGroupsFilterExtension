# Review findings: Ka0s Premade Groups Filter Extension (2026-12-08)

**Verdict: minor issues.** One High (a correctness bug in the managed-expression merge) should be fixed before the next tag. The tag is also blocked today by the release complexity gate (F-002).

**Resolved scope:** `all`, the whole repository at `ec9ef44` (branch `feat/2026-12-08-collection-sweep`, clean tree). Profile `wow`, kind `addon`, Clients `retail` (`roster_clients.py`). I reviewed the vendored `libs/` and `tests/_kit/` only at the seam (descriptor and stub), as the vendored-code rule requires.

## Measurement run

Every suite below was re-run from scratch on 2026-12-08 through `~/.claude/dev-copilot/bin/ka0s-bounded`. Output went to a scratch path outside the repo, and nothing under `docs/` was regenerated. The addon is Retail-only, so it was measured with the kit's default Retail profile (no `KA0S_KIT_CLIENT=forever`).

| Suite | Result | Command |
|---|---|---|
| luacheck | **pass**: 0 warnings / 0 errors in 77 files | `ka0s-bounded luacheck .` |
| Headless tests | **pass**: 595 passed, 0 failed, 1 skipped, 596 total (exit 0). The skip is `diagnostics contract: an addon that opts out lands the report…`, which is by design: the addon keeps the default `enablesLogging` | `ka0s-bounded lua5.1 tests/run.lua` |
| Test-case inventory | **pass**: fresh `--list` is byte-identical to committed `docs/test-cases.md` after CR normalization (Total **595**) | `ka0s-bounded lua5.1 tests/run.lua --list` > scratch, `diff` vs `docs/test-cases.md` |
| Offline perf | **ran** (exit 0): envNoPR 1.20 api / 80.1 B; envWithPR 0 / 0; envStoodDown 0 / 0; searchRowPaint 5.20 api / 161.3 B; applicantRowPaint 5.20 api / 161.1 B; combatEvents 143 api / 28081.1 B per iteration. Per event: CHALLENGE_MODE_MAPS_UPDATE / COMPLETED / AFFIX_UPDATE 34 api each, PLAYER_ENTERING_WORLD 35, spec events 3, PLAYER_REGEN_DISABLED 0 handlers | `ka0s-bounded lua5.1 tests/perf.lua` |
| Complexity (sighted, kit 68) | **pass (non-gating) with 3 warnings**: 11624 NLOC / 1676 funcs, avg CCN 2.1, max **21**, blindFiles 0, no crashed files. Warned: `Panel.UpdateVisibility` CCN 21 (`modules/Panel.lua:1273`), `build` CCN 16 (`tests/loader.lua:163`), `extent` CCN 18 (`tests/test_skin.lua:214`) | `ka0s-bounded bash tests/_kit/run-automated-tests.sh --suite complexity --no-bundle`; names from the runner's own shadow + `lizard -l lua -L 1500 … -w` in scratch |
| `make test` | not applicable (no root `Makefile`) | n/a |
| Vendor sync, libs | **clean vs the provenance tag**: `libs/LibKa0s/` equals `LibKa0s@v1.124.1:LibKa0s/` apart from the icons this addon deliberately prunes (CLAUDE.md `LibKa0s icons:` lists 12, and 12 `.tga` ship). 109 non-media files both sides, 29 `MAJOR, MINOR` lines both sides. LibKa0s HEAD (`v1.128.0`, `e61a8c7c`) is ahead, which is normal between a release and its re-vendor sweep | `git -C ../LibKa0s archive v1.124.1 LibKa0s testkit` to scratch, then `diff -rq` |
| Vendor sync, kit | **clean vs v1.124.1** (`tests/_kit/` equals `testkit/` at the tag). Kit revision 68 | same |
| Cross-addon class 1 (slash) | **clean**: 40 roots across the 21 roster rows, no duplicate. This addon has `pgfe` and `premadegroupsfilterextension`. No raw `SLASH_*` in any TOC-loaded file | the overlay's two loops, run from the sibling directory, roster derived from `WowAddonStandards/standards/ADDONS.md` |
| Cross-addon class 2 (minors) | **split, expected mid-sweep (not a finding against this addon)**: 19 addons vendor v1.124.1 with one identical minor line. TradeCraft (v1.127.0) and LootHistory (v1.128.0) carry higher minors (`Feed` 5, `ForeverDB` 5, `Recipes` 1, `DIAG_MINOR` 16, `MODEL_MINOR` 8, `ROW_MINOR` 7, …). The bytes differ only where the minors differ, and LibStub always admits the higher one whatever the load order, so the hazard is latent rather than live | provenance loop + minor loop |
| Cross-addon class 3 (payload bytes) | **clean at an equal tag**: reference addon `PremadeGroupsFilterExtension`, no non-icon `diff -rq` line against the 18 other v1.124.1 consumers. CombatTrail additionally ships `media/sounds/callout` (a pruning difference). TradeCraft/LootHistory differ, as class 2 explains | `diff -rq PremadeGroupsFilterExtension/libs/LibKa0s <addon>/libs/LibKa0s` |
| Cross-addon class 4 (`## Interface:`) | **clean per slot**: one Retail value `120105` and one Forever value `16001`. This addon has `120105` plus `AllowLoadGameType: standard` / `ExcludeLoadGameType: camelot`, correct for `retail` | `grep -h '^## Interface:'` over the roster |

**Committed artifacts that disagree with today's run:**

- `docs/automated-tests/RESULTS.md` (newest bundle `20261104-042256`, `ba5a536`, which the runner reports as **73 commits behind HEAD**) records 520/1/521 tests (today 595/1/596), NLOC 10314 (today 11624), 1511 funcs (today 1676), max CCN 18 (today 21), 1 CCN warning (today 3), and `modules/Panel.lua` at 1192 LOC (today 1359). The record is stale, which is not the same as non-compliant, and it is regenerated at release. See F-002 and F-004 for what the drift says.
- `docs/test-cases.md` and the README badge (`Tests-595/595_passing`) agree with today's run.
- `docs/performance.md`'s per-event figures ("34 calls, about 8 KB", "35 calls") agree with today's `combatEvents` breakdown.

**Standards cross-check:** I read the sibling `../WowAddonStandards` checkout at `969d90b`. Its working tree is clean and HEAD equals `ls-remote origin refs/heads/master`. The standard is **v2.127.0** (2026-12-07).

**Upstream findings:** none. I found no defect in `libs/` or `tests/_kit/`.

---

## High

### F-001 [correctness] A trailing inline comment in the player's own expression breaks PGF once Apply wraps it
- **Where:** `modules/Expression.lua:102-103`, the wrapped shape `table.concat({ Expression.MARK_BEGIN, body .. " and (", Expression.MARK_END, user, Expression.MARK_CLOSE, ")" }, "\n")`. Its mirror at `modules/Expression.lua:29-30` (`for line in (text or ""):gmatch("([^\n]+)") do` / `if not line:match("^%s*%-%-") then`) drops only whole-line comments.
- **Problem:** PGF evaluates the expression after `PGF.UI_NormalizeExpression` joins every non-comment line with a single space (PGF `UI/Common.lua:163-176`, read 2026-12-08 from `0xbs/premade-groups-filter@master`). Suppose the player's text ends in a line like `mprating >= 2500 -- my rating`. That works standalone, because the comment is at the end of the joined string. Wrapped, the trailing `--` comments out the extension's closing `)`, which is the next thing on the joined line. `loadstring` then fails.
- **Impact:** PGF raises its `PGF_ERROR_EXPRESSION` syntax popup and stops filtering ("do not filter in case of error", PGF `Modules/Expression.lua:41-44`). The player's working filter turns into an error popup plus unfiltered results the moment they press Apply. `Strip` and `Merge` raise no refusal, and the addon prints `MSG_APPLIED`.
- **Reachability:** any player on a default profile whose existing PGF Advanced Filter Expression has a trailing `-- …` comment on its last non-comment line. It triggers on the Apply button, `/pgfe apply`, or ticking *Use the extension's filters* (which re-runs `Apply.Run`, `modules/Apply.lua:106-113`).
- **Coverage:** none of the 18 `test_expression.lua` cases (`expression: user text is parenthesized so its OR cannot leak`, …) puts an inline comment in user text, so the suite does not claim this path.
- **Fix direction:** refuse before writing, with a new message that names the cause, the same way `damaged`/`toolong` refuse (`modules/Apply.lua:71`). Do not rewrite or strip the player's text: README:87 promises the addon never changes it.

## Medium

### F-002 [complexity] Three functions above CCN 15 block the next tag
- **Where:** `modules/Panel.lua:1273` `function Panel.UpdateVisibility()` (CCN 21, 17 NLOC), `tests/loader.lua:163` `local function build(opts)` (CCN 16), `tests/test_skin.lua:214` `extent` (CCN 18). All three come from today's sighted run, listed in the measurement block.
- **Problem:** the release gate requires `suites.complexity.warnings == 0` (automated-tests-§3, *The release gate*). The committed watch list names only `extent` (CCN 18, disposition "Peel next"). `Panel.UpdateVisibility` and `build` crossed the threshold after `20261104-042256` and appear in no committed record.
- **Impact:** `/dev-copilot:bump-version` refuses the tag until all three are peeled. `UpdateVisibility`'s 21 comes mostly from `and`/`or` defaulting (`docked or alone`, `want and true or false`, the nested ternary on line 1289) rather than tangled flow. That makes it a cheap peel, but it is also the shipped visibility ladder, and no characterization case pins it as a unit.
- **Reachability:** the release process only: the next `/dev-copilot:bump-version`. No runtime effect.

### F-003 [design] The host's reset silently replaces the library's `O.RestoreAllDefaults`
- **Where:** `settings/OptionsSetup.lua:140-141` `for k, v in pairs(host) do` / `O[k] = v`. This copies every host helper over the LibKa0s-Options instance, including `Helpers.RestoreAllDefaults` (`settings/Schema.lua:163`, which re-implements the reset through `pcall(S.ResetCounted, function() db:ResetProfile() end, notGlobal)` at `:166`). That overwrites the library's `function O.RestoreAllDefaults()` (`libs/LibKa0s/Options.lua:978`).
- **Problem:** the library documents its version as "the single 'reset all' implementation… so the two can never diverge". The descriptor still supplies the fields only that implementation reads: `resetProfile = function() PGFE.db:ResetProfile() end` (`settings/OptionsSetup.lua:136`) and `skipRestoreAll = Settings.VetoedFromResetAll` (`:138`). The shadowing is silent, and the copy loop would just as silently replace any library member a future minor adds under a host helper's name. The host path also skips the library's closing `O.RefreshAllPanels()` (`libs/LibKa0s/Options.lua:1011`, the structural refresh) and reaches only `RefreshScalars` through `OnProfileReset`.
- **Impact:** this is anti-pattern #47's "hand-rolling … that a LibKa0s module already provides". A fix to the library's reset (ordering, client gating via `__GateClients`, bracket semantics) never reaches this addon, and no suite goes red to say so. Today's behavior is green (`tests/test_reset.lua`), so this is a maintainability hazard rather than a live bug.
- **Reachability:** any player who uses *Reset all settings* (the General page's Defaults button, the Master controls button, `/pgfe resetall`) runs the host copy, not the library's.

### F-004 [complexity] `modules/Panel.lua` keeps growing inside the on-notice band
- **Where:** `modules/Panel.lua` is 1359 lines (`wc -l`). Scope: authored, tracked Lua, `git ls-files '*.lua' | grep -vE '^(libs/|tests/_kit/)'`. It is the only shipped file in layout-§1's 1000–1500 band.
- **Problem:** the record measured 1192 lines on 2026-11-04, under a disposition of "split the row builders out before it reaches 1500". It has grown by 167 lines since, and it now holds tooltips, row builders, dropdowns, presets, layout/collapse, paint, test mode and event wiring. It also holds the gate-blocking function in F-002.
- **Impact:** at the current growth rate the next feature round reaches the 1500-line cap (a "bug" by layout-§1), and every change to the panel ripples through one file.
- **Reachability:** maintainers only. No runtime effect.

## Low

### F-005 [perf] Season events rebuild a hidden panel's readout and read the season twice
- **Where:** `modules/Panel.lua:1306-1316` `function addon.OnPanelSeasonData()`. It calls `NS.Filters.ApplySmartLevel()` (`:1308`), which reads `NS.Season.GetDungeons()` (`modules/Filters.lua:155`), and then `updateReadout(f)` (`:1315`), which reads it again (`modules/Panel.lua:246`). This happens whether or not the panel is shown.
- **Impact:** today's `combatEvents` scenario measures 34 API calls per season event and about 8 KB (`docs/performance.md` agrees). It is paid on `CHALLENGE_MODE_COMPLETED` as a key ends, with the Group Finder closed.
- **Reachability:** any player whose panel was built this session, on each season-data event. The events are rare, hence Low.

### F-006 [ux] Clear and "filters off" never give back the dungeon selection that Apply replaced
- **Where:** `core/PGFBridge.lua:127-134`. `Bridge.SetDungeons` writes `st["dungeon" .. i] = on` for every row, which unticks rows the player chose. `Apply.Clear` (`modules/Apply.lua:90`) restores only the expression.
- **Impact:** README:74 documents the unticking, but README:48-49 says *Clear* "takes the extension's part back out". The player's own dungeon picks are gone after Apply → Clear, while their expression text comes back exactly.
- **Reachability:** any player with key targeting on (the default, `defaults/Profile.lua` `keyTargeting = true`) who had their own dungeon ticks before pressing Apply.

### F-007 [tests] Two `-- red under:` comments cite moved lines
- **Where:** `tests/test_disabled.lua:193` cites `modules/RegionTags.lua:53`, but the guard `if NS.IsStoodDown() or PremadeRegions then return false end` is at `modules/RegionTags.lua:58`. `tests/test_disabled.lua:423` cites `LauncherSetup:55`, but `isEnabled` is at `core/LauncherSetup.lua:58`.
- **Impact:** the falsification note (testing-§12) points the next reader at the wrong line.
- **Reachability:** a comment. No runtime effect.

### F-008 [ux] A Clear refused in combat says "Cannot apply"
- **Where:** `modules/Apply.lua:37` `if InCombatLockdown() then return "MSG_COMBAT" end`, shared by Run and Clear. `locales/enUS.lua:59` `L.MSG_COMBAT = "Cannot apply in combat."`.
- **Reachability:** any player who presses Clear or types `/pgfe clear` in combat.

### F-009 [naming] The brand string is typed in ten places
- **Where:** `"Ka0s Premade Groups Filter Extension"` appears at `core/CoreSetup.lua:11`, `core/DebugLogSetup.lua:11`, `core/LauncherSetup.lua:51`, `core/SkinSetup.lua:95`, `locales/enUS.lua:75`, `settings/OptionsSetup.lua:111`, `settings/Panel.lua:56`, `settings/SchemaSetup.lua:12`, `settings/Slash.lua:110` and `settings/Slash.lua:137`. Three of these are separate `local BRAND` constants. Census: `git ls-files '*.lua' | grep -vE '^(libs/|tests/)' | xargs grep -n '"Ka0s Premade Groups Filter Extension"'`, which is shipped authored Lua with tests excluded.
- **Reachability:** maintainers only (a rename has to find all ten).

### F-010 [correctness] The `[Init]` summary reports the in-code version, not the TOC's
- **Where:** `core/PGFE.lua:190` passes `tostring(NS.version)`, the literal from `core/PGFE.lua:12` `NS.version = "1.0.0"`. Every other surface uses `NS.Version()` (`core/EnvSetup.lua:23`, TOC first).
- **Impact:** after a TOC-only version bump, the debug log's `[Init]` line and `/pgfe version` disagree.
- **Reachability:** a developer or player reading the debug console after a bump that missed the literal.

### F-011 [perf] Each row paint probes the name twice
- **Where:** `modules/RegionTags.lua:67` checks `NS.IsConcatSafe(name)` and `NS.Regions.GetPortal()`. `NS.Regions.GetRegion(name)` (`:68`) then repeats both (`modules/Regions.lua:47`, `:52`). For a leader with no realm suffix it also calls `GetRealmName()` on every result (`modules/Regions.lua:53`).
- **Impact:** today's `searchRowPaint`/`applicantRowPaint` measure 5.20 calls and about 161 B per row. The duplicate pcall probe accounts for part of both.
- **Reachability:** any player browsing the Group Finder with region tags on and no PremadeRegions installed.

### F-012 [design] A getter writes SavedVariables
- **Where:** `modules/Presets.lua:31-34`. `Presets.GetSelected()` runs `char().selectedPreset = nil`, and is reached from `Panel.Refresh` (`modules/Panel.lua:1195`), which runs on `PLAYER_ENTERING_WORLD` and on dialog switches.
- **Reachability:** a player whose selected preset was deleted on another character. The write is a correct cleanup in the wrong place.

### F-013 [design] The skin notice's combat retry is a self-re-arming poll the stand-down cannot cancel
- **Where:** `core/SkinSetup.lua:382-388` arms `_G.C_Timer.After(NOTICE_RETRY, function() … NS.MaybeShowSkinNotice() end)` every 5 s while combat lasts. The same file already defers the picker on a one-shot `PLAYER_REGEN_ENABLED` frame (`core/SkinSetup.lua:339-349`), which the stand-down drops.
- **Impact:** a `C_Timer.After` callback cannot be canceled. A pending tick that fires after `/pgfe disable` still calls `O.SkinNotice(nil, noticeStore, true)` (`core/SkinSetup.lua:377`), a library call that may write `db.global.skinNotice`. The two deferral mechanisms for one "wait for combat to end" job should be one.
- **Reachability:** a player whose login lands in combat while the one-time skin notice is unclaimed, and who disables the addon within the next 5 s.

### F-014 [correctness] On a library-absent install, `/pgfe apply` runs while disabled
- **Where:** the degraded dispatcher `settings/Slash.lua:83-90` runs every verb without consulting `NS.IsStoodDown()`, and `Apply.Run` (`modules/Apply.lua:58`) has no stand-down guard of its own. The live library refuses feature verbs through `isEnabled`.
- **Reachability:** only an install where `libs/LibKa0s` failed to load (a packaging fault) and the player has disabled the addon.

---

Fix directions stay inside standard v2.127.0. Cited rules: automated-tests-§3, layout-§1, slash-commands-§7, library-stack-§7, options-ui-§12, testing-§12, testing-§13, anti-patterns #47. The cross-check was not skipped.
