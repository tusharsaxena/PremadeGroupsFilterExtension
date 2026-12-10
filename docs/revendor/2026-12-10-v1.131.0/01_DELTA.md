Delta: LibKa0s v1.130.1 -> v1.131.0

# 01 Delta: PremadeGroupsFilterExtension

Written 2026-12-10, before the copy, on `feat/2026-12-10-v1131-revendor` (item RV-PGFE of the collection's
2026-12-10 LibKa0s v1.131.0 re-vendor and adoption pass), following `/dev-copilot:wow-revendor-libka0s`
(dev-copilot 2.15.0). Library tag v1.131.0 (commit `1eb4f011`, pushed:
`git -C ../LibKa0s ls-remote --tags origin v1.131.0` prints `503b26c7... refs/tags/v1.131.0`), the newest tag by
`git -C ../LibKa0s tag --sort=-v:refname | head -1`, taken from
`git -C ../LibKa0s archive v1.131.0 LibKa0s testkit tools | tar -x -C <scratch>/new`, never from the working tree.

## Step 0, pre-flight

Run for this addon (the other roster rows are their own items in this pass):

```
PremadeGroupsFilterExtension  2026-12-10-v1.130.1  base v1.130.0  vendored-before v1.130.0@90e746c  ok
```

No correction is owed to an earlier bundle.

## 3a, claimed version (the base)

```
$ grep -n '[Bb]undles' CLAUDE.md
55:Bundles [LibKa0s](https://github.com/tusharsaxena/LibKa0s) v1.130.1 (MIT).
$ c=$(git log -1 --format=%H -- libs/LibKa0s tests/_kit)    # 90e746c (the v1.130.1 re-vendor)
$ git show "$c:CLAUDE.md" | grep -oE 'Bundles \[LibKa0s\]\([^)]*\) v[0-9]+\.[0-9]+\.[0-9]+'
Bundles [LibKa0s](https://github.com/tusharsaxena/LibKa0s) v1.130.1
$ git log --format='%h %s' "$c..HEAD" -- CLAUDE.md
(empty)
```

The two agree. Cross-check against v1.130.1 (`git -C ../LibKa0s archive v1.130.1 LibKa0s testkit | tar -x -C
<scratch>/claimed`, then `diff -rq --strip-trailing-cr`): `tests/_kit` matches exactly; `libs/LibKa0s` differs
only by the `Only in <scratch>/claimed/.../media/icons` lines of the undeclared icons and
`Only in <scratch>/claimed/LibKa0s/media/sounds: callout` (no `LibKa0s sounds:` line, so sounds are `none`). Both
are the declarations working. Base **v1.130.1**.

The run's task text said this addon's provenance line names v1.130.0. It names v1.130.1 (the side-findings run's
`SF-RV` re-vendor, `90e746c`), and the spec takes the base from the line, so the base is v1.130.1. The range
v1.130.0..v1.130.1 changed only the kit (revision 74), and it is recorded in `docs/revendor/2026-12-10-v1.130.1/`.

```
$ git -C ../LibKa0s log --oneline v1.130.1..v1.131.0
1eb4f011 PF-LK-03: v1.131.0's release record (bundle 20261210-150428, ANALYSIS, RESULTS row, release-notes line)
034cfdcb PF-LK-03: v1.131.0
7b1687f1 PF-LK-02: review fix, say plainly that the perfParent default is a claim a host must correct
889da520 PF-LK-04: review fix, a skin picker closed in combat settles the default only after combat
75db4188 PF-LK-04: a skin picker closed with no choice leaves the client's default skin
075790de PF-LK-02: TooltipBlock Guard passes perf.Note a parent so placement is observed
247cee3e PF-LK-01: Perf report says (no bucket fired) for an empty bucket table
86dfe54f Merge feat/2026-12-10-side-findings: LibKa0s v1.130.1
$ git -C ../LibKa0s diff --stat v1.130.1 v1.131.0 -- LibKa0s testkit
 LibKa0s/OptionsSkinPicker.lua      | 40 +-
 LibKa0s/OptionsSkinPickerQueue.lua | 74 +-
 LibKa0s/Perf.lua                   | 12 +-
 LibKa0s/TooltipBlock.lua           | 25 +-
```

One tag in range: v1.131.0. Nothing under `testkit/` changed.

## 3b, actual version

`grep -hoE 'local (MAJOR, )?[A-Z_]*MINOR *= *("[^"]+", *)?[0-9]+' libs/LibKa0s/*.lua` lists 113 constants at the
v1.130.1 minors (TooltipBlock 2, OptionsSkinPicker 12, OptionsSkinPickerQueue 2, Perf 17, ...). They agree with
the claimed v1.130.1. No disagreement.

## 3c, per-file minor delta (`LibKa0s.xml` at v1.131.0: 113 `.lua` files)

The spec's loop, printing only rows where old and new differ:

| File | Old | New |
|---|---|---|
| `TooltipBlock.lua` | `MINOR` 2 | 3 |
| `OptionsSkinPicker.lua` | `PICKER_MINOR` 12 | 13 |
| `OptionsSkinPickerQueue.lua` | `QUEUE_MINOR` 2 | 3 |
| `Perf.lua` | `MINOR` 17 | 18 |

Every other file is unchanged. No file was added or removed, no major is new, no `NEEDS_*` floor rises. The
consumer is behind on exactly these four, which the copy closes. No cross-major skew remains after it.

## 3d, both diffs (before the copy)

```
$ diff -rq --strip-trailing-cr <scratch>/new/LibKa0s libs/LibKa0s | grep -v '^Only in <scratch>.*/media/icons'
Files <scratch>/new/LibKa0s/OptionsSkinPicker.lua and libs/LibKa0s/OptionsSkinPicker.lua differ
Files <scratch>/new/LibKa0s/OptionsSkinPickerQueue.lua and libs/LibKa0s/OptionsSkinPickerQueue.lua differ
Files <scratch>/new/LibKa0s/Perf.lua and libs/LibKa0s/Perf.lua differ
Files <scratch>/new/LibKa0s/TooltipBlock.lua and libs/LibKa0s/TooltipBlock.lua differ
Only in <scratch>/new/LibKa0s/media/sounds: callout
$ diff -rq <scratch>/new/LibKa0s libs/LibKa0s | grep -v '^Only in <scratch>.*/media/icons'     # the same five
$ diff -rq <scratch>/new/testkit tests/_kit && echo kit-same
kit-same
```

The four differing files are exactly the four the range changed. The rest is the declarations (undeclared icons,
the `callout` sound pack). No `Only in libs/LibKa0s` or `Only in tests/_kit` line, so nothing upstream was removed.

## 3e, consumption map

`grep -rnoE 'LibStub\("LibKa0s-[A-Za-z]+-1\.0", true\)' . --include='*.lua'`, outside `libs/` and `tests/`:
Env (`core/EnvSetup.lua:7`), Lifecycle (`core/LifecycleSetup.lua:13`), Media (`core/MediaSetup.lua:9`), Launcher
(`core/LauncherSetup.lua:12`), Compat (`core/Compat.lua:11`), Core (`core/CoreSetup.lua:19`), DebugLog
(`core/DebugLogSetup.lua:9`), Widgets (`core/WidgetsSetup.lua:32`), Skin (`core/SkinSetup.lua:93`,
`modules/Diagnostics.lua:91`), Tooltip (`modules/PanelRows.lua:106`, `:130`), Options
(`settings/OptionsSetup.lua:11`), Schema (`settings/SchemaSetup.lua:187`), Slash (`settings/Slash.lua:86`).
Unchanged from v1.130.1.

Of the three majors that moved, only **Options** is consumed (the skin picker: `core/SkinSetup.lua:302`
`NS.SkinPickerSpec`, `:379` `O.SkinPicker`, `:430` `O.SkinVerb`). **Perf** has no lookup: the addon holds the
performance-§12 no-combat-path exemption and wires no perf harness (`core/LifecycleSetup.lua:5-6`,
`settings/Slash.lua:8-9`). **TooltipBlock** has no lookup.

## 3f, kit revision and the pairing rule

```
$ grep -n 'Kit.VERSION' <scratch>/new/testkit/framework.lua tests/_kit/framework.lua
<scratch>/new/testkit/framework.lua:20:Kit.VERSION = 74
tests/_kit/framework.lua:20:Kit.VERSION = 74
```

Kit revision 74 on both sides. The pairing rule (LibKa0s v1.9.0 or newer takes kit revision 11 or newer in the same
commit) is met by construction: both payloads are copied whole in one commit. No addon suite pins `KIT_VERSION` or
any `MODULES` entry (`grep -rn 'KIT_VERSION\|Kit.VERSION\|MODULES' tests --include='*.lua' | grep -v '/_kit/'` is
empty), so the CHANGELOG's re-pin obligations (TooltipBlock 2 -> 3, OptionsSkinPicker 12 -> 13,
OptionsSkinPickerQueue 2 -> 3) owe nothing here.

## 3g, contract delta

Majors that moved (3c) intersected with majors consumed (3e): **Options** only.

```
$ git -C ../LibKa0s show v1.131.0:docs/api/Options/version-41.5.48.4.7.2.9.18.3.2.4.22.2.13.7.5.8.8.13.3.1.2.5.2-docs.md | head -20
| Supersedes | version 41.5.48.4.7.2.9.18.3.2.4.22.2.13.7.5.8.8.12.2.1.2.5.2 (v1.130.0 – v1.130.1) — the same surface;
  a skin picker closed with no choice stored no skin for a profile whose store held none |
```

The one behavioural change under an unchanged surface is OptionsSkinPicker 13 / Queue 3 (`PF-LK-04`): every close
the player makes now reads `spec.get` and, when it answers no skin (nil, `""`, not a string), applies and writes
`Skin:DefaultSkin()` through `spec.set` (new document, *What changed at this version*, lines 24-29). Its
consumer line (line 31): "A host whose `get` already answers `DefaultSkin()` for an empty store sees no change."

This addon's `get` is `NS.SkinChoice` (`core/SkinSetup.lua:302-304`), which answers
`S.Get(SKIN_PATH) or NS.DEFAULT_SKIN` (`core/SkinSetup.lua:182-186`), and `NS.DEFAULT_SKIN` is
`Skin:DefaultSkin()` (`core/SkinSetup.lua:105`). It never answers no skin, so the settle never fires here. The
picker's `onClose` (`pickerClosed`) and `O.HideSkinPicker` (`NS.HideSkinPicker`, `core/SkinSetup.lua:351`) are
unchanged contracts. Not a blocker.

Perf 18 (`PF-LK-01`, `(no bucket fired)` under an empty bucket table) and TooltipBlock 3 (`PF-LK-02`, `perfParent`)
change majors this addon does not look up. Not read further.

`grep -rn '__Attach[A-Za-z]*' . --include='*.lua' --exclude-dir=libs --exclude-dir=Libs --exclude-dir=_kit` is
empty.

### Blockers

None.

## 3h, tags vendored and never recorded

The spec's listing (horizon 2026-10-22): 28 vendored tags, 28 recorded, unrecorded list empty. No span bundle.

## 3i, the icon declaration

```
$ grep -n 'LibKa0s icons:' CLAUDE.md
56:LibKa0s icons: chevron-down, chevron-up, clear, close, confirm, copy, eye, info, move, reset, settings, volume-high.
```

The next non-blank line after the provenance line, kept unchanged. The provenance line ends at `(MIT).`, so no
split. The v1.131.0 CHANGELOG block adds no library-drawn icon. Hand lists have drifted before (KickCD
`tests/test_mediasetup.lua:28`, WhatGroup `tests/test_mediasetup.lua:19`), and the owner's in-client smoke stays the
backstop, since a pruned icon resolves to a path and draws blank. No `LibKa0s sounds:` line, so sounds stay `none`.

## 3j, tests that assume the whole icon folder

`grep -rn "media/icons\|lib.ICONS\|\.ICONS)" tests --include='*.lua' | grep -v '/_kit/'` is empty. No blocker.

## Other pre-copy reads

- README provenance line: `grep -n -i 'bundles \[LibKa0s' README.md` is empty. Nothing to remove.
- Dead stub mirrors: `grep -rn '__releaseChrome' . --include='*.lua' --exclude-dir=libs --exclude-dir=_kit` is empty.
- Not a refresh: the provenance tag (v1.130.1) differs from the newest tag (v1.131.0).
- Baseline gate before the copy: `luacheck .` 0 / 0 in 78 files; `lua tests/run.lua` 639 passed, 0 failed, 1 skipped.
