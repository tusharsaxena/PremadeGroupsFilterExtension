# 04 Execution plan: PremadeGroupsFilterExtension, LibKa0s v1.129.0

Each adoption: characterization test first and seen red, then the change, then `ka0s-bounded luacheck .` 0/0 and
`ka0s-bounded lua tests/run.lua` green, then its own commit. Retail-only, so no Forever run is owed.

## B1. `Core.PixelStop` on the panel (`2df7315`)

- Files: `core/CoreSetup.lua` (`NS.PixelStop`, `NS.RefreshPixels`, feature-detected; no-op stubs without the
  library), `modules/Panel.lua` (`NS.PixelStop(f)` straight after `CreateFrame`, before any row; `relayPixels` in
  `Panel.UpdateVisibility`).
- Tests (`tests/test_panel.lua`): *the flat dropdowns' pixel watch post-hooks no SetScale on PGF's dialog or
  PVEFrame*. The PGF fake's dialog is a plain table, which ended the walk at the panel by accident, and the mock
  answers `SetBackdrop` from the metatable, which the library's `rawget` never sees; the case makes the dialog and a
  PVEFrame stand-in frame-shaped and models BackdropTemplate per frame. Without the stop it reads one `SetScale` hook
  on each. *A changed docked scale re-lays the pixel edges once* counts `Core.RefreshPixels` calls.
- The hand-off's `tests/wow_mock.lua:279` note (SetScale as a per-instance key hides a key-diff) did not need a mock
  change: the addon's own `hooksecurefunc` records every install in `m.hooks`, which the case reads.
- Docs: `docs/ARCHITECTURE.md` Taint Notes; smoke APPLY-30.

## B2. Note gaps (`c780194`)

- Files: `settings/Panel.lua` (`renderRegionTab`, `renderPGFSkinAdvice`).
- Tests (`tests/test_settings_layout.lua`): the preview's spacer is `ROW_VSPACER` (red at 6), one top gap above each
  portal heading, and `Kit.flushNotes` is empty on the Region tags tab and on the Filters tab with the PGF skin
  missing (red: the line flush on its link box). The kit's default spacer reader looks at another load's library,
  so each case passes this instance's `O.__isSpacer`.
- Docs: smoke PANEL-7.
