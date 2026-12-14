# 02 Candidates: PremadeGroupsFilterExtension, LibKa0s v1.131.1 -> v1.132.0

Sources: the v1.132.0 CHANGELOG block (`git -C ../LibKa0s show v1.132.0:CHANGELOG.md`, lines 1-60) and the new
API documents for the majors that moved (Widgets, Options, Skin, Sim, Perf, and testkit revision 75).

## A. Reached the addon on the re-vendor alone (delivered, not offered)

- **SkinEUI 5** (LK-EUI, PGFE#28's library half): EllesmereUI's inset checkbox border and hover on the panel's
  checkboxes, from the `borderInset` the addon already passes (`modules/Panel.lua:354-355`). The PGFE-28 accent
  ring and square mark remain this addon's own work (M3 item PGFE-28).
- **Kit revision 75**: `T.guardRealName`, `T.assertNoRealName`, `T.REAL_NAME` through `Kit.expose`.
- **OptionsComposeMaster 3, Perf 19**: wording and capture lines this addon never draws (no lock row, no Perf
  probe).

## B. Host change required

- **Sim minor 9 `SampleYou` / `SampleYouAs` and the kit's real-name check (LibKa0s#138).** Pre-decided by the run's
  plan (adopt wherever test or sim draws the player). Finding: nothing to swap here. The addon's only test or sim
  surface is `/pgfe test`, which shows the filter panel alone with the player's current filters and no person in
  it (`tests/test_sample_names.lua:8-9`, `modules/Panel.lua` THE TEST MODE). The repo's player reads are
  `core/Compat.lua:27-38` (the library-absent fallbacks of `UnitName`, `CharacterKey`, `RealmKey`, never drawn),
  `modules/Regions.lua:51` (the home realm, used only to resolve a suffix-less leader name to a region key) and
  `modules/EnvInject.lua:46` (the player's class for PGF's environment), none on a test-mode label. What is
  adoptable is the guard: one `tests/test_testmode.lua` case that runs the whole test mode under
  `T.guardRealName` installed before load.
- **OptionsTabs 19 `muted`**: no section of this addon's settings is switched off by a parent switch that owns a
  tab. Not applicable.
- **WidgetsHeader 5 minimize mark and `W.Fold`**: the panel's collapse is PGFE's own chevron mark tied to its docked
  height under PGF's dialog. Not a candidate in this run (LibKa0s#137's rollout is a separate follow-up in the
  plan).
- **WidgetsFramePick 1**: no anchor-to-a-frame setting here. Not applicable.

## C. Whole-module adoption

- **Sim**, **Perf**: settled. No sim mode (the addon has no combat or event stream to simulate), and the
  performance-§12 no-combat-path exemption (`core/LifecycleSetup.lua:5-6`). Unchanged premise.
