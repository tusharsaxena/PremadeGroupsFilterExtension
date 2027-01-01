# 01. Current state: Ka0s Premade Groups Filter Extension

**Audited against:** Ka0s WoW Addon Standard **v2.153.1 (2026-12-30)**, with `AUDIT.md` at the same commit.

**Standard source:** the sibling checkout `../WowAddonStandards` at
`2a41941c8c3a2b9353ee26bb52b428234448a5c8`. All three checks passed: `git status --porcelain` printed
nothing, `rev-parse HEAD` equals `ls-remote origin refs/heads/master`, and the `AUDIT.md` and
`standards/STANDARDS.md` fetched with `curl` are identical to the sibling's.

**Repository:** branch `feat/2026-12-30-pre-release`, HEAD `122eb06d2f4951a08411a9db57b49560959f3797`,
clean tree. Run date 2026-12-30. No folder for today existed.

**Kind:** Addon (`kind=addon` from the detector, confirmed by the roster). **Clients:** Retail
(`standards/ADDONS.md`, the addon's row: launcher entries *Enabled · Test mode (the attached panel shown
on its own)*, skin picker preview `test`, no sim mode).

**Prefix:** `PGE`. Audits and reviews had used IDs up to PGE-52, so new ones start at PGE-53.

## Snapshot

| Area | State |
|---|---|
| Layout | `core/ defaults/ locales/ modules/ settings/`, `libs/` vendored, `tests/`, `tools/`. 84 authored Lua files, 20175 lines by the default census. Largest `modules/PanelRows.lua`, 821. Nothing over 1000 |
| TOC | Interface 120107, `AllowLoadGameType: standard`, `ExcludeLoadGameType: camelot`, section order as toc-file-§5. One mislabeled position (PGE-55) |
| LibKa0s | v1.150.0, kit revision 84, `LibKa0s forever: no.`, 14 declared icons |
| Setup files | `CoreSetup`, `SkinSetup`, `WidgetsSetup`, `MediaSetup`, `EnvSetup`, `DebugLogSetup`, `LauncherSetup`, `LifecycleSetup` under `core/`; `SchemaSetup`, `OptionsSetup` and the slash descriptor in `Slash.lua` under `settings/`. Each has a library-absent branch |
| Performance harness | Not wired, by the ratified performance-§12 row (`docs/ARCHITECTURE.md:433`). `tests/perf.lua` runs offline |
| SavedVariables | One global, `PremadeGroupsFilterExtensionDB`; schema version 3; profile, char and global scopes |
| Settings pages | Landing, General (Master controls, Filters, Region tags, Window, Skin), Blocked Leaders (General, Blocked leaders), Profiles |
| Slash surface | `/pgfe` and `/premadegroupsfilterextension`; `skin`, `test`, `apply`, `clear`, `block`, `unblock` and `blocklist` are refused while disabled, every reserved verb but `perf` (exempt) answers |
| Events | Six feature events in `NS.FEATURE_EVENTS`, two combat edges held only while needed, all on `NS.addon` |
| Disabled state | One latch, real unregistration. See `03_EVIDENCE.md` E3 |
| Docs | Tier 1 complete, Tier 2 answered, four-table documentation map; the map's list of dated stores is out of date (PGE-54). Hub 442 lines, no section over 60 |
| Tests | 714 passed, 0 failed, 1 declared skip; the same with `--jobs auto` |
| Lint | 0 warnings, 0 errors in 84 files |
| Complexity | 0 functions above CCN 15 (maximum 15), 2118 functions |
| Test record | Newest bundle `docs/automated-tests/20261226-134107`, the 2.2.0 release run, 21 commits behind HEAD. The next release run replaces it |
| Issues | Open: #1 and #2 (raid and PvP support), #29 (blocklist import and export), all enhancements |
