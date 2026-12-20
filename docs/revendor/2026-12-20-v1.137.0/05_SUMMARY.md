# 05 Summary: PremadeGroupsFilterExtension, LibKa0s v1.135.0 -> v1.137.0

- **Tag:** v1.135.0 -> v1.137.0 (local tag, commit `3a37d229`); base from the `CLAUDE.md` provenance line, confirmed
  by the last payload commit `550953d`. v1.136.0 was never vendored here and needs no record. Per-file minors in
  `01_DELTA.md` (23 rows, seven new files, new major Stepper). Kit revision 76 -> 78.
- **Span bundle (3h):** none. **Base correction (Step 0):** none.
- **Delivered free (class A):** shown-only skin repaint (Skin 20), stepped first-show font preload (OptionsScroll 14,
  OptionsMedia 6), stepped skin-picker first open (OptionsSkinPicker 15).
- **Contract blockers, fixed in this commit:** DebugLog stub gains `CancelReport` and DebugLogTiming's `OpenTimer`,
  `TimingNote`, `Timings`, `TimingSection`, `WatchLongFrames`; Options stub gains `ViewSwitch`, `ForgetTabs`;
  `tests/run.lua` lists the kit's `test_foreverdb_loads`; `tests/loader.lua` lists the seven new library files in
  XML order; `tests/test_disabled.lua` leaves the library's own event frames (ForeverDBLoad's PEW frame, the
  Stepper idle frame) out of its registration count and fire count. `W.SearchBox` debounce: no search box in this
  addon, nothing owed. `Skin:Repaint` shown-only: no suite moved.
- **Icons:** `LibKa0s icons:` line kept (fourteen names). The prune kept 16 icon files and removed 5826 (the whole
  catalog the copy brought back, all sets), plus the 362 callout sound files (no `LibKa0s sounds:` line). No
  provenance split. README credits unchanged (Open Iconic still the only shipped set). No dead stub mirror.
- **Adopted in this commit:** nothing. **Adopt in PL-R-PremadeGroupsFilterExtension:** the class B rows of
  `02_CANDIDATES.md`, as far as the run's audit names them.
- **Declined:** none filed; Verdict, IconBrowser, Feed deferred, out of scope for this run.
- **Gate:** `ka0s-bounded lua tests/run.lua` 701 passed, 0 failed, 1 skipped (702), the same with `--jobs auto`
  (16 shards); `ka0s-bounded luacheck .` 0 warnings / 0 errors in 84 files; `ka0s-bounded lua tests/perf.lua` exit
  0. Retail-only addon, so the Forever kit profile does not apply.
