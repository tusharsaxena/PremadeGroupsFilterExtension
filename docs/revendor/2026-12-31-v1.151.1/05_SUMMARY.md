# Summary: LibKa0s v1.151.0 -> v1.151.1

- **Base:** v1.151.0, from the provenance line. Options 44 to 45, OptionsWidgets 50 to 51, OptionsSaveBox 1 to 2,
  WidgetsSaveBox 1 to 2. Test kit 84, unchanged.
- **Blockers:** none. `applyDefault` already hands the library the schema's own answer.
- **Delivered by the copy:** the green look on a leader's note lasts over a redraw, and a refresh makes less garbage.
  Offline, the two list redraws, the remove and the add each allocate 5280 bytes less. Their ceilings in `tests/perf.lua`
  stay as they were.
- **Adopted, declined, unreached:** nothing; there was no candidate, so there is no `04_EXECUTION_PLAN.md`.
- **Declarations:** icons and forever lines kept. The prune left the declared icons, and removed the 362 sound files, the
  nine Forever files and `LibKa0sForever.xml` that the copy had brought. No TOC line, README credit or stub changed.
- **Live docs:** the vendored version in `docs/ARCHITECTURE.md` and `docs/module-map.md`.
- **Gate:** `luacheck` 0 warnings and 0 errors in 86 files; the suite 731 passed, 0 failed, 1 skipped, with 4 jobs and
  with 1; the offline perf run passes.
- **Owed in game:** nothing new. BLOCK-12 and BLOCK-13 cover the save box.
- **Open upstream:** the tag is local until it is pushed.
