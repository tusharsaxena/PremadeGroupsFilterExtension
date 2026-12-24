Delta: LibKa0s v1.141.0 -> v1.142.0

Item PRR2-LK of the PremadeGroupsFilterExtension pre-release remediation round 2
(`feat/2026-12-25-pre-release-remediation-2`). A non-interactive run: the owner pre-approved the
pre-release check's remediations, so there was no interview, no new surface was adopted and no GitHub
issue was filed.

## Step 0: the newest bundle's base

`docs/revendor/2026-12-24-v1.141.0/01_DELTA.md` line 1 states `v1.140.1 -> v1.141.0`, and the
provenance line before that re-vendor named v1.140.1. Result: `ok`. No base correction.

## 3a. Claimed version, and the base

    grep -n '^Bundles' CLAUDE.md
    -> Bundles [LibKa0s](https://github.com/tusharsaxena/LibKa0s) v1.141.0 (MIT).

Before the copy, `diff -rq --strip-trailing-cr` of both payloads against `git archive v1.141.0 LibKa0s
testkit` showed only `Only in <extract>` lines for pruned files (undeclared icons, the call-out sound
pack, the Forever-only files): payload-matches. Base: **v1.141.0**.

    git -C ../LibKa0s diff --stat v1.141.0 v1.142.0 -- LibKa0s testkit
    -> Callout.lua, CalloutSettings.lua, Feed.lua, FeedInput.lua, FeedModel.lua, Toast.lua,
       WaypointArrow.lua, WaypointArrowSettings.lua (8 files, +177 -26)

The range is the library's first settings coverage pass (LibKa0s#164, `PIL-BLD-LK`).

## 3b. Actual version

The vendored files matched v1.141.0 byte for byte (modulo the prunes). Line and bytes agreed.

## 3c. Per-file minor delta

| Major | File | v1.141.0 | v1.142.0 |
|---|---|---|---|
| LibKa0s-Callout-1.0 | Callout.lua | 8 | 9 |
| LibKa0s-Callout-1.0 | CalloutSettings.lua | 7 | 8 |
| LibKa0s-WaypointArrow-1.0 | WaypointArrow.lua | 5 | 6 |
| LibKa0s-WaypointArrow-1.0 | WaypointArrowSettings.lua | 3 | 4 |
| LibKa0s-Toast-1.0 | Toast.lua | 5 | 6 |
| LibKa0s-Feed-1.0 | Feed.lua | 5 | 6 |
| LibKa0s-Feed-1.0 | FeedModel.lua | 9 | 10 |
| LibKa0s-Feed-1.0 | FeedInput.lua | 3 | 4 |

Every other file at its v1.141.0 minor (LibKa0s `CHANGELOG.md`, v1.142.0 block). No new file, no new
major, no new `NEEDS_*` floor. No cross-major skew.

## 3d. Diffs

After the whole copy, before the prune: `diff -rq --strip-trailing-cr` and `diff -rq` both empty for
`libs/LibKa0s` and `tests/_kit`.

## 3e. Consumption map

None of the four moved majors is consumed: `grep -rnE 'Callout|Toast|WaypointArrow|LibKa0s-Feed'` over
the addon's own `.lua`, `.toc` and `.xml` files (excluding `libs/` and `tests/_kit/`) finds nothing.
They load through `LibKa0s.xml` but this addon never looks them up.

## 3f. Kit revision

    grep -n 'Kit.VERSION =' <extract>/testkit/framework.lua tests/_kit/framework.lua
    -> 81 and 81

Unchanged; the pairing rule holds by construction (both payloads copied whole).

## 3g. Contract delta

No major this addon consumes moved a minor. Blockers: none. Every new setting defaults to the previous
literal, so nothing a player sees changes. No suite here pins Callout, WaypointArrow, Toast or Feed.

## 3h. Unrecorded vendored tags

None (v1.141.0 is recorded in `docs/revendor/2026-12-24-v1.141.0/`). No span bundle.

## 3i. Icon declaration

Kept unchanged:
`LibKa0s icons: chevron-down, chevron-up, clear, close, confirm, copy, expand, eye, info, minimise, move, reset, settings, volume-high.`
The prune kept 16 files and removed 5826; no `LibKa0s sounds:` line, so the 362-file call-out pack
was removed, as before. No provenance split needed.

## 3j. Tests assuming the whole icon folder

None new.

## 3k. Forever declaration

`LibKa0s forever: no.` kept. The tag's `tools/prune-icons.lua` reads the line and removed the eight
Forever-only files: ForeverDB.lua, ForeverDBCreatures.lua, ForeverDBLoad.lua, ForeverDBSpots.lua,
GatherNodes.lua, LibKa0sForever.xml, Recipes.lua, RecipesForever.lua. The only TOC
(`PremadeGroupsFilterExtension.toc`) names no `LibKa0sForever.xml`; nothing to change.
