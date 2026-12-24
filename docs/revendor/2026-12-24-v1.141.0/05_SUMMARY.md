# Summary: LibKa0s v1.140.1 -> v1.141.0

- Base v1.140.1 (provenance line), new v1.141.0. Minors: ForeverDB 10 -> 11 and ForeverDBSpots new at
  1, both Forever-only; every file `LibKa0s.xml` loads is unchanged. Kit revision 81 on both sides.
- No span bundle, no base correction, no refresh file.
- Delivered for free: nothing (the whole range is Forever-only and pruned here).
- Contract blockers: none.
- Declarations kept unchanged: icons (14 names), `LibKa0s forever: no.`. Prunes: 362 sound files,
  8 Forever-only files (ForeverDB.lua, ForeverDBCreatures.lua, ForeverDBLoad.lua, ForeverDBSpots.lua,
  GatherNodes.lua, LibKa0sForever.xml, Recipes.lua, RecipesForever.lua). TOC unchanged (no
  `LibKa0sForever.xml` line). No provenance split; README credits unchanged; no dead stub mirrors.
- Adopted: nothing. Declined: nothing. Deferred: none needed.
- Gate (Retail only): `lua tests/run.lua` 708 passed, 0 failed, 1 skipped (709); the same with
  `--jobs auto` 708/0/1 (16 shards); `ka0s-bounded luacheck .` 0/0 in 84 files; `lua tests/perf.lua`
  exit 0. README badge and docs/test-cases.md (708) unchanged and in step.
