Delta: LibKa0s v1.130.0 -> v1.130.1

# 01 Delta: PremadeGroupsFilterExtension

Written 2026-12-10, before the copy, on `feat/2026-12-10-side-findings`, following
`/dev-copilot:wow-revendor-libka0s` (dev-copilot 2.13.1). Library tag v1.130.1 (commit `8fbfb952`, pushed:
`git -C ../LibKa0s ls-remote --tags origin v1.130.1` prints `871239e8... refs/tags/v1.130.1`), the newest
tag by `git -C ../LibKa0s tag --sort=-v:refname | head -1`, taken from
`git -C ../LibKa0s archive v1.130.1 LibKa0s testkit tools | tar -x -C <scratch>/`, never from the working tree.

## Step 0, pre-flight

Run over the whole roster (`../WowAddonStandards/standards/ADDONS.md`, *In-scope addons*) with the spec's block.
Every row reads `ok`. This addon's row:

```
PremadeGroupsFilterExtension  2026-12-09-v1.130.0  base v1.129.0  vendored-before v1.129.0@9ec0570  ok
```

No correction is owed to an earlier bundle.

## 3a, claimed version (the base)

```
$ grep -n '[Bb]undles' CLAUDE.md
54:Bundles [LibKa0s](https://github.com/tusharsaxena/LibKa0s) v1.130.0 (MIT).
$ c=$(git log -1 --format=%H -- libs/LibKa0s tests/_kit)    # 9ec0570 (the v1.130.0 re-vendor)
$ git show "$c:CLAUDE.md" | grep -oE 'Bundles \[LibKa0s\]\([^)]*\) v[0-9]+\.[0-9]+\.[0-9]+'
Bundles [LibKa0s](https://github.com/tusharsaxena/LibKa0s) v1.130.0
$ git log --format='%h %s' "$c..HEAD" -- CLAUDE.md
ef96460 AT: automated test run 20261209-182041
26e8dd2 SD: CLAUDE.md names the 2026-12-08 audit and review; skin is a refused feature verb
```

The two later `CLAUDE.md` commits leave the provenance line alone. As a cross-check, the payload against v1.130.0
(`git -C ../LibKa0s archive v1.130.0 LibKa0s testkit | tar -x -C <scratch>/claimed`, then `diff -rq`): `tests/_kit`
matches exactly, and `libs/LibKa0s` differs only by the `Only in <scratch>/claimed/.../media/icons` lines of the
undeclared icons and `Only in <scratch>/claimed/LibKa0s/media/sounds: callout` (no `LibKa0s sounds:` line, so
sounds are `none`). Both are the declaration working, not drift. Base **v1.130.0**.

```
$ git -C ../LibKa0s log --oneline v1.130.0..v1.130.1
0fb3ee3e SF-LIB: v1.130.1's release record (bundle 20261210-011810, ANALYSIS, RESULTS row, release-notes lines)
8fbfb952 SF-LIB: v1.130.1
67f4cb8f SF-LIB: kit revision 74, the runner reads perf rows wider than five columns
97540632 Merge feat/2026-12-09-addon-polish: LibKa0s v1.130.0
$ git -C ../LibKa0s diff --stat v1.130.0 v1.130.1 -- LibKa0s testkit
 testkit/README.md              |  5 +
 testkit/framework.lua          |  2 +-
 testkit/run-automated-tests.sh | 43 +-
```

No file under `LibKa0s/` changed in the range. One tag in range: v1.130.1.

## 3b, actual version

`grep -hoE 'local (MAJOR, )?[A-Z_]*MINOR *= *("[^"]+", *)?[0-9]+' libs/LibKa0s/*.lua` lists the v1.130.0 minors
(Options 41, OptionsWidgets 48, Core 21, ...). They agree with the claimed v1.130.0. No disagreement.

## 3c, per-file minor delta (`LibKa0s.xml` at v1.130.1: 113 `.lua` files)

The spec's loop over the tag's `LibKa0s.xml`, printing only rows where old and new differ, prints nothing. No
LibStub minor moved, no file was added or removed, no `NEEDS_*` floor rises. No cross-major skew.

## 3d, both diffs (before the copy)

```
$ diff -r --strip-trailing-cr <scratch>/LibKa0s libs/LibKa0s | grep -v '^Only in <scratch>.*/media/icons'
Only in <scratch>/LibKa0s/media/sounds: callout
$ diff -rq <scratch>/LibKa0s libs/LibKa0s | grep -v '^Only in <scratch>.*/media/icons'
Only in <scratch>/LibKa0s/media/sounds: callout
$ diff -rq <scratch>/testkit tests/_kit          # with and without --strip-trailing-cr, the same three
Files <scratch>/testkit/README.md and tests/_kit/README.md differ
Files <scratch>/testkit/framework.lua and tests/_kit/framework.lua differ
Files <scratch>/testkit/run-automated-tests.sh and tests/_kit/run-automated-tests.sh differ
```

The library payload has not forked: the only lines are the pruned undeclared icons and the pruned sound pack. The
kit's three differing files are exactly the three the range changed. No `Only in tests/_kit` or
`Only in libs/LibKa0s` line, so nothing upstream was removed.

## 3e, consumption map

`grep -rnoE 'LibStub\("LibKa0s-[A-Za-z]+-1\.0", true\)' . --include='*.lua'`, outside `libs/` and `tests/`:
Launcher (`core/LauncherSetup.lua:12`), Env (`core/EnvSetup.lua:7`), Media (`core/MediaSetup.lua:9`), Core
(`core/CoreSetup.lua:19`), Compat (`core/Compat.lua:11`), DebugLog (`core/DebugLogSetup.lua:9`), Lifecycle
(`core/LifecycleSetup.lua:13`), Widgets (`core/WidgetsSetup.lua:32`), Skin (`core/SkinSetup.lua:93`,
`modules/Diagnostics.lua:91`), Tooltip (`modules/PanelRows.lua:106`, `:130`), Slash (`settings/Slash.lua:86`),
Schema (`settings/SchemaSetup.lua:187`), Options (`settings/OptionsSetup.lua:11`). Unchanged from v1.130.0. No
major moved a minor, so no module is newly relevant.

## 3f, kit revision and the pairing rule

```
$ grep -n 'Kit.VERSION' <scratch>/testkit/framework.lua tests/_kit/framework.lua
<scratch>/testkit/framework.lua:20:Kit.VERSION = 74
tests/_kit/framework.lua:20:Kit.VERSION = 73
```

Kit revision 73 -> 74. The pairing rule (LibKa0s v1.9.0 or newer takes kit revision 11 or newer in the same commit)
is met by construction: both payloads are copied whole in one commit. No addon suite pins `KIT_VERSION`
(`grep -rn 'KIT_VERSION\|Kit.VERSION' tests --include='*.lua' | grep -v '/_kit/'` is empty), so the CHANGELOG's
"a suite pinning `KIT_VERSION` 73 re-pins 74" owes nothing here.

## 3g, contract delta

No major moved a minor (3c), so no library API document moved and the intersection with 3e is empty. The kit
document `docs/api/testkit/version-74-docs.md` at v1.130.1 says "no public member moves. One file changes,
`run-automated-tests.sh`", and a five-column perf table "renders byte for byte as before". This addon's
`tests/perf.lua:347-349` prints five columns (`scenario iters ms/iter api/iter bytes/iter`), so its runner output
is unchanged. `grep -rn '__Attach[A-Za-z]*' . --include='*.lua' --exclude-dir=libs --exclude-dir=Libs
--exclude-dir=_kit` is empty.

### Blockers

None.

## 3h, tags vendored and never recorded

The spec's listing (horizon 2026-10-22): 27 vendored tags, 27 recorded, unrecorded list empty. No span bundle.

## 3i, the icon declaration

```
$ grep -n 'LibKa0s icons:' CLAUDE.md
55:LibKa0s icons: chevron-down, chevron-up, clear, close, confirm, copy, eye, info, move, reset, settings, volume-high.
```

The next non-blank line after the provenance line, kept unchanged. The provenance line ends at `(MIT).`, so no
split. The v1.130.1 CHANGELOG block adds no library-drawn icon, so the declaration needs no new name. Hand lists
have drifted before (KickCD `tests/test_mediasetup.lua:28`, WhatGroup `tests/test_mediasetup.lua:19`), and the
owner's in-client smoke stays the backstop, since a pruned icon resolves to a path and draws blank. No
`LibKa0s sounds:` line, so sounds stay `none`.

## 3j, tests that assume the whole icon folder

`grep -rn "media/icons\|lib.ICONS\|\.ICONS)" tests --include='*.lua' | grep -v '/_kit/'` is empty. No blocker.

## Other pre-copy reads

- README provenance line: `grep -n -i 'bundles \[LibKa0s' README.md` is empty. Nothing to remove.
- Dead stub mirrors: `grep -rn '__releaseChrome' . --include='*.lua' --exclude-dir=libs --exclude-dir=_kit` is empty.
- Not a refresh: the provenance tag (v1.130.0) differs from the newest tag (v1.130.1).
- Baseline gate before the copy: `luacheck .` 0 / 0 in 78 files; `lua tests/run.lua` 639 passed, 0 failed, 1 skipped.
