# Summary: LibKa0s v1.149.0 -> v1.150.0

- **Base:** v1.149.0, from the provenance line. No span bundle and no base correction.
- **Moved:** `ForeverDBCreatures.lua` 5 -> 6, which this addon prunes, and the test kit 83 -> 84. After the prunes
  `libs/LibKa0s/` is unchanged from v1.149.0.
- **For free:** nothing the player sees.
- **Blockers:** none.
- **Icons:** line kept, 14 declared. The prune removed what the whole copy brought back: 5826 icon files and 362 sound
  files, none of them shipped before.
- **Forever:** `no.` kept. Pruned: `ForeverDB.lua`, `ForeverDBCreatures.lua`, `ForeverDBLoad.lua`, `ForeverDBSources.lua`,
  `ForeverDBSpots.lua`, `ForeverDBStore.lua`, `GatherNodes.lua`, `Recipes.lua`, `RecipesForever.lua` and
  `LibKa0sForever.xml`. No TOC line changed.
- **Credits:** unchanged; Open Iconic is still the only icon set shipped.
- **Adopted:** nothing. **Declined:** nothing.
- **Owed in game:** nothing new.
- **Gate:** `lua tests/run.lua` 714 passed, 0 failed, 1 skipped, and the same with `--jobs auto`. `luacheck .` 0/0 in 84
  files.
