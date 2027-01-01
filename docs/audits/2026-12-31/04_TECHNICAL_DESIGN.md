# 04. Technical design: Ka0s Premade Groups Filter Extension

For the deviations in `02_DEVIATIONS.md`, standard v2.153.1. None changes a stored value.

## PGE-53: docs behind the tree

- **Before:** `CLAUDE.md` lists re-vendors up to v1.142.0; the General row omits *Tool window scale*; two docs repeat the
  LibKa0s version.
- **After:** `CLAUDE.md`'s paragraph names the newest audit bundle and points at `docs/revendor/` and
  `docs/automated-tests/` for the rest. The General row lists all four Window settings. `docs/ARCHITECTURE.md` and
  `docs/module-map.md` say "vendored LibKa0s (version: the provenance line in `CLAUDE.md`)".
- The provenance, icons and forever lines stay as they are, because the vendor gate reads them.

## PGE-54: the documentation map's stores

- **Before:** the list names `docs/investigations/` and not `docs/pre-release-checklist/`.
- **After:** it names `docs/pre-release-checklist/` and drops `docs/investigations/`.

## PGE-55: the TOC label

- **Before:** `# Conventional: the Blocked Leaders page (PGFE-3); registers after General's and before Profiles', ...`
- **After:**

```
# LOAD-BEARING: reads Settings.Helpers (settings\OptionsSetup.lua) and calls NS.SchemaRuntime.AddRows
# (settings\Schema.lua) at file scope. Its RegisterOptionsPage call queues the Blocked Leaders page after
# General's (settings\Panel.lua) and before Profiles'.
settings\Blocklist.lua
```

  The line above `core\Compat.lua` says that `settings\Panel.lua` takes `NS.Compat.IsAddOnLoaded` at load. Comments only; no
  line moves.

## PGE-56: the dropdown arrow

- **Before:** `NS.MakeDropdown(parent, width, GLYPH_ART)` with Blizzard's arrow, rotated a quarter turn.
- **After:** `NS.MakeDropdown` passes the owner and no `chevron`, so the library draws `chevron-down` in the skin's arrow
  color. `GLYPH_ART` and the `SetRotation` call go; the size, inset and EllesmereUI hiding stay. `tests/test_skin.lua`
  expects the catalog's path and no rotation.
- In game the four arrows on the filter panel change shape, so this needs a new smoke row.

## PGE-57: untraced changes and refusals

- **Before:** ticking a filter, typing a key level or age, saving a blocklist note, a refused block and a refused test
  mode leave no line in the debug console.
- **After:** each `Filters` writer logs one `[Set] filters.<key> = <value>` line. `ApplySmartLevel` logs only when the
  level changes. `Blocklist.SetNote` logs `note changed for <name>`, without the note's text; it is the save box's one
  `onSave`, so a save is one line. A refused add or remove logs the reason (`badName`, `already`, `notListed`).
  `Panel.SetTestMode` logs which guard refused.
- `Presets.Load` keeps its one line, because it refills the table without calling the writers.
- Every line goes through the gated `NS.Debug`, so nothing is built while logging is off. `docs/debug.md`'s tag table gains
  the new lines. The debug check's rows DC-5, DC-6 and DC-11 touch the same places: whichever is built second reads the
  first one's lines before adding any.

## PGE-58: the second writer

- **Before:** "one writer, `modules/Apply.lua`".
- **After:** both docs name `Apply.Run` (stores), `Apply.Clear` (restores and clears) and `Presets.Load` (clears, after
  writing the preset's own dungeon ticks).

## PGE-59: the four ceilings

- **Before:** `blocklistList50` and `blocklistList200` 110900 bytes, `blocklistRemove200` 161900, `blocklistAdd200` 162800,
  and a comment naming 108698, 158667 and 159532 measured bytes.
- **After:** each ceiling is the figure measured in that commit plus about 2%, and the comment names the new figures, the
  date and LibKa0s v1.151.1. From today's figures (103418, 153387, 154252) that is 105500, 156500 and 157400.
- Measure after PGE-57 is in, because the note's debug line touches the same page. The other ceilings and every time budget stay.
