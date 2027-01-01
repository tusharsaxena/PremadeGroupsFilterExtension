# 01. Current state: Ka0s Premade Groups Filter Extension

**Audited against:** Ka0s WoW Addon Standard **v2.153.1 (2026-12-30)**, with `AUDIT.md` at the same commit.

**Standard source:** the sibling checkout `../WowAddonStandards` at
`2a41941c8c3a2b9353ee26bb52b428234448a5c8`. `git status --porcelain` printed nothing, `rev-parse HEAD` equals
`ls-remote origin refs/heads/master`, and the `AUDIT.md` fetched with `curl` is identical to the sibling's.

**Repository:** branch `feat/2026-12-30-pre-release`, HEAD `134636c05e843a107da98728d1cce7d7a52e1b4f`, clean tree.
Run date 2026-12-31. No folder for today existed.

**Kind:** Addon (`kind=addon` from the detector). **Clients:** Retail (`standards/ADDONS.md`, the addon's row).

**Why a second run.** The audit of 2026-12-30 was made against this same standard commit, at `122eb06`. The save box commits
(`92ddc21`, `b193fd1`, `d716b61`) then changed `core/PGFE.lua`, `modules/Blocklist.lua`, `settings/Blocklist.lua` and
`settings/OptionsSetup.lua`, and LibKa0s went to v1.151.1.

**How far this run went.** Every changed file was read as a diff. Every open deviation, the disabled state, the media check and
every mechanical check but one (`03_EVIDENCE.md` E2 names it) were measured again. Areas with no change since the last run rest on that
run's reading of the same rules.

**Prefix:** `PGE`. IDs were in use up to PGE-58, so the new one is PGE-59.

## Snapshot

| Area | State |
|---|---|
| Layout | `core/ defaults/ locales/ modules/ settings/`, `libs/` vendored, `tests/`, `tools/`. 86 authored Lua files, 20691 lines by the default census. Largest `modules/PanelRows.lua`, 821 |
| TOC | Interface 120107, `AllowLoadGameType: standard`, `ExcludeLoadGameType: camelot`. One mislabeled position (PGE-55) |
| LibKa0s | v1.151.1, kit revision 84, `LibKa0s forever: no.`, 14 declared icons. The tag is local in `../LibKa0s`, not pushed yet |
| Setup files | `CoreSetup`, `SkinSetup`, `WidgetsSetup`, `MediaSetup`, `EnvSetup`, `DebugLogSetup`, `LauncherSetup`, `LifecycleSetup` under `core/`; `SchemaSetup`, `OptionsSetup` and the slash descriptor in `Slash.lua` under `settings/`. Each has a library-absent branch, `OptionsSetup`'s now with the save box members |
| Performance harness | Not wired, by the ratified performance-§12 row (`docs/ARCHITECTURE.md:434`). `tests/perf.lua` runs offline |
| SavedVariables | One global, `PremadeGroupsFilterExtensionDB`; profile, char and global scopes |
| Settings pages | Landing, General (five tabs), Blocked Leaders (two tabs), Profiles. A leader's note is a save box since 2026-12-31 |
| Slash surface | `/pgfe` and `/premadegroupsfilterextension`; seven feature verbs are refused while disabled, every reserved verb but `perf` (exempt) answers |
| Events | Six feature events in `NS.FEATURE_EVENTS`, two combat edges held only while needed, all on `NS.addon` |
| Disabled state | One latch, real unregistration. See `03_EVIDENCE.md` E3 |
| Docs | Tier 1 complete, Tier 2 answered, four-table documentation map. The map's list of dated stores is out of date (PGE-54). Hub 443 lines, no section over 60 |
| Tests | 731 passed, 0 failed, 1 declared skip, serial and with 4 jobs |
| Lint | 0 warnings, 0 errors in 86 files |
| Complexity | 0 functions above CCN 15 (maximum 15), 2212 functions |
| Test record | Newest bundle `docs/automated-tests/20261226-134107`, the 2.2.0 release run, 34 commits behind HEAD. The next release run replaces it |
| Issues | Open: #1 and #2 (raid and PvP support), #29 (blocklist import and export), all enhancements |
