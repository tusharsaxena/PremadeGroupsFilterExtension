Delta: LibKa0s v1.150.0 -> v1.151.0

Item SB-PGFE-01 of the save box run (Ka0sAddonsCommonTasks `docs/2026-12-31-SAVE_BOXES/`). The payload comes from
`git archive v1.151.0` (`ac03634a`). The tag was local on this day: `git -C ../LibKa0s ls-remote --tags origin v1.151.0`
prints nothing. If it moves before it is pushed, this is a refresh (`06_REFRESH_1.md`).

## Base

`grep -n 'Bundles' CLAUDE.md` names v1.150.0, and the newest bundle (`2026-12-30-v1.150.0`) ends there. No span bundle is
owed and no base needs correcting.

## Payload before the copy

`diff -rq --strip-trailing-cr` of the v1.150.0 tag against `libs/LibKa0s/` and `tests/_kit/`: only the undeclared icons,
the sounds and the ten Forever files are missing here. Nothing had forked.

## Per-file minors

`git -C ../LibKa0s diff --stat v1.150.0 v1.151.0 -- LibKa0s testkit tools` names five files.

| File | Old | New |
|---|---|---|
| `Options.lua` | 43 | 44 |
| `OptionsWidgets.lua` | 49 | 50 |
| `OptionsSaveBox.lua` | new | 1 |
| `WidgetsSaveBox.lua` | new | 1 |
| `LibKa0s.xml` | | loads the two new files |

The test kit stays at revision 84, byte for byte.

## Majors this addon looks up

Compat, Core, DebugLog, Env, Launcher, Lifecycle, Media, Options, Schema, Skin, Slash, Tooltip, Widgets.

## Contract changes under those majors

- **A `dialogControl = "EditBox"` row is a save box.** No row of this addon is one: `grep -rn dialogControl settings` is
  empty. `skin.font` and `skin.texture` (`settings/Panel.lua`) are `skipRender` rows the library's Skin tab draws as
  dropdowns.
- **A row's `set` now says whether it stored.** Used by those rows only, so not reached here.

## Blockers, fixed in this commit

- **A profile change, copy or reset owes `O.DropSaveDrafts()`.** `core/PGFE.lua`'s `reloadProfile` calls it first. Case:
  `tests/test_reset.lua`.
- **The library-absent stub** (`settings/OptionsSetup.lua`) lacked the three new members, and
  `tests/test_surface_parity.lua` said so. `SaveBox` and `SaveBoxState` answer nil, `DropSaveDrafts` does nothing.
- **The harness load list** (`tests/loader.lua`) names the library's files one by one, so it gains the two new ones.

No suite pins an Options or OptionsWidgets minor.

## Declarations

- **Icons:** the line is kept. The save box's check mark is `confirm`, which is declared.
- **Forever:** `no.` kept. No TOC line names `LibKa0sForever.xml`.
