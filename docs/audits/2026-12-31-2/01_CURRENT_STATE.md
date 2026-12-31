# 01. Current state: Ka0s Premade Groups Filter Extension

**Audited against:** Ka0s WoW Addon Standard **v2.154.0 (2026-12-31)**, with `AUDIT.md` at the same commit.

**Standard source:** the sibling checkout `../WowAddonStandards` at `e0d5927ba4b214e60a2c6542a2f2ed0e1246ba60`. `git status
--porcelain` printed nothing and `rev-parse HEAD` equals `ls-remote origin refs/heads/master`. No network copy was fetched.

**Repository:** branch `feat/2026-12-30-pre-release`, HEAD `860011ba6773a24440ff7e954b0d127a026faddc`, clean tree.

**Kind:** Addon (`kind=addon` from the detector). **Clients:** Retail (`standards/ADDONS.md`, the addon's row).

**Why a second run today.** `docs/audits/2026-12-31/` measured v2.153.1 at `134636c`. The standard then went to v2.154.0,
whose new rule is the save box. The addon took LibKa0s v1.152.0 and the answers to the settings, debug, docs and audit questions.

**How far this run went.**

- Read in full: every change to `AUDIT.md` and the section files between v2.153.1 and v2.154.0 (the module tables of
  `library-stack` and `open-evolutions` in part), `slash-commands-§7` up to its conformance test, and every change
  since `134636c` to the TOC, `core/`, `defaults/`, `modules/`, `locales/` and `settings/`.
- Measured again: every deviation of the last run, the disabled state, the media check, and the checks in `03_EVIDENCE.md` E2.
- Not read again: section files that v2.154.0 did not change. For code that did not change either, those areas rest on the last
  run's reading. The changes under `docs/` were read as a diff, cut short in `docs/smoke-tests.md`.

**Prefix:** `PGE`. IDs were in use up to PGE-59, so the new ones are PGE-60 and PGE-61.

## Snapshot

| Area | State |
|---|---|
| Layout | `core/ defaults/ locales/ modules/ settings/`, `libs/` vendored, `tests/`, `tools/`. 84 authored Lua files, 21161 lines by the default census. Largest `modules/PanelRows.lua`, 825 |
| TOC | Interface 120107, `AllowLoadGameType: standard`, `ExcludeLoadGameType: camelot`. `core\Compat.lua` and `settings\Blocklist.lua` are now annotated load-bearing |
| LibKa0s | v1.152.0, published, kit revision 84, `LibKa0s forever: no.`, 14 declared icons |
| Setup files | `CoreSetup`, `SkinSetup`, `WidgetsSetup`, `MediaSetup`, `EnvSetup`, `DebugLogSetup`, `LauncherSetup`, `LifecycleSetup` under `core/`; `SchemaSetup`, `OptionsSetup` and the slash descriptor in `Slash.lua` under `settings/`. Descriptor plus library-absent branch |
| Performance harness | Not wired, by the ratified performance-§12 row (`docs/ARCHITECTURE.md:436`). `tests/perf.lua` runs offline |
| SavedVariables | One global, `PremadeGroupsFilterExtensionDB`; profile, char and global scopes |
| Settings pages | Landing, General (five tabs), Blocked Leaders (two tabs), Profiles. A leader's note is AceGUI's own box again, as `options-ui-§36` asks |
| Text boxes outside the settings pages | Four: the key level, the maximum age, the copy box, and the preset name in a client popup (PGE-60) |
| Slash surface | `/pgfe` and `/premadegroupsfilterextension`; seven feature verbs are refused while disabled, every reserved verb but `perf` (exempt) answers |
| Events | Six feature events in `NS.FEATURE_EVENTS`, two combat edges held only while needed, all on `NS.addon` |
| Disabled state | One latch, real unregistration. See `03_EVIDENCE.md` E3 |
| Docs | Tier 1 complete, Tier 2 answered, four-table documentation map. Hub 445 lines, no section over 60 |
| Tests | 743 passed, 0 failed, 1 declared skip, serial and with 4 jobs |
| Lint | 0 warnings, 0 errors in 84 files |
| Complexity | 0 functions above CCN 15 (maximum 15), 2228 functions |
| Test record | Newest bundle `docs/automated-tests/20261226-134107`, the 2.2.0 release run, 72 commits behind HEAD. The release battery replaces it |
| Issues | Open: #1 and #2 (raid and PvP support), #29 (blocklist import and export), all enhancements |
