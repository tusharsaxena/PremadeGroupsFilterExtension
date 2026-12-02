# 02 Candidates: LibKa0s v1.113.0 -> v1.124.0

Source: Ka0sAddonsCommonTasks `docs/2026-12-01-REVENDOR_LIBKA0S_V1_124/inputs/discovery.json`, entry
`"addon": "PremadeGroupsFilterExtension"` (a scan and a skeptic pass, both read-only), re-verified against the code
after RV124-PGFE. Line numbers are as of RV124-PGFE, before RV124A-PGFE.

| Id | Surface | Both passes | Effort |
|---|---|---|---|
| tipplaceor | Tooltip minor 2: `PlaceOr` in place of the panel's PlaceBeside-then-attach-above wrapper | adopt | S |
| headersetart | WidgetsHeader minor 3: `btn:SetArt` / `GetArt` for the collapse mark's chevron swap | adopt | S |
| tiphidefor | Tooltip minor 2: `HideFor` in place of an unconditional `GameTooltip:Hide()` on leave | adopt | S |

## tipplaceor

- **Evidence.** `modules/Panel.lua:130-135`, `placeTip()`: `Tip.PlaceBeside(tip, widget, Panel.frame)`, else
  `ClearAllPoints` and `SetPoint("BOTTOM", widget, "TOP", 0, 2)`. The library's `lib.PlaceOr`
  (`libs/LibKa0s/Tooltip.lua`, minor 2) runs, for a body element, PlaceBeside, then PlaceAttached, then
  `attachAbove` (BOTTOM on TOP, `TIP_GAP` = 2), and remembers the call so `Replace` re-runs the chain.
  Docs: `LibKa0s/docs/api/Tooltip/version-2-docs.md`.
- **Change.** `placeTip` calls `Tip.PlaceOr(tip, widget, "body", Panel.frame)` when `Tip.PlaceOr` is a function;
  with the library absent it keeps the relative attach above. `tests/test_tooltips.lua`'s no-geometry case also
  stubs `PlaceAttached` to nil.
- **Risk.** Low. The one behavior change is the PlaceAttached step before the plain attach: when PlaceBeside writes
  nothing, the tooltip can now flip below the control at the screen top. Pixels match when it fits beside or above.

## headersetart

- **Evidence.** `modules/Panel.lua:845-846`, `syncCollapseMark`: `b.icon:SetTexture(NS.Icon(collapsed and
  "chevron-down" or "chevron-up"))` on the library-built mark (extras spec `icon = "chevron-up"`). The library's
  `setArt` (`libs/LibKa0s/WidgetsHeader.lua`, minor 3) resolves the same `Media.Icon(owner, name)` path that
  `NS.Icon` gives, records `__art` for `GetArt`, and re-applies the crop. Its header comment forbids setting a mark's
  texture by hand. Before the change `GetArt()` kept answering `"chevron-up"` after a collapse.
- **Change.** Call the mark's own `SetArt` when it carries one, else keep the `SetTexture` path (an older Widgets
  copy); the degraded `b.label` glyph branch is unchanged.
- **Risk.** Low. Same art path, whole-square crop: no pixel change.

## tiphidefor

- **Evidence.** `modules/Panel.lua:149-152`, the `tooltip()` OnLeave hook, `GameTooltip:Hide()` without checking the
  owner. The library's `lib.HideFor` hides only while `owns(tip, owner)` holds (rawequal `GetOwner`, else
  `IsOwned`). The test mock records the owner (`tests/wow_mock.lua`).
- **Change.** OnLeave calls `Tip.HideFor(GameTooltip, self)` when Tooltip minor 2 is present, else
  `GameTooltip:Hide()`.
- **Risk.** Very low; the value is small (a tooltip taken by another frame while a panel control was still hovered).
  The STAND_DOWN handler, which hides by descendant ownership, stays bespoke.

## Surfaces considered and not applicable

From the discovery record's `notApplicable` field, re-checked:

- `ShowLines` (tipshowlines): it fixes the title at `gtip.title`; `fillTooltip` uses the owner token `pg.tipName`,
  an owner-ratified look. Dropped.
- `rowTooltip` is placed by Widgets' `__rowTip`; no PlaceOr needed.
- `core/WidgetsSetup.lua` `fallbackTip`: the degraded no-library path, which must stay library-free.
- STAND_DOWN tooltip hide: walks descendant owners; HideFor matches only an exact owner.
- `Core.PixelSize`, TooltipBlock, Tooltip `FollowGrowth`, `O.IconChooser`, the DragHandle place spec, `shownWhen
  {all=}`, header badge and `SetShownState`, Feed and its parts, OptionsTabs banner acts, ForeverDB, Verdict, Sim lazy
  stand-up, class-list seeds and item spots, the `keybindThroughTab` mock, the dash icon: nothing in this addon uses
  or needs them (Retail-only addon, no HUD, no DragHandle, no icon setting, no feed, no gear evaluation).
