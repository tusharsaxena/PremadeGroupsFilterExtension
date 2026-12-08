# 01 — Current state: Ka0s Premade Groups Filter Extension

**Audited against:** Ka0s WoW Addon Standard **v2.127.0 (2026-12-07)**, with `AUDIT.md` at the same
commit.

**Standard source:** the sibling checkout `../WowAddonStandards` at `969d90b85ff0d81d1f0e1d3cd3eb2d8ef96cd27f`.
It passed both sibling checks. `git status --porcelain` printed nothing, and `rev-parse HEAD` equals
`ls-remote origin refs/heads/master` (`969d90b…`). No network copy was fetched, so the third check
(`diff -rq` against a fetched copy) had nothing to compare.

**Repository:** `PremadeGroupsFilterExtension`, branch `feat/2026-12-08-collection-sweep`, HEAD
`ec9ef44`, clean tree. Run date 2026-12-08. Bundle `docs/audits/2026-12-08/` (no folder for today
existed).

**Kind:** **Addon.** `dev-copilot-profile` reports `profile=wow kind=addon reason=toc:## Interface`.
`standards/ADDONS.md` agrees: the addons table has the row *Ka0s Premade Groups Filter Extension*,
Clients **Retail**, launcher entries *Enabled · Test mode (the attached panel shown on its own)*, skin
picker preview **test**, sim-mode column **none**. The run uses the whole addon rule set and the
whole `AUDIT.md` playbook.

**Prefix:** `PGE`, reused from `docs/audits/2026-10-09/` and `docs/audits/2026-10-10/`. Recurring
deviations keep their IDs, and new ones start at PGE-30.

---

## Layout (layout-§1)

- The tree is a single modular layout: `core/ defaults/ locales/ modules/ settings/`, with
  `libs/` vendored, `tests/`, and `tools/realm_map_diff.py`. There are no loose root files besides
  the TOC, `README.md`, `CLAUDE.md`, `DEPENDENCIES.md`, `LICENSE` and the dot-files. There is no
  `Bindings.xml`.
- Authored Lua, by the default census (`git ls-files '*.lua' | grep -vE '^(libs/|tests/_kit/)'`):
  77 files and 15,541 lines. The largest is `modules/Panel.lua` at 1359 lines, which is in the
  1000–1500 band. Nothing is over the cap (E5).
- The over-cap census heading `### Files over the 1500-line cap` sits under
  `## Documented deviations` and reads "Nothing is over the cap today."
  (`docs/ARCHITECTURE.md:580-585`). The kit gate `test_layout_cap` is declared at
  `tests/run.lua:143`.
- The authored generator `tools/realm_map_diff.py` sits under `tools/`, is not loaded by the TOC
  or the tests, and is `.pkgmeta`-ignored (`.pkgmeta:15`). It reads files and writes only to
  stderr (`tools/realm_map_diff.py:42`, `:81`, `:87`), so it is a maintenance tool, not a
  generator.

## TOC (toc-file)

`PremadeGroupsFilterExtension.toc`:

- `## Interface: 120105` (`:1`), `## AllowLoadGameType: standard` (`:2`),
  `## ExcludeLoadGameType: camelot` (`:3`). This is the Retail shape for a `Retail` row
  (toc-file-§3).
- `## IconTexture:` names `media\logos\premadegroupsfilterextension.logo.128.tga` (`:8`). Its TGA
  header is type 2, 128×128, 32-bit (E12).
- `## Dependencies: PremadeGroupsFilter` (`:10`) is ratified (PGE-R01).
- `## OptionalDeps:` lists PremadeRegions, EllesmereUI and the vendored libraries (`:11`).
- `## X-Standard:` (`:15`) and `## X-Curse-Project-ID: 1736636` (`:16`). The project is published,
  and README badge #2 reads the same id.
- `libs\LibKa0s\LibKa0s.xml` is listed once, after Ace3 (`:35`). Every addon file's line carries
  a `LOAD-BEARING:` or `Conventional:` comment (`:38-128`). The kit gate `test_toc_paths` is
  declared (`tests/run.lua:149`) and green.

## Libraries (library-stack)

- `LibKa0s` **v1.124.1** is vendored. The provenance line is `CLAUDE.md:52`, followed by the icons
  line `CLAUDE.md:53`. There is no sounds line, so the declaration is `none`.
- Majors wired, one setup file each:
  - Core: `core/CoreSetup.lua`
  - Skin: `core/SkinSetup.lua`
  - Media: `core/MediaSetup.lua`
  - Compat: `core/Compat.lua`
  - Env: `core/EnvSetup.lua`
  - DebugLog: `core/DebugLogSetup.lua`
  - Launcher: `core/LauncherSetup.lua`
  - Lifecycle: `core/LifecycleSetup.lua`
  - Schema: `settings/SchemaSetup.lua`
  - Options: `settings/OptionsSetup.lua`
  - Slash: `settings/Slash.lua`
  - Widgets: `core/WidgetsSetup.lua`
- Perf is vendored and not wired, under the performance-§12 exemption (PGE-R05).
- Both vendored payloads match the v1.124.1 tag:
  - `diff -r <tag>/LibKa0s libs/LibKa0s` differs only by `Only in <tag>` lines under
    `media/icons/` (undeclared icons) and `media/sounds/callout` (no sounds line).
  - `diff -r <tag>/testkit tests/_kit` is empty (E3).
- The icons on disk are exactly the twelve declared icons plus `CREDITS.txt` and
  `LICENSE-open-iconic.txt`.
- Ace3 and the other ecosystem libraries are vendored and committed. `.pkgmeta` has no
  `externals:` block.

## Patterns (architecture, events-frames-taint)

- `NS` is promoted to the AceAddon object with the AceConsole and AceEvent mixins
  (`core/PGFE.lua:9`).
- Feature events come from `NS.FEATURE_EVENTS`. They are registered through `NS.SafeRegisterEvent`
  (`core/PGFE.lua:41`) and unregistered by name on stand-down (`core/PGFE.lua:130`).
- Two private event frames ride beside AceEvent:
  - the test mode's combat watch, `combatWatch` (`modules/Panel.lua:1226`, `:1229`);
  - the skin picker's combat retry, `pickerTarget` (`core/SkinSetup.lua:342`, `:348`).
  
  See PGE-32.
- Hooks are all `hooksecurefunc` or `HookScript`:
  - PGF's `PutPremadeRegionInfo` (`core/PGFBridge.lua:185`);
  - the dialog's `SwitchToPanel`, `OnShow` and `OnHide` (`core/PGFBridge.lua:196-198`);
  - Blizzard's `LFGListSearchEntry_Update` and `LFGListApplicationViewer_UpdateApplicantMember`
    (`modules/RegionTags.lua:107`). Both exist at
    `wow-ui-source@440c243e:Interface/AddOns/Blizzard_GroupFinder/Mainline/LFGList.lua:3300` and
    `:2068` (E9).
- No `Ka0s_` bus messages exist. The `architecture-§4` decline is ratified (PGE-R04).
- Writes outside the seam: `char.filters` and `profile.panelCollapsed` are ratified (PGE-R03).
  The `global.presets` registry has its named writer. `global.skinNotice` is named in
  `docs/schema.md:60`.

## Settings (options-ui, savedvariables, skinning)

- The landing page is built by `Helpers.BuildLandingPage` with no `logoSize`
  (`settings/Panel.lua:34-46`).
- The General page has four tabs in declaration order: Master controls, Filters, Region tags and
  Skin (`settings/Panel.lua:53-161`, `:366-382`).
- Master controls is composed by `Helpers.MasterControls` as a frameless block with
  `omit = { visibility = true }` (ratified, PGE-R06). It has `state.testMode` and no `.label`
  rewrite (`settings/Panel.lua:53-66`). A whole-repo `SetMovable` sweep finds no hit.
- Region colors are palette swatches (one per region), which options-ui-§17 exempts from the
  class-color companion.
- Skin: `Skin:RegisterOwner` runs at file load (`core/SkinSetup.lua:528`). The defaults are
  `ignorePanel = true`, `ignoreFonts = false` and `outline = "hud"` (`defaults/Profile.lua:52-54`).
  The Skin tab is last, and the `skin` verb sits directly after `config` (`settings/Slash.lua:26-30`).
- No hand-built media picker exists: no `LSM30_`, no `AceGUI-3.0-SharedMediaWidgets`. There is no
  `EllesmereUIDB` read and no `stockDefault`.
- The AceGUI EditBox hook found in 2026-10-10 (PGE-27) is now a `SetScript` swap restored in the
  box's release (`settings/Panel.lua:261-287`).

## Slash (slash-commands)

- `NS.COMMANDS` has 17 verbs (as measured 2026-12-08, `settings/Slash.lua:23-60`): help, config,
  skin, test, enable, disable, version, list, get, set, reset, resetall, profile, debug,
  diagnostics, apply and clear.
- `liveVerbs` is `lib.LIVE_VERBS` plus `profile` (`settings/Slash.lua:128-130`).
- `isEnabled` reads the bare latch (`settings/Slash.lua:136`), which is PGE-12.
- There is no `probe` verb and no `perf` verb (exemption).

## Debug (debug-logging)

- The DebugLog descriptor is in `core/DebugLogSetup.lua`. It has no
  `diagnosticsEnablesLogging`, so a run turns logging on (`:124`).
- `diagnostics` is one `COMMANDS` row (`settings/Slash.lua:54`), and the `debug diagnostics` form
  goes through `DebugVerb` (`:193-196`).
- Every descriptor that takes `debug` is given it: Lifecycle (`core/LifecycleSetup.lua:57`),
  Options (`settings/OptionsSetup.lua:115`), Launcher (`core/LauncherSetup.lua:65`) and Slash
  (`settings/Slash.lua:141`). The Launcher also passes `debugAtEnable` (`core/LauncherSetup.lua:66`).

## Disabled state (slash-commands-§7)

- **One latch.** The `enabled` row's onChange calls `NS.Lifecycle:Set(NS.HOLD_DISABLED, not v)`
  (`settings/Panel.lua:70-74`). Production takes no `perf` hold.
- **Registrations.** The six feature events are unregistered on stand-down. The combat watch and
  the picker retry are unregistered at stand-down (`modules/Panel.lua:1231`,
  `core/SkinSetup.lua:305`). The AceDB profile callbacks are setup.
- **One-way registrations.** These cannot be undone and each gates its body:
  - the `hooksecurefunc` hooks;
  - `NS.Skin.OnLooksChanged` (`modules/Panel.lua:1172`; the library offers no unregister,
    `libs/LibKa0s/Skin.lua:711-717`; its body returns while stood down at
    `modules/Panel.lua:1157-1160`);
  - EllesmereUI's `RegisterSkin`.
- **Timers.** One survivor: the skin notice's combat retry `C_Timer.After(NOTICE_RETRY, …)`
  (`core/SkinSetup.lua:382-387`). This is PGE-30. There is also the Options color-drag throttle
  `C_Timer.After` (`settings/OptionsSetup.lua:128-131`), PGE-31.
- **The suite.** `tests/test_disabled.lua` is listed and green. Steps 1–10 are present, with
  `red under:` comments on steps 3, 6 and 10. Two gaps remain, filed as PGE-05.

## Launcher (launcher)

- One object from `lib:New` with label `Ka0s Premade Groups Filter Extension`
  (`core/LauncherSetup.lua:48-71`).
- `isEnabled` reads the stored row (`:58`). The test-mode pair is passed (`:61-62`), which matches
  the roster column.
- There is no host `OnClick`, no menu and no `OnTooltipShow`.
- There is no `Bindings.xml`, and the roster lists no *Show window*.

## Tests and lint (testing, lint)

- `ka0s-bounded lua tests/run.lua`: **595 passed, 0 failed, 1 skipped, 596 total**, exit 0. The
  skip is the kit's diagnostics opt-out case, which this addon does not take (E2).
- `ka0s-bounded luacheck .`: **0 warnings / 0 errors in 77 files**, exit 0. `exclude_files` is
  `libs/`, three frozen `docs/` stores, `_dev/` and `tests/_kit/`. There is no top-level `ignore`.
  The harness global is in `files["tests/"]` (`.luacheckrc:11-44`).
- The kit is revision 68 (`tests/_kit/framework.lua:20`).
- `docs/test-cases.md` equals `lua tests/run.lua --list` byte for byte, and the README badge reads
  `595/595`.

## Performance (performance)

- The performance-§12 exemption is ratified (`docs/ARCHITECTURE.md:577`).
- `docs/performance.md` is the one-screen page. Its sweep names the two `C_Timer.After` sites
  (`docs/performance.md:39-45`).
- `tests/perf.lua` is shipped offline.

## Automated tests (automated-tests)

- The runner is vendored. `docs/automated-tests/README.md` and `RESULTS.md` exist, and no
  `docs/complexity.md` survives.
- The newest bundle, `20261104-042256`, measured `ba5a536`, which is 73 commits behind HEAD:
  1 warning, max CCN 18, Panel.lua at 1192 lines.
- Today's sighted run: **3 warnings, max CCN 21**, Panel.lua at 1359 lines (PGE-33).
- The newest release bundle, `20261010-195814` (release `1.0.0`), predates v2.87.0, so it owes no
  preview re-look.

## Packaging (packaging)

- The `.pkgmeta` ignore list covers every named entry. Checks (a), (b) and (c) print nothing (E13).

## Line endings (line-endings)

- The pin is `* text=auto eol=crlf` (`.gitattributes:26`), with `*.sh` and `*.py` LF (`:36-37`)
  and 20 `binary` lines.
- The 84-line body is byte-identical to `line-endings-§5`'s client-bound canonical body, with no
  appendix.
- Check (e): **0** tracked files disagree with the pin. `tests/_kit/test_eol.lua` is declared
  (`tests/run.lua:141`).

## Root docs (documentation-§1/§2/§7)

- **`README.md`.**
  - The H1 drops the brand (`# Premade Groups Filter Extension`). That is allowed: the TOC title
    and the launcher label carry `Ka0s Premade Groups Filter Extension`.
  - The badge row has five badges in canonical form, the standard badge bare (`README.md:3-7`).
  - No logo image, no library inventory and no font text.
  - No numbered list: `grep -nE '^[[:space:]]*[0-9]+[.)][[:space:]]'` is empty.
  - The Usage section names `/pgfe skin` (`:60`).
  - Sections run in canonical order: How the filtering works, FAQ, Troubleshooting,
    Reporting a bug (verbatim), Issues, Version History (`- `/`<br>`), Credits.
  - Credits name Open Iconic with author, license and link (`:130-135`).
  - The supported-clients sentence "Retail only." carries no reason (PGE-34).
- **`CLAUDE.md`.** The stub has the H1, the adherence line, `## Standards compliance (read first)`,
  the docs pointers, the green gate, and the provenance and icons lines.
- **`DEPENDENCIES.md`.** It separates runtime, development and release. It names `lua5.1`,
  `luacheck`, `ka0s-bounded`, `lizard`, `git`, `bash` and Python 3 for both tools, with verify
  commands.

## docs/ (documentation-§3)

- **The trio** is present. The hub `docs/ARCHITECTURE.md` is 585 lines (PGE-36) and carries all
  ten mandated sections.
- **Tier 1** is present under the canonical names: `scope.md`, `module-map.md`, `schema.md`,
  `settings-panel.md`, `data-flow.md` and `common-tasks.md`.
- **Tier 2.**
  - Present: `slash-dispatch.md` (17 verbs ≥ 8), `profiles.md`, `debug.md` and
    `midnight-quirks.md`. The last has a vendored block stamped `quirks catalog v2.127.0`, its body
    identical to `client-quirks.md` (E14), and an empty own section.
  - Not applicable rows: `perf-analysis/README.md`, `forever-quirks.md`, `compat-layer.md` and
    `message-bus.md`.
  - Rows missing: `known-limitations.md`, `taint.md` and `forever-probes.md` (PGE-35).
- **Verification and record.** The fourth table holds exactly the six rows.
- **Tier 3:** `realm-map-maintenance.md`.
- No orphan, no dangling row, no non-canonical Tier 1/2 name, and no retired doc (`file-index.md`,
  `conventions.md`, `complexity.md`, `docs/perf-runs/`, `docs/pending/`).
- `docs/superpowers/`: the one pair newer than the previous audit is
  `specs/2026-10-15-region-colors-design.md` with `plans/2026-10-15-region-colors.md`. It is
  correctly named and paired.
- Re-vendor store: every tag vendored since the store opened (2026-10-22) has its bundle, with 0
  unrecorded (E15).

## Register and issue store

- **Register** (`docs/ARCHITECTURE.md:565-578`): seven rows, read first. They are recorded in
  `02_DEVIATIONS.md` as PGE-R01 and R03–R08. PGE-R02's row (the EllesmereUI bridge) was retired
  with the bridge.
- **Issue store** (`gh issue list --state all`):
  - #1, #2, #3 and #27 are open `state:untriaged` enhancement ideas.
  - #4–#19 and #25 are closed `state:done`.
  - No `state:will-not-do` issue, no `[status]` title prefix, and no `docs/pending/LEDGER.md`.
- The label colors match the palette: `state:untriaged` `ff0000`, `severity:low` `001100` (E16).
