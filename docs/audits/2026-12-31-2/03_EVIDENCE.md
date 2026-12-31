# 03. Evidence: Ka0s Premade Groups Filter Extension

Every quotation was read from the tree at `860011b` by the script that wrote this file. Commands ran from the repository root.
`[...]` marks a long line cut short.

## E1. Citations by deviation

### PGE-60

`modules/PanelRows.lua:293-300`

```
-- A numeric box of `digits` digits over filter option `key`, INPUT_GAP right of `after` (its row's
-- label). A value is committed only whole: on Enter or when the box loses focus, never per
-- keystroke (typing `45` would otherwise store `4` first). `accept(n)` stores a valid number and
-- returns true; anything rejected puts the stored value back, so the box never shows a value that
-- is not stored. Escape reverts. Nothing is written while stood down, or while `locked()` answers
-- true (the level box under Smart).
local function numberBox(parent, after, digits, key, accept, tip, locked)
    local box = CreateFrame("EditBox", nil, parent, "InputBoxTemplate")
```

`modules/PanelRows.lua:306-317`

```
    local function resync(self) self:SetText(tostring(NS.Filters.Get()[key] or "")) end
    local function commit(self)
        if stoodDown() then return end
        if locked and locked() then return resync(self) end
        local n = tonumber(self:GetText())
        if n and accept(n) then return end
        NS.Debug("Panel", "%s '%s' refused: %s kept", BOX_NAME[key], self:GetText(), NS.Filters.Get()[key])
        resync(self)
    end
    box:SetScript("OnEnterPressed", function(self) commit(self); self:ClearFocus() end)
    box:SetScript("OnEditFocusLost", commit)
    box:SetScript("OnEscapePressed", function(self) resync(self); self:ClearFocus() end)
```

`modules/PanelRows.lua:356-358`

```
    f.levelBox = numberBox(body, text, 2, "keyLevel", function(n)
        if not NS.Targeting.IsValidLevel(n) then return false end
        NS.Filters.Set("keyLevel", n)
```

`modules/PanelRows.lua:583-585`

```
    f.ageBox = numberBox(body, text, 3, "maxAge", function(n)
        if not NS.Filters.IsWholeInRange(n, NS.Filters.MAX_AGE) then return false end
        NS.Filters.Set("maxAge", n)
```

`modules/Panel.lua:512-514`

```
    f.levelBox:SetText(tostring(filters.keyLevel or ""))
    setLocked(f.levelBox, filters.smartKeyLevel == true)
    f.ageBox:SetText(tostring(filters.maxAge or ""))
```

`../WowAddonStandards/standards/standards/standalone-windows.md:171-173`

```
- **Only Enter or the Save button stores (MUST).** The button sits inside the box's right end. Leaving
  the box, closing the window or refreshing the page **MUST NOT** store the text, and **MUST NOT** wipe
  it.
```

`../WowAddonStandards/standards/standards/standalone-windows.md:228-229`

```
- **A box that cannot move.** A hand-rolled box that stores text in a window moves to `W.SaveBox`. One that
  cannot carries a `## Documented deviations` row saying why.
```

The library's box cannot simply take the place of these two. Its button alone is at least 44 px wide, and these boxes are 28
and 36 px (`12 + 8 * digits`, `modules/PanelRows.lua:301`):

`libs/LibKa0s/WidgetsSaveBox.lua:77`

```
local PAD, MIN_W = 7, 44                -- the button's side padding and least width
```

Every one-line text box in the addon, from `git ls-files '*.lua' | grep -vE '^(libs/|tests/)' | xargs grep -nE
'"EditBox"|InputBoxTemplate|OnEditFocusLost|OnEnterPressed|SaveBox|[eE]ditBox'` (authored, client-loaded Lua; `libs/` and `tests/` left out):

| Box | Verdict |
|---|---|
| Key level, maximum age (`modules/PanelRows.lua:300`) | Stored, on focus lost. **PGE-60** |
| Copy search text (`modules/PanelRows.lua:745`) | Exempt: a copy box |
| Preset name (`modules/PanelRows.lua:670`) | Exempt: a client popup with its own Save button |
| Blocked Leaders name and note (`settings/Blocklist.lua:53`), the skin link (`settings/Panel.lua:285`), the font and texture rows (`:361`, `:365`) | Settings pages: AceGUI's own box, as `options-ui-§36` requires. No `O.SaveBox` call is left |

### PGE-61

`docs/panel-chrome.md:65`

```
| Every option on the panel: a checkbox and its label, the three number boxes, the four dropdown buttons, Save, Save as..., Delete, Apply, Clear, the copy box and its label (`modules/PanelRows.lua`'s `tooltip`) | body (the panel's [...]
```

`docs/smoke-tests.md:526-527`

```
- **APPLY-15. Layout.** Expanded, no label is covered by its input box (key level, min score, max
  age) or by the Smart checkbox. The Smart checkbox sits about 60px right of the level box, and its
```

`docs/smoke-tests.md:549`

```
  toggles the box. Hover the three number boxes, the four dropdown buttons, Save, Save
```

`modules/PanelRows.lua:576-579`

```
local function buildLeaderRow(f, body, y)
    checkRow(f, body, "experiencedLeader", L.EXPERIENCED_LEADER, y, L.LEADER_TOOLTIP)
    return y - ROW_H
end
```

`git grep -n 'numberBox(' -- core modules settings` answers the function and two calls, `modules/PanelRows.lua:356` and `:583`.

### PGE-59

`tests/perf.lua:425-430`

```
    -- The list at size (VIRT): the page's own widgets and one window of binds, whatever the length.
    -- Before the virtual list: 209 widgets at 50 leaders, 805-809 at 200, 2.1 MB and 7.3 MB a draw.
    blocklistList50     = { bytes = 105500, api = 33, frames = 0, widgets = 10, binds = 10 },
    blocklistList200    = { bytes = 105500, api = 33, frames = 0, widgets = 10, binds = 10 },
    blocklistRemove200  = { bytes = 156600, api = 36, frames = 0, widgets = 10, binds = 10 },
    blocklistAdd200     = { bytes = 157400, api = 37, frames = 0, widgets = 10, binds = 10 },
```

`ka0s-bounded lua tests/perf.lua`, three runs with the same byte counts:

| Scenario | Measured | Ceiling | Room |
|---|---|---|---|
| `blocklistList50`, `blocklistList200` | 103383 | 105500 | 2.0% |
| `blocklistRemove200` | 153352 | 156600 | 2.1% |
| `blocklistAdd200` | 154115 | 157400 | 2.1% |

`../WowAddonStandards/standards/standards/performance.md:579-580`

```
- A ceiling is the measured figure plus a small margin (about 2%), with the measured figures and the
  date in a comment beside it, so a later run can tell a regression from a margin.
```

## E2. Mechanical checks

| Check | Command | Result |
|---|---|---|
| Lint | `ka0s-bounded luacheck .` | 0 warnings, 0 errors in 84 files |
| Suite, serial | `ka0s-bounded lua tests/run.lua --jobs 1` | 743 passed, 0 failed, 1 skipped, 744 total |
| Suite, 4 jobs | the same with `--jobs 4` | The same totals |
| Offline perf | `ka0s-bounded lua tests/perf.lua` | Exit 0; 28 budget checks, 0 over |
| Complexity | `ka0s-bounded bash tests/_kit/run-automated-tests.sh --suite complexity --no-bundle` | Pass; 0 warnings, maximum CCN 15, 2228 functions, 15815 NLOC, no crash |
| Drift since the newest bundle | `20261226-134107` at `1fe5e26`, maximum CCN 15, 2110 functions; `git rev-list --count 1fe5e26..HEAD` is 72 | No function crossed a threshold, no file entered the 1000 to 1500 band. The watch list is empty |
| File cap | `git ls-files '*.lua' \| grep -vE '^(libs/\|tests/_kit/)' \| xargs wc -l` | 84 files, 21161 lines, largest `modules/PanelRows.lua` at 825. `tests/` counted, vendored code not |
| Line endings | The byte-count check of `AUDIT.md` over `git ls-files -z`, no exclusions | 0 strays. Pin `* text=auto eol=crlf`, both shebang lines, binaries marked |
| LibKa0s payload | `diff -r --strip-trailing-cr` of `git archive v1.152.0` (commit `dab58d1`) against `libs/LibKa0s` | Only declared omissions: 213 undeclared icon entries, `media/sounds/callout`, ten Forever files. No file differs and none is extra |
| Test kit | The same diff of the archive's `testkit` against `tests/_kit` | Empty |
| Published tag | `git ls-remote origin refs/tags/v1.152.0^{}` in `../LibKa0s` | `dab58d1`, the same commit |
| Re-vendor bundles | `ls docs/revendor`, the 12 newest | v1.150.0, v1.151.0, v1.151.1 and v1.152.0 each have one, with `01_DELTA.md` and `05_SUMMARY.md` |
| Provenance | `grep -n 'Bundles \[LibKa0s\]' CLAUDE.md README.md` | `CLAUDE.md:57` only; the icons line and the forever line follow it |
| Quirks block | Every line of the block in `docs/midnight-quirks.md` looked up in `client-quirks.md` | All 324 found, stamped v2.154.0 |
| Kit suites | Every `tests/_kit/test_*.lua` name looked up in `tests/run.lua` | All declared |
| Documentation map | Every `docs/*.md`, `docs/curseforge.json` and `docs/automated-tests/*.md` against the four tables | One row each, bar the hub itself, whose row is a MAY |
| README | Title, badges, credits | `(Retail)`; three linked badges; Open Iconic (MIT) credited, the one icon set shipped |
| Retired notation | `git grep -nE '§[0-9]+\.[0-9]+'` over the live docs, code and tests, without `tests/_kit/` | None |
| Media | `grep` for texture paths, atlases and escapes over the TOC load list | The addon's own logo twice and one escape built from a library path (`core/SkinSetup.lua:542`). No private copy of library art, no Blizzard atlas |
| Issues | `gh issue list --state all --limit 200 --json number,title,state,labels` | #1, #2 and #29 open, all `state:untriaged`; no `state:will-not-do` issue |

Not run: the Blizzard UI source was not read again; the hook sites have not changed since the run of 2026-12-30 that checked them.
In-client smoke is the owner's.

## E3. The disabled state (`slash-commands-§7`)

Read again from the code, not taken from an earlier bundle. The census covers the TOC load list (38 files, `libs/` excluded).

| Registered | Undone |
|---|---|
| `core/PGFE.lua:41`, the six `NS.FEATURE_EVENTS` rows | `core/PGFE.lua:140`, `UnregisterEvent` for each |
| `core/SkinSetup.lua:315`, `PLAYER_REGEN_ENABLED`, only while a picker or notice waits | `core/SkinSetup.lua:322` |
| `modules/Panel.lua:556`, `PLAYER_REGEN_DISABLED`, only in test mode | `modules/Panel.lua:558`, from the stand-down step |
| `settings/OptionsSetup.lua:146`, the color drag's `C_Timer.NewTimer` | `settings/OptionsSetup.lua:158` |
| `core/DebugLogSetup.lua:156`, the long-frame watch | `core/DebugLogSetup.lua:160` |
| `core/PGFE.lua:126-128`, AceDB profile callbacks | Setup; must survive |
| `hooksecurefunc`, `HookScript` on PGF's dialog, `Menu.ModifyMenu` | One-way. Each body asks the latch first: `modules/EnvInject.lua:76`, `modules/RegionTags.lua:62`, `modules/Blocklist.lua:253`, `:274`, `modules/Panel.lua:765` |

- **Frames.** The filter panel is the one frame the addon shows as its own. The stand-down hides it through the fader
  (`modules/Panel.lua:752`), as the fade rule asks of a disable, and ends the test mode. The skin picker goes down with it.
- **Writes.** No event handler writes SavedVariables while stood down. `addon.OnPanelSeasonData`, the one that can move the key
  level, returns first (`modules/Panel.lua:711`), and so does each number box's commit (`modules/PanelRows.lua:308`).
- **Debug lines added since the last run.** None registers, arms or writes anything. They read state while logging is on.
- **Surfaces.** The reserved verbs, the bare `/pgfe`, `config` and the schema CLI answer. `perf` answers as an unknown command, as the
  performance-§12 exemption says. Left-click opens the settings and the menu keeps *Enabled* live.
- **Library timers.** The addon builds no `W.SaveBox` and no `SearchBox`, so neither box's uncancelable timer can outlive its stand-down.

| Step | `tests/test_disabled.lua` |
|---|---|
| 1 baseline, non-empty and pinned by name | `:151` |
| 2 to 5, disabled by the verb and by the write seam; registry read by name, timers, frames | `:164` |
| 6 survivors, each fire's reach asserted | `:191`, reach at `:200`; the combat-entry event by name at `:269` |
| 7 verbs and refusals | `:423`, `:451` |
| 8 launcher | `:542` |
| 9 re-enable from current settings | `:595` |
| 10 both holds, both orders | `:613` |

Steps 3, 6 and 10 carry their `red under` comments (`:169`, `:199`, `:612`).

`tests/test_disabled.lua:200`

```
        assertTrue(m.__fireUnconditional(NS.addon, row[1], "player") >= 1, row[1] .. " reached")
```

**Shared subsystems.** The console, options toolkit, dispatcher and test framework are LibKa0s modules, each wired by a
descriptor and a stub. No absence was filed. The debug gates called since the last run are in the stub:

`core/DebugLogSetup.lua:28-31`

```
        DebugOnce       = function() end,
        DebugChanged    = function() end,
        DebugForget     = function() end,
        DebugAtEnable   = function() end,
```

## E4. What closed the earlier deviations

**PGE-53.** `CLAUDE.md:24-28`

```
The newest compliance snapshot is the last folder under `docs/audits/`, and each earlier folder is
frozen as it was written. The other records are kept the same way, one dated folder per run:
`docs/revendor/` for every LibKa0s re-vendor (the version vendored now is the provenance line at the
end of this file), `docs/automated-tests/` for the recorded test runs (`RESULTS.md` lists them) and
`docs/pre-release-checklist/` for the release checks.
```

The General row of `docs/settings-panel.md:11` now ends its Window list with *Tool window scale*. No live doc states the vendored version; the versions they name say since when a thing holds.

**PGE-54.** `docs/ARCHITECTURE.md:369`

```
`docs/revendor/<date>-v<tag>/`, `docs/pre-release-checklist/<date>/`, `docs/debug-coverage/<date>/`, `docs/settings/<date>/`, `docs/settings-rework/<date>/` and
```

**PGE-55.** `PremadeGroupsFilterExtension.toc:138-142`

```
# LOAD-BEARING: reads NS.addon, NS.C (defaults\Profile.lua) and Settings.Helpers
# (settings\OptionsSetup.lua) and calls NS.SchemaRuntime.AddRows (settings\Schema.lua) at file scope.
# Its RegisterOptionsPage call queues the Blocked Leaders page (PGFE-3) after General's
# (settings\Panel.lua) and before Profiles'.
settings\Blocklist.lua
```

**PGE-56.** `modules/PanelRows.lua:385`

```
    local dd = NS.MakeDropdown(parent, width)
```

`grep -rn ChatFrameExpandArrow core modules settings tests` answers nothing outside `tests/_kit/`.

**PGE-57.** `modules/Filters.lua:14`

```
local function logChange(key, value) NS.Debug("Set", "filters.%s = %s", key, value) end
```

`modules/Blocklist.lua:179`

```
    NS.Debug("Blocklist", "note changed for %s", entry.name)
```

`modules/Blocklist.lua:135`

```
    if not key then return refused("add", "badName") end
```

`modules/Panel.lua:581`

```
    NS.Debug("Panel", "test mode refused: %s", guard)
```

**PGE-58.** `docs/ARCHITECTURE.md:141-143`

```
  - `char.dungeonSnapshot` — the dungeon ticks Apply replaced (PGE-50). Two writers: `modules/Apply.lua`
    (`Apply.Run` stores them, `Apply.Clear` restores and clears them) and `modules/Presets.lua`
    (`Presets.Load` clears them, after ticking the preset's own dungeons).
```
