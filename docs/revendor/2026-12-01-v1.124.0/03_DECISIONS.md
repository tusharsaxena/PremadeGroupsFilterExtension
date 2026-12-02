# 03 Decisions

No interview. The run's plan (Ka0sAddonsCommonTasks `docs/2026-12-01-REVENDOR_LIBKA0S_V1_124/00_PLAN.md`) settles this
addon's candidates through its rulings:

- **Owner ruling, Clear-win adoptions (2026-12-01):** the lead adopts every candidate both discovery passes rated
  `adopt`. For Premade Groups Filter Extension that is `tipplaceor`, `headersetart` and `tiphidefor`.
- **Owner rulings on the themed items (DragHandle place spec, PFE `W.DropRecord` / PanelMaster `W.SnapNearest`,
  TooltipBlock, icon chooser rows, new icon settings, header mark badges, Skin Tester samples):** none names this
  addon.
- **Lead, declines:** recorded in `plan-data/declined.tsv` and here. `declined.tsv` holds no row for this addon. No
  issues are filed (owner rulings of 2026-11-06 and 2026-12-01).

| Id | Decision | Reason |
|---|---|---|
| tipplaceor | **Adopted**, RV124A-PGFE | Both passes rated it adopt. Re-verified: `placeTip` was exactly the PlaceBeside-then-attach-above wrapper Tooltip minor 2 names `PlaceOr`; the library chain adds PlaceAttached (a flip below at the screen top) and Replace support. |
| headersetart | **Adopted**, RV124A-PGFE | Both passes rated it adopt. Re-verified: the host wrote a library-owned mark's texture, so `GetArt` was wrong after a collapse. Same art path, so no pixel change. |
| tiphidefor | **Adopted**, RV124A-PGFE | Both passes rated it adopt. Re-verified: leaving a panel control hid a tooltip another frame had taken. |
| tipshowlines | Not a candidate (dropped in discovery) | `ShowLines` fixes the title color at `gtip.title`; the panel's owner token `pg.tipName` is an owner-ratified look. |

The adoptions keep one degraded path each, matching the repo's convention that the panel works without LibKa0s:

- `placeTip`: without Tooltip minor 2, the relative `BOTTOM` on `TOP` +2 attach.
- OnLeave: without Tooltip minor 2, a plain `GameTooltip:Hide()`.
- `syncCollapseMark`: the mark's own `SetArt` member is read with `rawget`, because WidgetsHeader 3 sets it on its marks
  as a field; an older library mark falls back to `SetTexture`, and the degraded glyph mark keeps its `-` / `+` label.

No icon is newly drawn (`chevron-up` and `chevron-down` were already declared), so the `LibKa0s icons:` line and the
prune are unchanged.
