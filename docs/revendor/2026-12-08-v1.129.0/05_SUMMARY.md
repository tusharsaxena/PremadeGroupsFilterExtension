# 05 Summary: PremadeGroupsFilterExtension, LibKa0s v1.124.1 -> v1.129.0

Written 2026-12-08 by the M6 executor of the collection sweep (Ka0sAddonsCommonTasks
`docs/2026-12-08-COLLECTION_SWEEP/`, item `RV-PremadeGroupsFilterExtension`).

## The delta

- Base v1.124.1 from the `CLAUDE.md` provenance line, which agrees with the last payload commit (`11b72f5`). Five
  tags in range: v1.125.0, v1.126.0, v1.127.0, v1.128.0, v1.129.0.
- 46 file constants moved and six files are new (Recipes, RecipesForever, GatherNodes, Export, ExportWindow,
  IconBrowserLease); none removed. Kit revision 68 -> 72. No `NEEDS_*` floor rises. The per-file table is in
  `01_DELTA.md` 3c.
- Step 0 pre-flight ok; no span bundle (every vendored tag recorded); no base correction.

## Blockers

Three new members the library-absent stubs must mirror, held by `Kit.assertSurfaceParity` (seen red right after
the copy, 3 failures): `Sl:PerfHeldLine`, `O.SkinNoticeArm`, `S.Escape`. Fixed in the re-vendor commit.

## What arrived for free (class A)

The LKA-7 receiver renames (no member moved), the LKA-25 secret-safe size readers in `MakeResizable` and
`dhNumber`, the Skin tab's 8 px gap after its skin note (library-drawn, owner-visible), and kit 69 to 72.

## The copy

- Both payloads copied whole from `git archive v1.129.0`; content and byte diffs empty before the prune.
- Provenance rolled to v1.129.0, the `LibKa0s icons:` line kept (twelve names). The tag's `prune-icons.lua` kept
  the declared icons and removed the undeclared icons and every sound pack (no `LibKa0s sounds:` line). README
  credits unchanged (Open Iconic only). No provenance split, no dead stub mirror.
- `tests/loader.lua` gained the six new files in XML order. No suite pinned a moved minor or the kit revision.
- Doc lines rolled: `docs/ARCHITECTURE.md:34`, `docs/module-map.md:4`.

## Adopted

| Surface | Commit |
|---|---|
| Re-vendor (payloads, provenance, loader list, stub mirrors) | `a440575` |
| `Core.PixelStop` / `Core.RefreshPixels` on the panel (ISS-LK132) | `2df7315` |
| `TextRow{gapBelow}` / `Section{gapAbove}` (ISS-LK127) | `c780194` |

## Declined

Fifteen rows in Ka0sAddonsCommonTasks `docs/2026-12-08-COLLECTION_SWEEP/plan-data/declines/
PremadeGroupsFilterExtension.md`, collected into the run's `DECLINES.md` for the owner's review. **No GitHub issue
was filed** (owner ruling for this run). In short: the two owner-ruled `12` spacers; SkinNoticeArm (PGE-30 already
made the retry an edge); the Slash perf hold (nothing retired); function tooltips (none dynamic); `S.Escape`
(prefix shape); Footer `pixelStopAt`, `place.width`, `unchangedSuffix`, `SetTint`, the Sim panel fields,
`CreateMediaPicker`, the IconBrowser seams (no site here); Export and Recipes (whole modules with nothing to feed);
the kit hook recorder (the addon's own call-through mock).

## Skipped or unreached

None. The sweep's other mandated items (LootHistory Export, AuraMaster place width, TradeCraft, ItemSearch,
CharacterLedger CL-9, SkinNoticeArm where `NOTICE_RETRY` exists) are other addons'.

## Gates

| Stage | luacheck | lua tests/run.lua |
|---|---|---|
| Before the copy | 0/0 in 78 files | 627 passed, 0 failed, 1 skipped, 628 |
| After the copy, before the stub mirrors | 0/0 | 624 passed, 3 failed, 1 skipped, 628 |
| Re-vendor commit | 0/0 | 627 passed, 0 failed, 1 skipped, 628 |
| B1 commit | 0/0 | 629 passed, 0 failed, 1 skipped, 630 |
| B2 commit | 0/0 | 631 passed, 0 failed, 1 skipped, 632 |

Retail-only: no Forever run is owed. Smoke rows owed in game: APPLY-30 and PANEL-7 (Result blank).
