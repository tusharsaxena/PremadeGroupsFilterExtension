# 04. Technical design: Ka0s Premade Groups Filter Extension

For the deviations in `02_DEVIATIONS.md`, standard v2.153.1. None changes a stored value.

## PGE-53: docs behind the tree

- **Before:** two docs name LibKa0s v1.145.0; `CLAUDE.md` lists re-vendors up to v1.142.0; the General row
  omits *Tool window scale*.
- **After:** `docs/ARCHITECTURE.md` and `docs/module-map.md` say "vendored LibKa0s (version: the provenance
  line in `CLAUDE.md`)". `CLAUDE.md`'s paragraph names the newest audit bundle and points at
  `docs/revendor/` and `docs/automated-tests/` for the rest. The General row lists the fourth Window row.
- Leaving the number out stops the same drift at the next re-vendor. The provenance line itself is
  untouched, because the vendor gate reads it.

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

  The line above `core\Compat.lua` says that `settings\Panel.lua` takes `NS.Compat.IsAddOnLoaded` at load,
  which the section order already allows. Comments only; no line moves.

## PGE-56: the dropdown arrow

- **Before:** `NS.MakeDropdown(parent, width, GLYPH_ART)` with Blizzard's arrow, rotated a quarter turn.
- **After (recommended):** `NS.MakeDropdown` passes the owner and no `chevron`, so the library draws
  `chevron-down` in the skin's arrow color. `GLYPH_ART` and the `SetRotation` call go; the size, inset and
  EllesmereUI hiding stay. `tests/test_skin.lua` expects the catalog's path and no rotation.
- **Alternative:** keep the art and add a `library-stack-§8` row to `## Documented deviations`.
- In game the four arrows on the filter panel change shape, so this needs a new smoke row.

## PGE-57: untraced changes and refusals

- **Before:** ticking a filter, typing a key level or age, editing a blocklist note, a refused block and
  a refused test mode leave no line in the debug console.
- **After:** each `Filters` writer logs one `[Set] filters.<key> = <value>` line. `ApplySmartLevel` logs only
  when the level changes. `Blocklist.SetNote` logs `note changed for <name>`, without the note's text. A refused
  add or remove logs the reason (`badName`, `already`, `notListed`). `Panel.SetTestMode` logs which guard refused.
- `Presets.Load` keeps its one line, because it refills the table without calling the writers.
- Every line goes through the gated `NS.Debug`, so nothing is built while logging is off. `docs/debug.md`'s tag table
  gains the new lines. If the owner prefers silence for any of them, it goes under `## Not traced on purpose`
  with the date and reason.

## PGE-58: the second writer

- **Before:** "one writer, `modules/Apply.lua`".
- **After:** both docs name `Apply.Run` (stores), `Apply.Clear` (restores and clears) and `Presets.Load`
  (clears, after writing the preset's own dungeon ticks).
