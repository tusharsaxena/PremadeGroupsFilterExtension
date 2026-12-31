# Profiles — Ka0s Premade Groups Filter Extension

AceDB profiles hold only the **profile** scope: the master switch (`enabled`), *Enable the extension's
filters* (`filtersActive`), *Show region tags in the Group Finder* (`showRegionTags`), *Hide blocked leaders* (`hideBlockedLeaders`), the region tag colors (`regionColors`), the window fade and *Tool window scale* (`window.*`), the skin
this addon wears (`skin.*`, the Skin tab) and the attached panel's collapsed state (`panelCollapsed`). The filter options are per **character** (`char.filters`) and presets and the leader blocklist are
**global**, so switching profiles never changes a character's filters.

- **Where:** Settings → AddOns → Ka0s Premade Groups Filter Extension → Profiles (AceDBOptions), or
  `/pgfe profile [name]`.
- **What reacts:** `OnProfileChanged`, `OnProfileCopied` and `OnProfileReset` (`core/PGFE.lua`) first
  drop the text typed into settings boxes and not saved (`Helpers.DropSaveDrafts`, options-ui-§36), then run
  the migrations, apply the profile's skin, refresh open panels and re-read `enabled` into the
  stand-down latch, so a profile stored as disabled stands the addon down at once. A profile that has
  not closed the first-run skin picker (`skin.pickerSeen` false) then gets it. Each event logs one `[Profile]` / `[Set]` line.
- **Reset all settings** is a profile reset (options-ui-§12); the minimap button's state is global
  and survives it.
