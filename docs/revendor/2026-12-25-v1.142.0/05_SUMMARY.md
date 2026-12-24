# Summary: LibKa0s v1.141.0 -> v1.142.0

- Base v1.141.0 (provenance line), new v1.142.0. Minors: Callout 8 -> 9, CalloutSettings 7 -> 8,
  WaypointArrow 5 -> 6, WaypointArrowSettings 3 -> 4, Toast 5 -> 6, Feed 5 -> 6, FeedModel 9 -> 10,
  FeedInput 3 -> 4; none of these majors is consumed here. Kit revision 81 on both sides.
- No span bundle, no base correction, no refresh file.
- Delivered for free: nothing visible (every new setting defaults to the old literal, and the addon
  uses none of the four widgets).
- Contract blockers: none.
- Declarations kept unchanged: icons (14 names), `LibKa0s forever: no.`. Prunes: 5826 undeclared
  icon files, 362 sound files, 8 Forever-only files (ForeverDB.lua, ForeverDBCreatures.lua,
  ForeverDBLoad.lua, ForeverDBSpots.lua, GatherNodes.lua, LibKa0sForever.xml, Recipes.lua,
  RecipesForever.lua). TOC unchanged. No provenance split; README credits unchanged (same icon set);
  no dead stub mirrors.
- Adopted: nothing. Declined: nothing. Deferred: the Callout, WaypointArrow, Toast and Feed opacity,
  sound and tag-size settings, to the next settings coverage pass (`02_CANDIDATES.md`).
- Gate (Retail only): `ka0s-bounded lua tests/run.lua` 708 passed, 0 failed, 1 skipped (709);
  `ka0s-bounded luacheck .` 0/0 in 84 files; `ka0s-bounded lua tests/perf.lua` exit 0. Test count
  unchanged, so the README badge and docs/test-cases.md stay in step.
