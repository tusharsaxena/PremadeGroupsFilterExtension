Delta: LibKa0s v1.140.1 -> v1.141.0

Item PRR-LK of the PremadeGroupsFilterExtension pre-release remediation run
(`feat/2026-12-24-pre-release-remediation`). A non-interactive run: the owner pre-approved the
command's own recommendations, so there was no interview and no GitHub issue was filed.

## Step 0: the newest bundle's base

`docs/revendor/2026-12-23-v1.140.1/01_DELTA.md` line 1 states `v1.140.0 -> v1.140.1`. The provenance
line at the parent of the v1.140.1 re-vendor commit (`b7e8ed7`) named v1.140.0. Result: `ok`. No base
correction.

## 3a. Claimed version, and the base

    grep -n '[Bb]undles' CLAUDE.md
    -> Bundles [LibKa0s](https://github.com/tusharsaxena/LibKa0s) v1.140.1 (MIT).

The last payload commit (`b7e8ed7`, LN-RV2) left the line at v1.140.1. Before the copy,
`diff -rq` of both payloads against `git archive v1.140.1 LibKa0s testkit` showed only `Only in
<extract>` lines for pruned files (the undeclared icons, the callout sound pack and the Forever-only
files): payload-matches. Base: **v1.140.1**.

    git -C ../LibKa0s log --oneline v1.140.1..v1.141.0
    -> 93ce128f LK-TOY-REC: v1.141.0's release record (...)
       e26471e9 LK-TOY-REL: v1.141.0
       efb3c099 LK-TOY-1: ForeverDB.IsToy (ForeverDB 11), with the world-to-map peel (ForeverDBSpots 1, key 11.4.3.1)
    git -C ../LibKa0s diff --stat v1.140.1 v1.141.0 -- LibKa0s testkit
    -> LibKa0s/ForeverDB.lua, LibKa0s/ForeverDBSpots.lua (new), LibKa0s/LibKa0sForever.xml

## 3b. Actual version

The vendored minors before the copy were v1.140.1's. Line and bytes agreed.

## 3c. Per-file minor delta

Every file `LibKa0s.xml` loads is at the same minor in v1.140.1 and v1.141.0 (the loop over the tag's
`LibKa0s.xml` printed no difference). The two moved files are Forever-only and load through
`LibKa0sForever.xml`: ForeverDB 10 -> 11, ForeverDBSpots new at 1. No cross-major skew.

## 3d. Diffs

After the whole copy, before the prune: `diff -rq --strip-trailing-cr` and `diff -rq` both empty for
`libs/LibKa0s` and `tests/_kit`.

## 3e. Consumption map

Unchanged by this range. The addon looks up no ForeverDB major (one optional lookup in
`tests/test_disabled.lua:36` expects nil, because the addon ships no ForeverDB).

## 3f. Kit revision

    grep -n 'Kit.VERSION' <extract>/testkit/framework.lua tests/_kit/framework.lua
    -> 81 and 81

Unchanged; the pairing rule holds by construction (both payloads copied whole).

## 3g. Contract delta

No major this addon consumes moved a minor. Blockers: none. The changelog's "What a consumer owes"
(load `ForeverDBSpots.lua` by name, re-pin ForeverDB 11, stub `IsToy`) does not apply: no suite here
loads ForeverDB by name or pins it.

## 3h. Unrecorded vendored tags

The listing printed nothing. No span bundle.

## 3i. Icon declaration

Kept unchanged:
`LibKa0s icons: chevron-down, chevron-up, clear, close, confirm, copy, expand, eye, info, minimise, move, reset, settings, volume-high.`
No provenance split needed. No sounds line (the prune removed the callout pack, 362 files, as before).

## 3j. Tests assuming the whole icon folder

None new.

## 3k. Forever declaration

`forever: no` (line kept). The tag's `LibKa0sForever.xml` lists ForeverDB.lua, ForeverDBCreatures.lua,
ForeverDBLoad.lua, ForeverDBSpots.lua, Recipes.lua, RecipesForever.lua, GatherNodes.lua. Code check:
no Forever-only member is read outside comments and the nil-expecting test above. The only TOC
(`PremadeGroupsFilterExtension.toc`) lists `libs\LibKa0s\LibKa0s.xml` and no `LibKa0sForever.xml`;
nothing to change.
