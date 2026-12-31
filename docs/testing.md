# Testing — Ka0s Premade Groups Filter Extension

## The green commit gate

All three MUST pass before every commit (testing-§4):

```sh
lua tests/run.lua      # the headless suite, Lua 5.1
lua tests/run.lua --jobs auto   # sharded: every suite stands on its own
~/.claude/dev-copilot/bin/ka0s-bounded luacheck .   # 0 warnings / 0 errors
```

`luacheck` loads no kit, so it runs through the bounded runner (testing-§15); the suite bounds itself.

Toolchain: [`DEPENDENCIES.md`](../DEPENDENCIES.md). The suite needs a sibling `../LibKa0s` checkout
for the vendor gate's two payload cases (they SKIP without it).

## The harness

`tests/run.lua` on the vendored LibKa0s kit (`tests/_kit/`, never edited). `tests/loader.lua` builds
a fresh, isolated addon per case from the TOC's own file list; `tests/wow_mock.lua` extends the kit's
base mock with what this addon reads (region, realm, season data, spec, combat, the AceDB `char`
scope, a real `hooksecurefunc`) and installs the PGF fake (`tests/pgf_fake.lua`) before any addon
file loads.

Suites reach the harness as `local T = _G.PGFE_TEST` and build instances with the three factories,
each taking an `opts` table and returning `(NS, env, mock)`:

- `T.newAddon(opts)` — every file loaded.
- `T.bootAddon(opts)` — plus `OnInitialize`.
- `T.enableAddon(opts)` — plus `OnEnable`.

Named suites the standard requires: `test_surface_parity` (testing-§8), `test_vendor_sync`
(testing-§11, delegating to the kit), `test_disabled` (slash-commands-§7: the ten steps, built from
`T.enableAddon()` and the kit recorders, with the feature events pinned by name (`NS.FEATURE_EVENTS`, listed in `performance.md`) and the
library's `perf` hold taken as a test-only second holder). Kit suites, declared by
directory: `test_eol`, `test_prose`, `test_layout_cap`, `test_diagnostics_contract`,
`test_lizard_sighted`, `test_skin_values` and `test_skin_switch` (skinning-§1, kit revision 50),
`test_client_globals` (clients-§6), `test_toc_paths` (toc-file-§5: every `core/`, `modules/` and
`settings/` path a TOC comment names exists; kit revision 68, LibKa0s v1.124.0) and
`test_foreverdb_loads` (performance-§14: no addon code loads ForeverDB itself). The
typed-value gate has no allow rows here (`Kit.skinValues` in `tests/run.lua`); the switch test's
surfaces are declared in `tests/skin_surfaces.lua`, and a surface left out of that list is not tested.
From kit revision 58 each setter family a surface draws (texture, color, font, shadow) has to move on
its own; the window's bands and edge also take `expect = "texture"`, so the skin's band art is asked
to move as well as its tint. Every panel control and label is declared (SD-SK-PGFE, 2026-11-20). The
Region tags tab's preview line is not: the kit's AceGUI widgets have no FontString to spy, and its
face is guarded by the library's own suite.

`test_glyphs` wires the kit's display-glyph guard (`T.assertDisplayGlyphs`, kit revision 45): every
string literal outside `libs/` and `tests/` carries only characters every shipped skin face draws.
`defaults/Realms.lua`'s realm lists are marked `glyph: data` (lookup keys, never drawn; the Russian
names are Cyrillic, which no shipped face draws).

`test_sample_names` holds preview-mode's *Every name comes from the library* (standard v2.120.0,
LibKa0s#104): no `Sample…`/`Mock…` person literal in any tracked file outside `tests/`, `libs/` and the
frozen bundles. The addon draws no sample person at all (it runs no sim, and the test mode shows the
panel with nobody in it), so the guard keeps it that way. `test_menu_selected` proves the panel's four
menus mark their selection apart from a plain row under every shipped skin (skinning-§4, *A selected
entry reads apart*).

`test_fade` (FF-2, LibKa0s#98, kit revision 76) pins the General > Window tab's three fade rows, Tool
window scale and its reach to an open debug console (LibKa0s#167), the windows its tooltip names (LibKa0s#179), their place before Skin and the config the library reads (`W.FadeConfig`), and the filter panel's fades
docked and alone: in, out, a reversal by a double toggle, 0 s and the switch off, an alone panel
fading out where it stands and docking once hidden, and the stand-down; and the test mode's own paths
with the fades live: combat, the skin picker, PGF's dialog while the mode is on with the Alt-Z guard,
and the collapsed panel (TS-1 to TS-4 of `docs/test-sim/2026-12-16/`). The kit runs every fade
instantly, so the other suites' end states need nothing; the ramp cases switch the library to
`W.FadeMode("live")`, step it with `W.FadeStep` and put the mode back with `W.FadeMode(nil)`. The
mock's `Hide` runs no `OnHide`, so the alone case fires it itself (`f:__fire("OnHide")`), as the
client does on the fade-out's real Hide.

`lua tests/run.lua --list` prints the case inventory; it is committed as
[`test-cases.md`](test-cases.md), and its pass count is the README's `[tests]` badge. Regenerate both
in the change that moves the count (testing-§5).

A leader's or applicant's name can arrive as a secret value. `T.secret(name)` stands in for one, and
`T.installSecretType(m)` makes `type()` answer "string" for it as the client does; it returns the
restore function, which the case calls before it ends. The `secret` cases in `test_regiontags`,
`test_envinject` and `test_blocklist` drive every guard on such a name with the library's own probe
(TS-1 of `docs/test-sim/2026-12-30/`).

## Suite order and `--jobs`

`lua tests/run.lua --jobs N` (or `--jobs auto`) fans the suites out to N child runs, each with
`--shard I/N`. Every shard loads every suite file but runs only its own contiguous slice of the
suite list in `tests/run.lua`, and `auto` picks N from the machine, so the slice boundaries move
from one machine to the next. **Every suite has to stand on its own**: it may not lean on state an
earlier suite left behind, and it must not leave state a later one would trip on. The kit's only
hook is `afterSuite`; there is no before-suite hook.

This suite needs no helper for it. Each case builds its own instance through `T.newAddon`,
`T.bootAddon` or `T.enableAddon` (a fresh mock and a fresh load per call), so no case reads an
addon an earlier suite stood up. A suite that moves process-wide library state (the fade mode, for
one) puts it back in the same case. Keep new suites that way.

To check one suite alone, run it as its own shard: `lua tests/run.lua --shard I/N`, where N is the
number of entries in the suite list (49 today) and I the suite's place in it. A sweep of every I is
the full isolation check; the gate's `--jobs auto` line is what catches a new order dependency.

## Contracts later tasks build on

Moved from `docs/ARCHITECTURE.md` (PGE-36). Recorded here because the plan names them provisionally.

| What | Exact name | Notes |
|---|---|---|
| Stand-down accessor | **`NS.IsStoodDown()`** | Published by `core/LifecycleSetup.lua`; true while a hold is taken; production takes one, `disabled` (no perf harness is wired, so nothing takes the library's `perf` hold). The plan's provisional `NS.Lifecycle:IsStoodDown()` does not exist: use `NS.IsStoodDown()` (or `NS.Lifecycle:IsDown()`). Every hook body returns at once when it answers true. |
| Disabling in a test | `NS.addon:OnSlashCommand("disable")`, or `NS.addon.Settings.Helpers.Set("enabled", false)` | Both go through the write seam to the latch. **`NS.addon:Disable()` is not the stand-down** (that is AceAddon's, and the kit fake does not model it). |
| Test factories | **`T.newAddon(opts)`**, **`T.bootAddon(opts)`**, **`T.enableAddon(opts)`** on `local T = _G.PGFE_TEST` | Each returns `(NS, env, mock)`, env and mock the same table. `newAddon`: files loaded. `bootAddon`: + `OnInitialize` (db, migrations). `enableAddon`: + `OnEnable` (events, settings category, launcher, latch). |
| Factory `opts` | `currentRegion`, `realmName`, `mapTable`, `specID`, `role`, `classFile`, `inCombat` seed the mock; `skip` (file list), `mock` (fn), `addonName`, `afterFile` (fn, run after each addon file) | See `tests/loader.lua`. |
| Mock fields | `currentRegion`, `realmName`, `mapTable`, `mapUIInfo`, `seasonBest`, `specID`, `role`, `classFile`, `inCombat`, `fireEvent(name, ...)`, `pgf`, `hooks`, `prints`, `popupsShown`, `reloads`, `installEUI(spec)` / `eui` | `tests/wow_mock.lua`; `hooksecurefunc` is a real post-hook. Assigning a mock key sets that global (`m.PremadeRegions = {...}`). |
| PGF fake | `tests/pgf_fake.lua` (the plan's Task 6 fake, verbatim) | Installed by the mock builder before any addon file loads; handle at `mock.pgf`. |
| EllesmereUI fake | `m.installEUI{ child, pgfSkin, masterOff, entries }` from a factory's `mock` option | Opt-in (absent by default). Installs `EllesmereUI.RegisterSkin`, `EllesmereUIDB`, `C_AddOns`; `m.eui.dispatch(name)` is the login dispatch, `m.eui.dispatchAll()` the live one; the facade records every primitive call (`m.eui.calls`, `callsFor`, `count`). |
| Slash registry | `NS.COMMANDS` (positional triples) and `NS.SlashCommands` (the dispatcher) | `apply` and `clear` sit in `settings/Slash.lua`'s table and delegate to `NS.Apply`. |
| Feature events | append `{ "EVENT", "MethodName" }` to `NS.FEATURE_EVENTS` at file load | `core/PGFE.lua` registers the list on enable and stand-up and unregisters it on stand-down. Teardown/rebuild steps go in `NS.STAND_DOWN` / `NS.STAND_UP`. |
| Spec readers | `NS.Compat.GetSpecialization()`, `NS.Compat.GetSpecializationInfo(i)` | `core/Compat.lua`, through `LibKa0s-Compat-1.0`; use these rather than the bare globals. |
| Identity readers | `NS.Compat.RegionalNames()`, `NS.Compat.UnitCharacterName(unit)`, `NS.Compat.CharacterKey()`, `NS.Compat.RealmKey()` | `core/Compat.lua`, through `LibKa0s-Compat-1.0` (minor 4); no caller yet, and any character- or realm-keyed read uses these. |
| Defaults | `NS.C.PROFILE`, `NS.C.CHAR_DEFAULTS`, `NS.C.GLOBAL_DEFAULTS` | `defaults/Profile.lua`; db at `NS.addon.db` (== `NS.db`). |
| Perf | No Perf instance | performance-§12 exemption; the re-arm trigger is in `docs/ARCHITECTURE.md` -> `## Documented deviations`. |

## The four suites, and which checkpoint each gates

| Suite | Command | Commit / run | Release (the tag) |
|---|---|---|---|
| `lint` | `~/.claude/dev-copilot/bin/ka0s-bounded luacheck .` | **gates** | gates |
| `tests` | `lua tests/run.lua` | **gates** | gates |
| `perf` | `lua tests/perf.lua` (six offline scenarios, plus 28 frame-budget checks (the Blocked Leaders list at size and the stepped report fill among them) through `tests/_kit/perf_budget.lua` (performance-§13); the addon holds the performance-§12 exemption and ships them anyway, see [`performance.md`](performance.md)) | recorded, never fails a run or blocks a commit | gates |
| `complexity` | `bash tests/_kit/run-automated-tests.sh --suite complexity` (the sighted shadow) | recorded, never fails a run or blocks a commit | gates, with zero functions above CCN 15 and `blindFiles` 0; from kit 41 a `lizard` crash or bound is complexity `fail` with every figure zeroed and the crashed file named (`crashedFiles`) |

The release gate is evaluated by `/dev-copilot:bump-version` from the run's `manifest.json`
(automated-tests-§3). The record itself: [`automated-tests/README.md`](automated-tests/README.md).

## Test mode and simulator

The test mode (`/pgfe test`, R7-PG) shows the attached panel alone, with the player's **live** filters
drawn through the one render path (`Panel.Refresh`); there is no placeholder data set, no builder and no
held state word, so nothing in it needs seeding. The owner ruled on 2026-12-31 that it stays so: no words
after `/pgfe test` for rare states of the panel (TS-9 of `docs/test-sim/2026-12-14/`). Alone it carries the library's amber test strip under
its title band, and the mode word on its collapsed title (TS-1 of `docs/test-sim/2026-12-09/`). On the
panel alone, presets (with Premade Groups Filter's Dungeons part, PGFE-27) and the EllesmereUI checkbox
accent (PGFE-28) behave as they do docked: the part follows the category the closed dialog was last
on, and the ring and square are snapped at the dialog's effective scale (TS-5 and TS-6 of
`docs/test-sim/2026-12-14/`). Its headless stand-ins are the `test mode:` cases
(`tests/test_testmode.lua`), and the panel-alone cases in `tests/test_presets.lua` and
`tests/test_skin_eui.lua`; its in-game checks are TEST-1 to TEST-9. The panel alone fades in when
the mode puts it up and fades out where it stands, docking under PGF's dialog once hidden, through
combat, the skin picker, the dialog and the collapsed panel alike; the `fade:` cases in
`tests/test_fade.lua` and FADE-4, FADE-5, FADE-9 and FADE-10 cover it (TS-1 to TS-4 of
`docs/test-sim/2026-12-16/`).

The addon ships **no simulator** (preview-mode's simulator is a MAY). Each event-driven feature, and why
no scenario step drives it (preview-mode, *Kept current at every release*, *Coverage*):

| Feature | Why no scenario step |
|---|---|
| Season data arrives and Smart moves the key level | `modules/Season.lua` reads `C_ChallengeMode` and `C_MythicPlus` directly, not through `NS.Compat` (which wraps only the spec and identity readers), so a Sim seam over `NS.Compat` would answer nothing; the readout the test mode draws is already the live one |
| A spec change | Its effect is a `pgfe_*` variable in PGF's per-result expression environment, which draws nothing of this addon's |
| Region tags on Group Finder search and applicant rows | They ride Blizzard's protected Group Finder painters; fabricating search results or applicants would feed `C_LFGList`-owned frames, which taints, and a simulator acts on no real player. The Region tags tab's preview line is the static stand-in: every tag, and the unknown realm's `?` (TS-2) |
| A loading screen re-asks the season data and re-places the panel | The player sees it on every `/reload` |
| PGF's dialog docks and undocks the panel | The player drives it directly (TEST-2). With the fade on, the `fade:` cases pin the docked fades and the dock and undock while the mode is on (TS-3), and FADE-2, FADE-3 and FADE-10 check them |
| Combat ends the test mode | A combat-only transition, which a simulator refuses; the `test mode:` combat case and TEST-4 cover it, and the `fade:` combat case and FADE-10 the fade-out it starts (TS-1) |
| A block takes the leader's groups off the list at once (PGFE-3) | The group list is Blizzard's `C_LFGList` results; a seam over `NS.Compat` cannot fabricate them without tainting Blizzard's frames or handing an invented `resultID` to the client. The `blocklist:` refilter case and BLOCK-1 cover it. In combat the groups stay until the next search; the `debug: a block says when` case and BLOCK-15 cover that |
| Hovering a blocked leader's listing adds *Blocked by PGFE* (PGFE-3) | The tooltip is Blizzard's, filled by `LFGListUtil_SetSearchEntryTooltip` over a real `resultID`. The Blocked Leaders page's General tab previews the line through the hook's own `Blocklist.TooltipLine()` (TS-1 of `docs/test-sim/2026-12-14/`, BLOCK-8) |
| The right-click menu offers Block or Unblock (PGFE-3) | Blizzard's `Menu` over a real search entry. The `blocklist:` menu cases (a protected and a non-ASCII leader among them, TS-3 and TS-4) and BLOCK-1 cover it |
| An EllesmereUI accent change recolors the rings (PGFE-28) | It needs EllesmereUI's own options; the test mode already shows the rings live where the gate holds. The `eui accent:` cases (the panel alone among them, TS-6) and SKIN-61 cover it |
| A profile change drops an unsaved blocklist note | It is text in a settings box, which the test mode does not show, and a simulator changes no profile. The `leader note:` cases (`tests/test_save_boxes.lua`) and BLOCK-13 cover it |

The deep re-look behind each release's `## Preview and simulation data` answer is recorded under
`docs/test-sim/<date>/`.

## In game

[`smoke-tests.md`](smoke-tests.md) — the checks the headless suite cannot make.
