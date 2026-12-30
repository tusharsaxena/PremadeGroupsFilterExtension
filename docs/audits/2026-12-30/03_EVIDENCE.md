# 03. Evidence: Ka0s Premade Groups Filter Extension

Every quotation below was read from the tree at `122eb06` when this file was written. Commands ran from
the repository root.

## E1. Citations by deviation

### PGE-53

`docs/ARCHITECTURE.md:34`

```
Built to the Ka0s WoW Addon Standard: Ace3, vendored `LibKa0s` v1.145.0 (one setup file per adopted
```

`docs/module-map.md:3-5`

```
Every non-vendored file, in TOC load order, with its one responsibility. Vendored: `libs/` (Ace3,
LibStub, CallbackHandler, LibSharedMedia, LibDataBroker, LibDBIcon, LibKa0s v1.145.0) and
`tests/_kit/` (the LibKa0s test kit) — never edited here.
```

`CLAUDE.md:73`

```
Bundles [LibKa0s](https://github.com/tusharsaxena/LibKa0s) v1.150.0 (MIT).
```

`CLAUDE.md:35-38`

```
(`docs/revendor/2026-12-22-v1.139.0/`) and the v1.139.1 fix (`docs/revendor/2026-12-22-v1.139.1/`), then v1.140.0, v1.140.1 and v1.141.0
(`docs/revendor/2026-12-24-v1.141.0/`, with the standard refreshed to v2.138.0), then v1.142.0
(`docs/revendor/2026-12-25-v1.142.0/`), with the standard reference later moved to v2.139.0 and then
v2.140.1 (the vendored quirks catalogs), and the
```

`docs/settings-panel.md:11`

```
| General | Master controls: enable, debug console, minimap button, test mode, reset all settings. Filters: Use the extension's filters, and a line saying where the filter options are. Region tags: Show region tags in the Group Finder, then every region tag's color, with a picker each. Window: Fade windows and displays, Fade-in duration (s), Fade-out duration (s). Skin: the library's Skin tab (source, skin, font and texture, font outline, scope, copy to every Ka0s addon), then, while EllesmereUI is loaded, a line on Premade Groups Filter's own EllesmereUI skin |
```

`grep -n 'v1\.145' docs/*.md CLAUDE.md README.md` answers the two lines above and no other.

### PGE-54

`docs/ARCHITECTURE.md:365-370`

```
Every `.md` under `docs/` appears in exactly one table below. Out of scope and named once each as
directories, never row by row: `docs/audits/`, `docs/reviews/`, `docs/automated-tests/<run>/`,
`docs/revendor/<date>-v<tag>/`, `docs/settings-rework/<date>/` and `docs/test-sim/<date>/` (the
settings-rework and the test and sim mode re-look bundles, each frozen once its run completes,
documentation-§3 from v2.129.0; the kit's prose gate skips both from revision 73),
`docs/superpowers/` (the design specs and implementation plans) and `docs/investigations/`.
```

`ls -d docs/*/` answers `audits automated-tests pre-release-checklist revendor reviews settings-rework
superpowers test-sim`. There is no `docs/investigations/`. `git ls-files docs/pre-release-checklist` lists five files under
`2026-12-26/`. Standard, `documentation.md`: "`docs/pre-release-checklist/`, `docs/superpowers/` and
`docs/investigations/` are named as directories, once each" and "A repo names only the stores it has."

### PGE-55

`PremadeGroupsFilterExtension.toc:137-141`

```
# Conventional: the Blocked Leaders page (PGFE-3); registers after General's and before Profiles',
# reading NS.Blocklist (modules\Blocklist.lua) at render time.
settings\Blocklist.lua
# LAST, so its RegisterOptionsPage call queues behind General's (options-ui-§3).
settings\Profiles.lua
```

`settings/Blocklist.lua:25-26`

```
local Settings = PGFE.Settings
local Helpers  = Settings.Helpers
```

`settings/Blocklist.lua:44`

```
NS.SchemaRuntime.AddRows(ROWS)
```

`settings/Blocklist.lua:342`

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

Every listed file was read or swept for file-scope `NS` reads and ordered appends. The other load-bearing positions are
annotated.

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

`libs/LibKa0s/WidgetsDropdown.lua:783-787`

```
--- The arrow's art: the host's, an owned dropdown's Ka0s `chevron-down` (minor 18), else the client
--- rung.
local function dropdownArrow(opts)
  return opts.chevron or ownedMark(opts.owner, "chevron-down", opts.panel) or CHEVRON_FALLBACK
end
```

`CLAUDE.md:74`

```
LibKa0s icons: chevron-down, chevron-up, clear, close, confirm, copy, expand, eye, info, minimise, move, reset, settings, volume-high.
```

Four sibling addons (Combat Trail, Drop Watcher, Loot History, Outfitter Reborn) pass the catalog's `chevron-down` in
`core/WidgetsSetup.lua`; Bank Ledger and Character Ledger do in their own modules. The choice is pinned by
`tests/test_skin.lua:485` and `:502`:

`tests/test_skin.lua:485`

```
local ARROW_ART = "Interface\\ChatFrame\\ChatFrameExpandArrow"
```

`tests/test_skin.lua:502`

```
        assertEqual(dd.arrow.__texture, ARROW_ART, "the arrow's shape is left alone (L10)")
```

Nothing else in the addon draws a word, glyph or Blizzard atlas for a catalog mark. The `+` and `-`
glyphs of the collapse toggle are the library-absent fallback. `media/` holds the logo and screenshots
only, so there is no private copy of library art.

### PGE-57

`modules/Filters.lua:12`

```
function Filters.Set(key, value) Filters.Get()[key] = value end
```

`modules/Filters.lua:157-164`

```
function Filters.ApplySmartLevel(dungeons)
    local f = Filters.Get()
    if not f.smartKeyLevel then return f.keyLevel end
    if dungeons == nil then dungeons = NS.Season.GetDungeons() end
    local level = NS.Targeting.SmartLevel(dungeons or nil)
    if level then f.keyLevel = level end
    return f.keyLevel
end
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

`modules/Blocklist.lua:125-128`

```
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

`grep -nE 'NS\.Debug' modules/Filters.lua modules/PanelRows.lua` answers nothing (both files, whole).
`grep -n 'Not traced' docs/debug.md` answers nothing. The diagnostics report does print the current filter options.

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

`modules/Presets.lua:108-110`

```
    NS.Bridge.SetDungeons(type(part.dungeons) == "table" and part.dungeons or {})
    char().dungeonSnapshot = nil
    if type(part.expression) == "string" then NS.Bridge.SetExpression(part.expression) end
```

`grep -n 'dungeonSnapshot = ' -r core modules settings`: `modules/Apply.lua:82`, `:112`,
`modules/Presets.lua:109`.

## E2. Mechanical checks

| Check | Command | Result |
|---|---|---|
| Lint | `ka0s-bounded luacheck .` | 0 warnings, 0 errors in 84 files |
| Suite | `ka0s-bounded lua tests/run.lua` | 714 passed, 0 failed, 1 skipped, 715 total |
| Suite, sharded | the same with `--jobs auto` | the same totals, 16 shards |
| Offline perf | `ka0s-bounded lua tests/perf.lua` | exit 0; 28 budget checks, none over |
| Complexity | `bash tests/_kit/run-automated-tests.sh --suite complexity --no-bundle` | pass; 0 warned, maximum CCN 15, 2118 functions, 15000 NLOC, no crash |
| Drift since the newest bundle | `20261226-134107` at `1fe5e26`, maximum CCN 15, 2110 functions | No function crossed a threshold, no file entered the 1000 to 1500 band. `git log --oneline 1fe5e26..HEAD` is 21 commits. The watch list is empty |
| File cap | `git ls-files '*.lua' \| grep -vE '^(libs/\|tests/_kit/)' \| xargs wc -l` | 84 files, 20175 lines, largest 821. `tests/` counted, vendored code not |
| Line endings | the byte-count check of `AUDIT.md`, over `git ls-files -z` with no exclusions | 0 strays. `.gitattributes` equals the canonical client-bound body, comments apart |
| LibKa0s payload | `diff -r` of the v1.150.0 archive against `libs/LibKa0s` | Only the declared omissions: undeclared icons, `media/sounds`, the Forever data files. No file differs |
| Test kit | `diff -r` of the archive's `testkit` against `tests/_kit` | Empty |
| Provenance | `grep -n 'Bundles \[LibKa0s\]' CLAUDE.md README.md` | `CLAUDE.md:73` only; the icons line follows it |
| Quirks block | the block in `docs/midnight-quirks.md` against `client-quirks.md` | Identical, stamped v2.153.1 |
| Kit suites | every `tests/_kit/test_*.lua` name looked up in `tests/run.lua` | All declared |
| Documentation map | every `docs/*.md` against the four tables | One row each, no dangling row |
| README | Usage length, badges, title, credits | 915 words, longest sub-section 265; linked badges; `(Retail)`; Open Iconic credited |
| Issues | `gh issue list --state all --limit 200 --json number,title,state,labels,url` | 3 open, all `state:untriaged` enhancements; no `state:will-not-do` issue lacking a register row |

Not run: nothing. In-client smoke is the owner's.

## E3. The disabled state (`slash-commands-§7`)

Read again from the code, not from the 2026-12-08 bundle. The census covers the TOC load list, `libs/`
excluded.

| Registered | Undone |
|---|---|
| `core/PGFE.lua:41`, the six `NS.FEATURE_EVENTS` rows | `core/PGFE.lua:140`, `UnregisterEvent` for each |
| `core/SkinSetup.lua:315`, `PLAYER_REGEN_ENABLED`, only while a picker or notice waits | `core/SkinSetup.lua:322`, from the stand-down step at `:443` |
| `modules/Panel.lua:555`, `PLAYER_REGEN_DISABLED`, only in test mode | `modules/Panel.lua:557` |
| `settings/OptionsSetup.lua:146`, the color drag's `C_Timer.NewTimer` | `settings/OptionsSetup.lua:158` |
| `core/DebugLogSetup.lua:156`, the long-frame watch | `core/DebugLogSetup.lua:160` |
| `core/PGFE.lua:126-128`, AceDB profile callbacks | Setup; must survive |
| `hooksecurefunc`, `HookScript` on PGF's dialog and `Menu.ModifyMenu` | One-way. The painter, tooltip, menu and env bodies return at once while stood down; the dialog hook resolves to a hidden panel |

- **Frames.** The panel is the one frame the addon draws; it hides through the library's fader
  (`modules/Panel.lua:734`), which `standalone-windows` routes "an enable or disable" through.
- **Writes.** No handler reachable from an event writes SavedVariables while stood down.
- **Surfaces.** The reserved verbs, the bare `/pgfe`, `config` and the schema CLI answer
  (`tests/test_disabled.lua:423`, `:487`). `perf` answers as an unknown command, as the exemption says.
- **Suite.** Steps 1 to 10 are present. Steps 3, 6 and 10 carry `red under` comments, and each fire in
  step 6 asserts that it reached a handler:

`tests/test_disabled.lua:200`

```
        assertTrue(m.__fireUnconditional(NS.addon, row[1], "player") >= 1, row[1] .. " reached")
```

**Shared subsystems.** The console, options toolkit, dispatcher and test framework are LibKa0s modules
here, each wired by a descriptor and a stub; `tests/test_surface_parity.lua` holds the stubs to the
members the addon calls. No absence was filed.

## E4. Blizzard hooks

`Gethe/wow-ui-source` `live` at `1b7e7107d1f403ecbffa334516e711861f8eb15e` (12.1.7.71586),
`Blizzard_GroupFinder/Mainline/LFGList.lua`: `LFGListApplicationViewer_UpdateApplicantMember` at `:2068`,
`LFGListSearchEntry_Update` at `:3300`, the menu tag `MENU_LFG_FRAME_SEARCH_ENTRY` at `:3498`,
`LFGListUtil_SetSearchEntryTooltip` at `:4428`. All four exist.
