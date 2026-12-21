# 05 Summary: PremadeGroupsFilterExtension, LibKa0s v1.137.0 -> v1.138.0

- **Tag:** v1.137.0 -> v1.138.0 (local tag, commit `7ad5fbc1`); base from the `CLAUDE.md` provenance line, confirmed
  by the last payload commit `e99a900`. Per-file minors in `01_DELTA.md` (34 rows, six new files, no new major).
  Kit revision 78 -> 81.
- **Span bundle (3h):** none. **Base correction (Step 0):** none.
- **Delivered free (class A):** header title bound (#140), kept tab bodies across every switch and a first visit
  above the fold (#160), the 0.08 icon crop inside the library's own widgets, a stepped diagnostics report on an
  opted-in console (#154).
- **Contract blockers, fixed in this commit:** `tests/loader.lua` regenerated from the tag's `LibKa0s.xml` (six new
  files, six Forever files out); the Options stub gains `KeepProbe`; three `tests/perf.lua` byte ceilings raised by
  re-measurement (`tabFilters` 92000, `tabWindow` 101000, `blocklistFirstOpen` 149100; no widget, call or frame
  more); a `tests/test_disabled.lua` comment.
- **Icons and the Forever opt-in:** `LibKa0s icons:` line kept (fourteen names); `LibKa0s forever: no.` added under
  it. The prune kept 16 icon files and removed 5826 (the whole catalog the copy brought back), removed the 362
  callout sound files (no `LibKa0s sounds:` line), and removed 7 Forever files (`LibKa0sForever.xml`,
  `ForeverDB.lua`, `ForeverDBCreatures.lua`, `ForeverDBLoad.lua`, `Recipes.lua`, `RecipesForever.lua`,
  `GatherNodes.lua`). The TOC does not list `LibKa0sForever.xml`. No provenance split. README credits unchanged
  (Open Iconic still the only shipped set). No dead stub mirror.
- **Adopted in this commit:** nothing. **Adopt: this run** (IR-R-PremadeGroupsFilterExtension): icon crop sites and
  zoom floor, the #154 check, #160 where named.
- **Declined:** none filed; the rest deferred, out of scope (see `03_DECISIONS.md`).
- **Gate:** `ka0s-bounded lua tests/run.lua` 707 passed, 0 failed, 1 skipped (708), the same with `--jobs auto`
  (16 shards); `ka0s-bounded luacheck .` 0 warnings / 0 errors in 84 files; `ka0s-bounded lua tests/perf.lua` exit
  0. Retail-only addon, so the Forever kit profile does not apply.
