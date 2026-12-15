# 02 Candidates: PremadeGroupsFilterExtension, LibKa0s v1.133.0 -> v1.134.0

Source: the v1.134.0 CHANGELOG block (`git -C ../LibKa0s show v1.134.0:CHANGELOG.md`) and the run's host brief
(Ka0sAddonsCommonTasks `docs/2026-12-15-FADE_AND_FOLDED_MARKER/plan-data/api-brief.md`).

## A. Reached the addon on the re-vendor alone (delivered, not offered)

- The library's own windows fade with the defaults (on, 0.2 s in and out): the debug console (`/pgfe debug`) and
  its copy window. The skin picker fades in.

## B. Host change required

- **The fade (LK-FADE, LibKa0s#98)**: register the config (`W.RegisterFade`), the General > Window tab
  (`O.FadeRows`), defaults, and the filter panel routed through the fader. Additive.
- **The fold's mode marker (LK-FOLD, WidgetsHeader 6)**: `W.Fold`'s `spec.marker`. Not applicable: the filter
  panel collapses by host logic behind its chevron (no `W.Fold`, ruling D1 B of the 2026-12-13 minimize rollout),
  so its folded word stays its own (standard v2.133.0's exemption).
