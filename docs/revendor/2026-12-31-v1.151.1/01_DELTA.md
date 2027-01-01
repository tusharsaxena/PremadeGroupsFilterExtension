Delta: LibKa0s v1.151.0 -> v1.151.1

The payload comes from `git archive v1.151.1` (`9c695040`). The tag was local on this day:
`git -C ../LibKa0s ls-remote --tags origin v1.151.1` prints nothing. If it moves before it is pushed, that is a
refresh (`06_REFRESH_1.md`).

## Base

`grep -n 'Bundles' CLAUDE.md` names v1.151.0. The last commit on either payload,
`git log -1 --format=%H -- libs/LibKa0s tests/_kit`, is `92ddc21`, and its `CLAUDE.md` names v1.151.0 too. The bundle of
that tag states v1.150.0 as its base, which is what `92ddc21^` carried, so no base needs correcting. Every one of the 49
tags vendored since the first bundle is recorded, so no span bundle is owed.

## Payload before the copy

`diff -rq` of the v1.151.0 tag against `libs/LibKa0s/` and `tests/_kit/`: only the undeclared icons, the sounds, the nine
Forever files and `LibKa0sForever.xml` are missing here. Nothing had forked.

## Per-file minors

Each file `LibKa0s.xml` lists, old against new. Four moved; none is new or gone.

| File | Old | New |
|---|---|---|
| `Options.lua` | 44 | 45 |
| `OptionsWidgets.lua` | 50 | 51 |
| `OptionsSaveBox.lua` | 1 | 2 |
| `WidgetsSaveBox.lua` | 1 | 2 |

The test kit stays at revision 84, byte for byte (`grep -n 'Kit.VERSION'`).

## Majors this addon looks up

Compat, Core, DebugLog, Env, Launcher, Lifecycle, Media, Options, Schema, Skin, Slash, Tooltip, Widgets. Options and
Widgets are the two that moved.

## Contract changes under those majors

Read from `docs/api/Options/` (version 44.5.50 to 45.5.51) and `docs/api/Widgets/` (key ending 1.1.1 to 1.1.2) at the tag.

- **`applyDefault` answers exactly `false` for a row it left alone.** Met already: `settings/OptionsSetup.lua:175` hands
  over `NS.SchemaRuntime.ApplyDefault`, the library schema's own, with no wrapper to drop the answer. No row here is a
  `dialogControl = "EditBox"` row either.
- **`O.DropSaveDrafts(rows)` goes by place.** `core/PGFE.lua:53` calls it with no argument, which still forgets everything.
- **A box bound again inside the two seconds after a save is `"justSaved"`.** The note boxes are pooled and bound again on
  every redraw, so this is a fix that reaches them. No case expects `"saved"` there.

No blockers. No suite pins a minor of the four files. No test assumes the whole icon folder.

## Declarations

- **Icons:** the line is kept. The range adds no library-drawn icon.
- **Forever:** `no.` kept. No addon code names ForeverDB, Recipes or GatherNodes, and no TOC line names
  `LibKa0sForever.xml`.
