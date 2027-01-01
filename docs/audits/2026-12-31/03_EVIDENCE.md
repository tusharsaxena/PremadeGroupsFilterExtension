# 03. Evidence: Ka0s Premade Groups Filter Extension

Every quotation below was read from the tree at `134636c` by the script that wrote this file. Commands ran
from the repository root. `[...]` marks a long line cut in the middle.

## E1. Citations by deviation

### PGE-53

`CLAUDE.md:24-28`

```
The newest compliance snapshot is `docs/audits/2026-12-30/` (standard v2.153.1; six Low findings,
PGE-53 to PGE-58). The one before it is `docs/audits/2026-12-08/` (standard v2.127.0), with the review
bundle `docs/reviews/2026-12-08/`; their findings were fixed in the `PGE-` commits merged from
`feat/2026-12-08-collection-sweep`. Since then the addon was refreshed to standard v2.129.0 and
re-vendored to LibKa0s v1.130.0 (`docs/revendor/2026-12-09-v1.130.0/`), then v1.130.1
```

`CLAUDE.md:37-39`

```
(`docs/revendor/2026-12-24-v1.141.0/`, with the standard refreshed to v2.138.0), then v1.142.0
(`docs/revendor/2026-12-25-v1.142.0/`), with the standard reference later moved to v2.139.0 and then
v2.140.1 (the vendored quirks catalogs), and the
```

`CLAUDE.md:74`

```
Bundles [LibKa0s](https://github.com/tusharsaxena/LibKa0s) v1.151.1 (MIT).
```

The narrative ends at v1.142.0 and the vendored version is v1.151.1.

`docs/settings-panel.md:11` (the General row; its Window part, quoted from the middle of the line)

```
Window: Fade windows and displays, Fade-in duration (s), Fade-out duration (s). Skin: the library
```

`docs/settings-panel.md:92`

```
  | Tool window scale | `window.toolScale` | 0.5 to 2, step 0.05, default 1 | Scales the debug console, copy and skin picker windows. |
```

Fixed since 2026-12-30: `docs/ARCHITECTURE.md:34` and `docs/module-map.md:4` now read v1.151.1. Both still carry
a number the next re-vendor must remember to move.

`docs/ARCHITECTURE.md:34`

```
Built to the Ka0s WoW Addon Standard: Ace3, vendored `LibKa0s` v1.151.1 (one setup file per adopted
```

`docs/module-map.md:4`

```
LibStub, CallbackHandler, LibSharedMedia, LibDataBroker, LibDBIcon, LibKa0s v1.151.1) and
```

### PGE-54

`docs/ARCHITECTURE.md:365-371`

```
Every `.md` under `docs/` appears in exactly one table below. Out of scope and named once each as
directories, never row by row: `docs/audits/`, `docs/reviews/`, `docs/automated-tests/<run>/`,
`docs/revendor/<date>-v<tag>/`, `docs/debug-coverage/<date>/`, `docs/settings/<date>/`, `docs/settings-rework/<date>/` and
`docs/test-sim/<date>/` (the debug coverage check, the settings review, the older settings-rework and the test and sim mode
re-look bundles, each frozen once its run completes,
documentation-§3 from v2.129.0; the kit's prose gate skips the last two from revision 73),
`docs/superpowers/` (the design specs and implementation plans) and `docs/investigations/`.
```

`ls -d docs/*/` answers `audits automated-tests debug-coverage pre-release-checklist revendor reviews settings
settings-rework superpowers test-sim`. `docs/debug-coverage/` and `docs/settings/` were added to the list on
2026-12-30. `docs/pre-release-checklist/` is still missing from it, and there is still no `docs/investigations/`.
Standard, `documentation.md`: "A repo names only the stores it has."

### PGE-55

`PremadeGroupsFilterExtension.toc:137-139`

```
# Conventional: the Blocked Leaders page (PGFE-3); registers after General's and before Profiles',
# reading NS.Blocklist (modules\Blocklist.lua) at render time.
settings\Blocklist.lua
```

`settings/Blocklist.lua:26`

```
local Helpers  = Settings.Helpers
```

`settings/Blocklist.lua:44`

```
NS.SchemaRuntime.AddRows(ROWS)
```

`settings/Blocklist.lua:356`

```
Helpers.RegisterOptionsPage(PAGE_KEY, L["Blocked Leaders"], build)
```

`PremadeGroupsFilterExtension.toc:57-58`

```
# Conventional: NS.Compat is read inside functions only.
core\Compat.lua
```

`settings/Panel.lua:242`

```
local loaded = NS.Compat.IsAddOnLoaded
```

### PGE-56

`modules/PanelRows.lua:53-56`

```
-- A dropdown's arrow: the client's arrow art turned to point down, a fixed size, in from the right
-- end. Its color is the skin's. An icon's shape is not skin data (cause L10, on the Leave list), so
-- the art stays this one: the menu is what cause A2 moved onto the library.
local GLYPH_ART     = "Interface\\ChatFrame\\ChatFrameExpandArrow"
```

`modules/PanelRows.lua:381-389`

```
local function flatDropdown(parent, width)
    local dd = NS.MakeDropdown(parent, width, GLYPH_ART)
    if not dd then return nil end
    dd:SetHeight(DROPDOWN_H)
    dd.text:SetWordWrap(false)
    dd.text:SetPoint("RIGHT", -(GLYPH_PAD + GLYPH_SIZE), 0)
    dd.arrow:ClearAllPoints()
    dd.arrow:SetPoint("RIGHT", dd, "RIGHT", -GLYPH_PAD, 0)
    dd.arrow:SetRotation(-math.pi / 2)
```

`libs/LibKa0s/WidgetsDropdown.lua:785-787`

```
local function dropdownArrow(opts)
  return opts.chevron or ownedMark(opts.owner, "chevron-down", opts.panel) or CHEVRON_FALLBACK
end
```

`CLAUDE.md:75`

```
LibKa0s icons: chevron-down, chevron-up, clear, close, confirm, copy, expand, eye, info, minimise, move, reset, settings, volume-high.
```

`tests/test_skin.lua:485`

```
local ARROW_ART = "Interface\\ChatFrame\\ChatFrameExpandArrow"
```

Checked again over `core modules settings`: every other `Interface\\` path is the addon's own logo
(`core/LauncherSetup.lua:15`, `settings/Panel.lua:25`). `media/` holds the logos and screenshots only, so there is no
private copy of library art. The `-` and `+` of the collapse toggle (`modules/Panel.lua:77-78`) are the library-absent
fallback.

### PGE-57

`modules/Filters.lua:12`

```
function Filters.Set(key, value) Filters.Get()[key] = value end
```

`modules/Filters.lua:162`

```
    if level then f.keyLevel = level end
```

`modules/Blocklist.lua:111-116`

```
function Blocklist.Add(raw, note)
    local key, display = Blocklist.Key(raw)
    if not key then return false, "badName" end
    local s = store()
    if not s then return false, "badName" end
    if s[key] then return false, "already", s[key].name end
```

`modules/Blocklist.lua:123-128`

```
function Blocklist.Remove(raw)
    local key = Blocklist.Key(raw)
    if not key then return false, "badName" end
    local s = store()
    local entry = s and s[key]
    if not entry then return false, "notListed" end
```

`modules/Blocklist.lua:145-152`

```
function Blocklist.SetNote(key, note)
    local s = store()
    local entry = s and s[key]
    if not entry then return false end
    entry.note = type(note) == "string" and trim(note) or ""
    forget()
    return true
end
```

`modules/Panel.lua:587`

```
        if InCombatLockdown() then return false, L.TEST_MODE_COMBAT end
```

`modules/Panel.lua:591`

```
            return false, L.TEST_MODE_NO_DIALOG
```

`grep -n 'NS\.Debug' modules/Filters.lua modules/PanelRows.lua modules/Blocklist.lua` answers one line,
`modules/Blocklist.lua:103` (the add and remove line). `grep -n 'Not traced' docs/debug.md` answers nothing.

### PGE-58

`docs/ARCHITECTURE.md:141`

```
  - `char.dungeonSnapshot` — the dungeon ticks Apply replaced; one writer, `modules/Apply.lua` (PGE-50).
```

`docs/schema.md:59-62`

```
`char.dungeonSnapshot` (no default): `[cmID] = true` for each PGF dungeon row ticked before the
first Apply that wrote the checkboxes. Owner `modules/Apply.lua`: `Apply.Run` stores it (through
`Bridge.GetDungeons`) only while none is held, and `Apply.Clear` hands it back to
`Bridge.SetDungeons` and clears it (PGE-50). Per character and saved, like PGF's own dungeon state.
```

`modules/Presets.lua:109`

```
    char().dungeonSnapshot = nil
```

`grep -rn 'dungeonSnapshot = ' core modules settings` answers `modules/Apply.lua:82`, `:112` and `modules/Presets.lua:109`.

### PGE-59

`tests/perf.lua:427-433`

```
    -- SB-PGFE-02 (LibKa0s v1.151.0, 2026-12-31): each bind hands its note box to O.SaveBox under the
    -- leader's draft key, about 0.3 KB a line, ten lines a draw (a draw is 108698 bytes, a remove 158667, an
    -- add 159532, the same over eight runs); no widget, call or frame more. Plus 2%, rounded up.
    blocklistList50     = { bytes = 110900, api = 33, frames = 0, widgets = 10, binds = 10 },
    blocklistList200    = { bytes = 110900, api = 33, frames = 0, widgets = 10, binds = 10 },
    blocklistRemove200  = { bytes = 161900, api = 36, frames = 0, widgets = 10, binds = 10 },
    blocklistAdd200     = { bytes = 162800, api = 37, frames = 0, widgets = 10, binds = 10 },
```

`ka0s-bounded lua tests/perf.lua`, two runs with the same byte counts:

```
budget: blocklistList50 transition ok ms=0.650/32 bytes=103418/110900 api=32/33 binds=10/10 frames=0/0 widgets=10/10
budget: blocklistList200 transition ok ms=0.839/32 bytes=103418/110900 api=32/33 binds=10/10 frames=0/0 widgets=10/10
budget: blocklistRemove200 transition ok ms=1.104/32 bytes=153387/161900 api=35/36 binds=10/10 frames=0/0 widgets=10/10
budget: blocklistAdd200 transition ok ms=1.237/32 bytes=154252/162800 api=36/37 binds=10/10 frames=0/0 widgets=10/10
```

| Scenario | Comment says | Measured | Ceiling | Room |
|---|---|---|---|---|
| `blocklistList50`, `blocklistList200` | 108698 | 103418 | 110900 | 7.2% |
| `blocklistRemove200` | 158667 | 153387 | 161900 | 5.6% |
| `blocklistAdd200` | 159532 | 154252 | 162800 | 5.5% |

Each is 5280 bytes lower since LibKa0s v1.151.1. Of the other 24 scenarios only `tabBlocklistGeneral` (89315 of
92900, 4.0%), `regionPick` (664 of 688) and `ageBoxCommit` (75 of 99) have more than 3% of room, and the last two
are a margin of 24 bytes. Standard, `performance.md`, *Measured offline*: "A ceiling is the measured figure plus a small
margin (about 2%), with the measured figures and the date in a comment beside it".

## E2. Mechanical checks

| Check | Command | Result |
|---|---|---|
| Lint | `ka0s-bounded luacheck .` | 0 warnings, 0 errors in 86 files |
| Suite, 4 jobs | `ka0s-bounded lua tests/run.lua --jobs 4` | 731 passed, 0 failed, 1 skipped, 732 total |
| Suite, serial | the same with `--jobs 1` | The same totals |
| Offline perf | `ka0s-bounded lua tests/perf.lua` | Exit 0; 28 budget checks, 0 over |
| Complexity | `bash tests/_kit/run-automated-tests.sh --suite complexity --no-bundle` | Pass; 0 warnings, maximum CCN 15, 2212 functions, 15421 NLOC, no crash |
| Drift since the newest bundle | `20261226-134107` at `1fe5e26`, maximum CCN 15, 2110 functions; `git rev-list --count 1fe5e26..HEAD` is 34 | No function crossed a threshold, no file entered the 1000 to 1500 band. The watch list is empty |
| File cap | `git ls-files '*.lua' \| grep -vE '^(libs/\|tests/_kit/)' \| xargs wc -l` | 86 files, 20691 lines, largest `modules/PanelRows.lua` at 821. `tests/` counted, vendored code not |
| Line endings | The byte-count check of `AUDIT.md` over `git ls-files -z`, no exclusions | 0 strays. Pin `* text=auto eol=crlf`, both shebang lines, binaries marked |
| LibKa0s payload | `diff -r` of `git archive v1.151.1` (commit `9c69504`) against `libs/LibKa0s` | Only declared omissions: 213 undeclared icon entries, `media/sounds/callout`, ten Forever files. No file differs and none is extra |
| Test kit | `diff -r` of the archive's `testkit` against `tests/_kit` | Empty |
| Re-vendor bundles | The two listings of `AUDIT.md` (`audit-review-history`) | Every vendored tag since the first bundle is recorded |
| Provenance | `grep -n 'Bundles \[LibKa0s\]' CLAUDE.md README.md` | `CLAUDE.md:74` only; the icons line and the forever line follow it |
| Quirks block | The block in `docs/midnight-quirks.md` against `client-quirks.md` | Identical, stamped v2.153.1 |
| Kit suites | Every `tests/_kit/test_*.lua` name looked up in `tests/run.lua` | All declared |
| Documentation map | Every `docs/*.md` against the four tables | One row each |
| README | Usage length, badges, title, numbered lists, logos | 896 words in Usage; three linked badges; `(Retail)`; none |
| Package ignores | The checks of `AUDIT.md` over `.pkgmeta` | Nothing missing |
| `path:line` in live docs | `grep` over `docs/*.md`, `README.md`, `CLAUDE.md`, `DEPENDENCIES.md` | None |
| Issues | `gh issue list --state all --limit 200 --json number,title,state,labels,url` | #1, #2 and #29 open, all `state:untriaged` enhancements; no `state:will-not-do` issue lacking a register row |

Not run: the Blizzard UI source was not read again. The hook sites are unchanged since 2026-12-30, when all four
functions were found there. In-client smoke is the owner's.

## E3. The disabled state (`slash-commands-§7`)

Read again from the code. The census covers the TOC load list (38 files, `libs/` excluded).

| Registered | Undone |
|---|---|
| `core/PGFE.lua:41`, the six `NS.FEATURE_EVENTS` rows | `core/PGFE.lua:148`, `UnregisterEvent` for each |
| `core/SkinSetup.lua:315`, `PLAYER_REGEN_ENABLED`, only while a picker or notice waits | `core/SkinSetup.lua:322`, from the stand-down step at `:443` |
| `modules/Panel.lua:555`, `PLAYER_REGEN_DISABLED`, only in test mode | `modules/Panel.lua:557`, from the stand-down step at `:717` |
| `settings/OptionsSetup.lua:151`, the color drag's `C_Timer.NewTimer` | `settings/OptionsSetup.lua:163` |
| `core/DebugLogSetup.lua:156`, the long-frame watch | `core/DebugLogSetup.lua:160` |
| `core/PGFE.lua:134-136`, AceDB profile callbacks | Setup; must survive |
| `hooksecurefunc`, `HookScript` on PGF's dialog, `Menu.ModifyMenu` | One-way. Each body asks the latch first: `modules/EnvInject.lua:65`, `modules/RegionTags.lua:62`, `modules/Blocklist.lua:231`, `:252`, `modules/Panel.lua:747` |

- **Frames.** The filter panel is the one frame the addon draws. The stand-down hides it (`modules/Panel.lua:734`) and
  ends the test mode; the skin picker goes down with it (`core/SkinSetup.lua:444`).
- **Writes.** No handler an event reaches writes SavedVariables while stood down. The save box added on 2026-12-31 stores a
  note only on the player's own Enter or Save (`settings/Blocklist.lua:114`), and `Filters.ApplySmartLevel`'s event path
  returns first (`modules/Panel.lua:693`).
- **Popups.** Both preset popups refuse while stood down (`modules/PanelRows.lua:672`, `:675`, `:685`).
- **Surfaces.** The reserved verbs, the bare `/pgfe`, `config` and the schema CLI answer (`tests/test_disabled.lua:423`,
  `:487`). `perf` answers as an unknown command, as the performance-§12 exemption says.
- **Suite.** Steps 1 to 10 of the conformance test are present:

| Step | `tests/test_disabled.lua` |
|---|---|
| 1 baseline, non-empty and pinned by name | `:151` |
| 2 to 5, three ways of disabling, registry read by name, timers, frames | `:164`, with `red under` at `:169` |
| 6 survivors, each fire's reach asserted | `:191`, `:200`, `:269`, `:291`, with `red under` at `:199`, `:207`, `:219`, `:264`, `:285` |
| 7 verbs and refusals | `:423`, `:451`, `:471`, `:487`, `:501` |
| 8 launcher | `:542`, `:577`, `:586` |
| 9 re-enable from current settings | `:595` |
| 10 both holds, both orders | `:613`, with `red under` at `:612` |

`tests/test_disabled.lua:200`

```
        assertTrue(m.__fireUnconditional(NS.addon, row[1], "player") >= 1, row[1] .. " reached")
```

**Shared subsystems.** The console, options toolkit, dispatcher and test framework are LibKa0s modules, each wired
by a descriptor and a stub. No absence was filed. The two calls added since 2026-12-30, `SaveBox` and `DropSaveDrafts`, have
their stubs:

`settings/OptionsSetup.lua:130-132`

```
    H.SaveBox              = function() return nil end
    H.SaveBoxState         = function() return nil end
    H.DropSaveDrafts       = function() end
```
