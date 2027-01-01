# PremadeGroupsFilterExtension: version, 2027-01-02

- Base: 2.2.0
- Released as: **2.3.0** (minor), in 48f99bd5. The owner confirmed it on 2027-01-02.
- Set by:
  - b31f2b6650 RV-PG: re-vendor LibKa0s v1.148.0 and add Tool window scale

The whole proposal is in the ready record: `git show 48f99bd5^:docs/pre-release-checklist/2027-01-01/03_VERSION.md`.

## Release notes, as they stand in the README

- Added a Tool window scale setting under Settings → General → Window, which resizes the debug console, its copy window and the skin picker, from half to double size. The filter panel keeps its own size
- Renamed Use the extension's filters to Enable the extension's filters, and corrected its tooltip: with the Dungeons filters open, switching it off also puts your dungeon checkboxes back as they were before Apply
- Added the default to more settings tooltips, including Hide blocked leaders and Show region tags in the Group Finder
- Added your Premade Groups Filter version, its window's state and whether this addon's filter is in place to `/pgfe diagnostics`
- Made the debug console say why the filter panel is hidden and which of this addon's filters Apply used
