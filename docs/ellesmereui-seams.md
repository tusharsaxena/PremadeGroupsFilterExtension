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

The old bridge's own decorations (the accent ring on checked boxes, the pixel-snapped mark and its
scale re-layout, the minus and plus glyphs on the arrows, the 12pt box font) are gone: under `eui`
the controls are EllesmereUI's own (DECISIONS D4).
