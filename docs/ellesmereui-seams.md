# EllesmereUI seams — Ka0s Premade Groups Filter Extension

Spilled from [`ARCHITECTURE.md`](ARCHITECTURE.md) under its ~400-line hub rule (documentation-§3, PGE-36);
registered there in `## Documentation map` -> `### Addon-specific`.

Since the skinning rollout (PG-06, owner ruling O4, 2026-10-29) the addon has no EllesmereUI code of
its own: `core/EUIBridge.lua` and `modules/EUISkin.lua` are retired. EllesmereUI is one **source** of
LibKa0s-Skin-1.0 (`skin.source = "eui"`, skinning-§5), and everything the old bridge did is the
library's:

- **Registration.** `Skin:RegisterOwner` (`core/SkinSetup.lua`, at file load) registers the folder
  name with `EllesmereUI.RegisterSkin`, so the player's existing entry in EllesmereUI's Third-Party
  Addons list carries over. `## OptionalDeps: EllesmereUI` stays.
- **The gate.** `Skin:GetEUIStatus(owner)` answers the four conditions (`eui`, `master`, `own`,
  `facade`), which the Skin tab draws with their fixes; `NS.SkinEUIStatus()` publishes it. The
  library's `SkinEUI.lua` is the one file that reads EllesmereUI's saved variables
  (library-stack-§6); this addon never does (anti-pattern #107, pinned by
  `tests/test_skin_eui.lua`).
- **The paint.** Once EllesmereUI paints the owner (`NS.SkinEUIPainted()`), the panel's recorded
  primitives go to EllesmereUI's facade. The panel keeps the host geometry: 24px check buttons, flush
  under the dialog, and a collapsed height of EllesmereUI's 25px shell bar, with the title and the
  title-bar marks centered on that bar. The bar's geometry is the library's: `S.Band(f)` lays the band
  frame flush and 25px high under that source, `modules/Panel.lua`'s `bandRect` reads it back, and
  `S.Header` anchors the title and the marks to it at y 0 (R5-PG1, LibKa0s v1.85.0 round 5). The marks
  are `W.HeaderButtons`' bare buttons ([The title-bar marks](panel-chrome.md#the-title-bar-marks)), so nothing of them reaches
  EllesmereUI's facade as a `Button` or a `PageButton` (its `PageButton` takes `"<"` or `">"` only and
  drew `"up"` / `"down"` as the words). Before EllesmereUI paints, the `eui` source draws the stored skin (the
  library's live fallback), Ka0s Default unless the player chose another. The diagnostics' skin
  section names the key the library draws the owner by from its public `Skin:DrawsKey(owner)`
  (LibKa0s v1.81.0), never the internal `__DrawsKey`. Leaving `eui` after a paint asks for a reload
  (the library's popup from the Skin tab; one chat line from a profile event).
- **The migration.** Schema step 2 (`core/Database.lua`) carried `profile.euiSkin` to
  `skin.source = "eui"` on every profile, where EllesmereUI is present and the old switch was not an
  explicit `false` (DECISIONS D3).
- **Premade Groups Filter's own EllesmereUI skin** is no longer a gate condition (the library's gate
  has exactly four). While EllesmereUI is loaded, the Skin tab says, under the library's rows, whether
  `PremadeGroupsFilter_EllesmereUI` is loaded, installed but disabled, or missing (with its
  CurseForge link), from `C_AddOns` only (`settings/Panel.lua`, DECISIONS D2).

The old bridge's own decorations (the minus and plus glyphs on the arrows, the 12pt box font) are
gone: under `eui` the controls are EllesmereUI's own (DECISIONS D4). One came back:

- **The checkbox accent (PGFE-28, GitHub #28, owner ruling 2026-12-13).** The panel's check buttons
  go to EllesmereUI's `Checkbox` with `borderInset = 4`, which LibKa0s's provider passes through
  since SkinEUI 5 (LibKa0s v1.132.0), so EllesmereUI's border hugs the 16px box. PGF's own dialog
  is skinned by `PremadeGroupsFilter_EllesmereUI`, which also draws a 1px accent ring around a
  checked box and a solid 10px accent square in place of the check glyph; stock EllesmereUI draws
  neither. While EllesmereUI paints this owner (`NS.SkinEUIPainted()`) AND that addon is loaded
  (`NS.Compat.IsAddOnLoaded`), `modules/PanelAccent.lua` draws the same two on every panel box, so
  the panel matches the dialog. The answer is latched once true: both halves are one-way for the
  session. `Accent.Sync` runs at the end of every `Panel.Refresh` (after the `SetChecked` writes,
  every click, every show and the library's `OnLooksChanged`), so the ring follows the box and a
  live EllesmereUI accent change recolors both, with no hook on the buttons. The accent is the
  facade's `S.GetAccentColor()` (`text.accent`, derived from EllesmereUI's accent under `eui`); the
  square is snapped to whole physical pixels with the box's parity (`NS.PixelSize`), re-laid when
  the pixel size moved at the next Refresh. The panel alone in test mode (`/pgfe test`, the dialog
  closed) runs the same Refresh, so it shows the ring and square too, snapped at the dialog's
  effective scale it takes there, and docking again re-lays them at the docked size (TS-6 of
  `docs/test-sim/2026-12-14/`). Whether that addon's own entry is on in EllesmereUI's
  Third-Party Addons list is not asked: that is a read of EllesmereUI's saved variables, which only
  the library's provider may make (library-stack-§6).
