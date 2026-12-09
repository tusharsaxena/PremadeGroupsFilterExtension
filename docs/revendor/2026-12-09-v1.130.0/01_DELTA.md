Delta: LibKa0s v1.129.0 -> v1.130.0

# 01 Delta: PremadeGroupsFilterExtension

Written 2026-12-09, before the copy, by the re-vendor executor of the 2026-12-09 addon polish (Ka0sAddonsCommonTasks
`docs/2026-12-09-ADDON_POLISH/`, P4 follow-up). Library tag v1.130.0 (commit `b59690cd`, pushed:
`git -C ../LibKa0s ls-remote --tags origin v1.130.0` prints `refs/tags/v1.130.0`), taken from
`git -C ../LibKa0s archive v1.130.0 LibKa0s testkit tools | tar -x -C <scratch>/`, never from the working tree.

## Step 0, pre-flight

Run over the whole roster (`../WowAddonStandards/standards/ADDONS.md`, *In-scope addons*) with the spec's block.
Every row reads `ok`. This addon's row:

```
PremadeGroupsFilterExtension  2026-12-08-v1.129.0  base v1.124.1  vendored-before v1.124.1@a440575  ok
```

No correction is owed to an earlier bundle.

## 3a, claimed version (the base)

```
$ grep -n '[Bb]undles' CLAUDE.md
54:Bundles [LibKa0s](https://github.com/tusharsaxena/LibKa0s) v1.129.0 (MIT).
$ c=$(git log -1 --format=%H -- libs/LibKa0s tests/_kit)    # a440575 (the v1.129.0 re-vendor)
$ git show "$c:CLAUDE.md" | grep -oE 'Bundles \[LibKa0s\]\([^)]*\) v[0-9]+\.[0-9]+\.[0-9]+'
Bundles [LibKa0s](https://github.com/tusharsaxena/LibKa0s) v1.129.0
$ git log --format='%h %s' "$c..HEAD" -- CLAUDE.md
(empty)
```

The two agree. Base **v1.129.0**. `git -C ../LibKa0s log --oneline v1.129.0..v1.130.0` lists 26 commits, one tag
(v1.130.0). `git -C ../LibKa0s diff --stat v1.129.0 v1.130.0 -- LibKa0s testkit` reads 18 files changed, 506
insertions(+), 82 deletions(-).

## 3b, actual version

`grep -hoE 'local (MAJOR, )?[A-Z_]*MINOR *= *("[^"]+", *)?[0-9]+' libs/LibKa0s/*.lua` reads 113 constants, those of
v1.129.0 file for file. Against `git -C ../LibKa0s archive v1.129.0 LibKa0s testkit`, `diff -rq` of `LibKa0s` against
`libs/LibKa0s` lists only `Only in <extract>/LibKa0s/media/...` lines (the undeclared icons and the `callout` sound
pack the prune removed), and of `testkit` against `tests/_kit` nothing. Claim and fact agree.

## 3c, per-file minor delta (`LibKa0s.xml` at v1.130.0: 113 `.lua` files, the same list as v1.129.0)

`diff <(git -C ../LibKa0s show v1.129.0:LibKa0s/LibKa0s.xml) <(git -C ../LibKa0s show v1.130.0:LibKa0s/LibKa0s.xml)`
is empty: no file added or removed, so `tests/loader.lua`'s file list needs no edit. The spec's loop, moved rows only:

| File | Old | New |
|---|---|---|
| `Callout.lua` | `LibKa0s-Callout-1.0`, 7 | 8 |
| `WaypointArrow.lua` | `LibKa0s-WaypointArrow-1.0`, 3 | 4 |
| `Options.lua` | `LibKa0s-Options-1.0`, 40 | 41 |
| `OptionsWidgets.lua` | `WIDGETS_MINOR` 47 | 48 |
| `OptionsFlow.lua` | `FLOW_MINOR` 3 | 4 |
| `OptionsHeader.lua` | `HEADER_MINOR` 1 | 2 |
| `OptionsCompose.lua` | `COMPOSE_MINOR` 21 | 22 |
| `OptionsComposeMaster.lua` | `MASTER_MINOR` 1 | 2 |
| `Sim.lua` | `LibKa0s-Sim-1.0`, 7 | 8 |
| `SimPanel.lua` | `SIM_PANEL_MINOR` 12 | 13 |
| `SimPanelRender.lua` | `RENDER_MINOR` 5 | 6 |

Comment-only changes with no minor: `Schema.lua` (the `S.ApplyDefault` doc comment) and `SimTimeline.lua`. No
`NEEDS_*` floor rises. No file is behind: no cross-major skew.

## 3d, both diffs

Against v1.130.0, before the copy (`diff -rq --strip-trailing-cr <scratch>/LibKa0s libs/LibKa0s`): the 13 files above
(the 11 moved plus `Schema.lua` and `SimTimeline.lua`) differ, and 216 `Only in <scratch>/LibKa0s/media/...` lines are
the undeclared icons and the sound pack. The byte diff (`diff -rq`, no strip) reads the same 13 files: both sides are
CRLF (`tr -dc '\r' | wc -c` is non-zero on both `Options.lua` copies), so nothing is a line-ending disagreement.
`testkit` against `tests/_kit`: `README.md`, `framework.lua`, `prose_lists.lua`, `prose_selftests.lua`, `secrets.lua`
differ. No `Only in libs/LibKa0s` or `Only in tests/_kit` line: nothing was removed upstream.

Read against the base tag (3b) the payload is clean, so every difference above is the release, not a fork.

## 3e, consumption map

```
$ grep -rnoE 'LibStub\("LibKa0s-[A-Za-z]+-1\.0", true\)' . --include='*.lua' | grep -v 'libs/' | grep -v 'tests/'
core/MediaSetup.lua:9      LibKa0s-Media-1.0
core/Compat.lua:11         LibKa0s-Compat-1.0
core/LifecycleSetup.lua:13 LibKa0s-Lifecycle-1.0
core/CoreSetup.lua:19      LibKa0s-Core-1.0
core/LauncherSetup.lua:12  LibKa0s-Launcher-1.0
core/EnvSetup.lua:7        LibKa0s-Env-1.0
core/DebugLogSetup.lua:9   LibKa0s-DebugLog-1.0
core/WidgetsSetup.lua:32   LibKa0s-Widgets-1.0
core/SkinSetup.lua:93      LibKa0s-Skin-1.0
modules/Diagnostics.lua:91 LibKa0s-Skin-1.0
modules/PanelRows.lua:106, :130  LibKa0s-Tooltip-1.0
settings/SchemaSetup.lua:187     LibKa0s-Schema-1.0
settings/OptionsSetup.lua:11     LibKa0s-Options-1.0
settings/Slash.lua:86            LibKa0s-Slash-1.0
```

Unchanged from v1.129.0. Of the majors that moved, only `LibKa0s-Options-1.0` is consumed. Callout, WaypointArrow
and Sim are unconsumed (Step 5, class C).

## 3f, kit revision and the pairing rule

```
$ grep -n 'Kit.VERSION' <scratch>/testkit/framework.lua tests/_kit/framework.lua
<scratch>/testkit/framework.lua:20:Kit.VERSION = 73
tests/_kit/framework.lua:20:Kit.VERSION = 72
```

Kit 72 -> 73. The pairing rule (LibKa0s v1.9.0 or newer takes kit revision 11 or newer in the same commit) holds by
construction: both payloads are copied whole in one commit, which is why they move together.
`grep -rnE 'KIT_VERSION|Kit\.VERSION|MODULES\.' tests --include='*.lua' | grep -v /_kit/` is empty: no suite here pins
the kit revision or a module minor, so nothing re-pins.

## 3g, contract delta

Majors read: Options (moved and consumed). Documents:
`docs/api/Options/version-40.5.47.3.7.2.9.18.3.1.4.21.1.13.7.5.8.8.12.2.1.2.5.2-docs.md` at v1.129.0 (4761 lines)
against `docs/api/Options/version-41.5.48.4.7.2.9.18.3.2.4.22.2.13.7.5.8.8.12.2.1.2.5.2-docs.md` at v1.130.0 (4846
lines). `grep -rn '__Attach[A-Za-z]*' . --include='*.lua' --exclude-dir=libs --exclude-dir=Libs --exclude-dir=_kit` is
empty: this addon hands no member to an `__Attach*` seam.

What moved without changing shape, each bound to what this addon hands over:

- **OptionsComposeMaster 2, the Test mode row's `default = false`** (new document, *What changed at this version:
  Reset all settings ends test mode (`LG-03`)*). `settings/Panel.lua:65` passes `defaults = { ..., testMode = false }`,
  which `emitNoted` applies over the literal, so the row reads `false` before and after. No change on screen.
- **OptionsFlow 4, a no-subgroup row after a subsection is reported** through `geterrorhandler` (new document, first
  *What changed* section, `LG-09`). `grep -rn 'subgroup' settings/*.lua` is empty: no host row here carries a
  `subgroup`, so no host row can follow one. The composed Master controls rows are the library's and covered by its
  own `tests/test_options_flow.lua`. The trial run (below) printed no report.
- **OptionsCompose 22, skin tooltip wording** (`LG-05`). This addon composes no `FontGroup` or `BarGroup`
  (`grep -rn 'FontGroup\|BarGroup' core modules settings` hits only the library-absent stub), and no test or smoke row
  quotes the old words.
- **Options 41, a new published member `O.RefuseInCombat`** (`LG-07`). Not a contract change on its own, but see the
  blocker below.

### Blockers

1. **The library-absent Options stub lacks `RefuseInCombat`.** `tests/test_surface_parity.lua` (*the Options helpers
   stub carries the whole live surface*) holds the stub in `settings/OptionsSetup.lua` to the live surface. Found by a
   trial re-vendor in a scratch copy of this repo (payloads copied, provenance rolled, prune run, then
   `~/.claude/dev-copilot/bin/ka0s-bounded lua tests/run.lua`): `636 passed, 1 failed, 1 skipped`, the failure
   `LibKa0s-Options-1.0: the degraded stub diverges from the live surface in 1 place(s) — RefuseInCombat is missing
   (live: function)`. The fix, in the re-vendor commit: `H.RefuseInCombat = function() return false end` (no library,
   no combat lock to refuse through). Evidence: new document's `O.RefuseInCombat` (O41) entry; LibKa0s
   `LibKa0s/Options.lua:549` at v1.130.0.

No other blocker. The trial run printed no `OptionsFlow` report.

## 3h, tags vendored and never recorded

The spec's listing (horizon `2026-10-22`):

```
vendored: v1.75.0 v1.75.1 v1.75.2 v1.76.0 v1.77.0 v1.80.0 v1.81.0 v1.82.0 v1.83.0 v1.84.0 v1.85.0 v1.89.0 v1.90.0
          v1.91.0 v1.92.0 v1.93.0 v1.105.0 v1.106.0 v1.107.0 v1.108.0 v1.109.0 v1.112.0 v1.113.0 v1.124.0 v1.124.1
          v1.129.0
unrecorded: (empty)
```

Nothing to write: no span bundle.

## 3i, the icon declaration

```
$ grep -n 'LibKa0s icons:' CLAUDE.md
55:LibKa0s icons: chevron-down, chevron-up, clear, close, confirm, copy, eye, info, move, reset, settings, volume-high.
```

It is the next non-blank line after the provenance line (54), which ends its own line: no split owed. **Kept as is.**
The v1.130.0 CHANGELOG block adds no library-drawn icon and no candidate adopted below draws a new catalog name, so
the closed set and the host seam reads of the v1.129.0 bundle stand. Hand lists have drifted before (KickCD
`tests/test_mediasetup.lua:28`, WhatGroup `tests/test_mediasetup.lua:19`); the owner's in-client smoke is the
backstop, since a pruned icon resolves to a path and draws blank. No `LibKa0s sounds:` line, so sounds are `none`
and the prune removes the `callout` pack, as at v1.129.0.

## 3j, tests that assume the whole icon folder

`grep -rn "media/icons\|lib.ICONS\|\.ICONS)" tests --include='*.lua' | grep -v '/_kit/'` is empty. No blocker.

## Dead stub mirrors

`grep -rn '__releaseChrome' . --include='*.lua' --exclude-dir=libs --exclude-dir=_kit` is empty.
