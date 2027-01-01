Delta: LibKa0s v1.149.0 -> v1.150.0

## Base

`grep -n 'Bundles' CLAUDE.md` named v1.149.0 (line 73), and so did `git show 0a098aa:CLAUDE.md`, the last commit that
`git log -1 -- libs/LibKa0s tests/_kit` returns. Its parent named v1.148.0, the base the previous bundle states, so no
correction is owed. The span listing over `docs/revendor/` found no vendored tag without a bundle.

## Payload before the copy

`git -C ../LibKa0s archive v1.149.0 LibKa0s testkit`, then `diff -rq --strip-trailing-cr` against `libs/LibKa0s/` and
`tests/_kit/`: only undeclared icons, the sounds and the ten Forever files are missing here. Nothing had forked.

## Per-file minors

`diff -rq` of the two tags' `LibKa0s/` folders names one file, and `git -C ../LibKa0s diff v1.149.0 v1.150.0 -- LibKa0s`
shows its constant:

| File | Old | New | Here |
|---|---|---|---|
| `ForeverDBCreatures.lua` | 5 | 6 | Pruned under `forever: no` |

Every other file is byte-identical in both tags.

## Test kit

`grep -n 'Kit.VERSION' testkit/framework.lua`: revision 83 -> 84. `degradation.lua` adds `RecipeTaught` to the ForeverDB
members a stand-in answers nil for. Both payloads were copied whole in one commit (the pairing rule).

## Majors this addon looks up

Compat, Core, DebugLog, Env, Launcher, Lifecycle, Media, Options, Schema, Skin, Slash, Tooltip, Widgets. None moved.

## Contract changes under those majors

None.

## Blockers

None. No suite here pins `ForeverDBCreatures` or the kit revision, and no stand-in for ForeverDB is held to the surface.

## Declarations

- **Icons:** kept. The library-drawn names match the tag's `docs/releasing.md` table; `chevron-up` and `chevron-down` are
  also the panel's own (`modules/Panel.lua:97`, `:288`). No suite assumes the whole icon folder.
- **Forever:** `no.` kept. The only ForeverDB mention outside the vendored folders is `tests/test_disabled.lua:36`, which
  allows for its absence. The TOC lists `libs\LibKa0s\LibKa0s.xml` (line 35) and no `LibKa0sForever.xml`.
