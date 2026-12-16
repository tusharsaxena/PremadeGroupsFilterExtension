# 02 Candidates: PremadeGroupsFilterExtension, LibKa0s v1.134.0 -> v1.135.0

Source: the v1.135.0 CHANGELOG block, `docs/releasing.md` step 8's v1.135.0 paragraph
(`git -C ../LibKa0s show v1.135.0:docs/releasing.md`), and the run's grip brief (Ka0sAddonsCommonTasks
`docs/2026-12-15-OWNER_FEEDBACK_ROUND8/plan-data/grip-brief.md`).

## A. Reached the addon on the re-vendor alone (delivered, not offered)

- None visible: the library windows this addon opens (the debug console and its copy window, the sim panel) pass no
  `isLocked`, so their grips behave as before.

## B. Host change required

- **Hide the resize grip while locked (Core 22, `isLocked` and the sync)**: not applicable. The addon has no
  resizable window and no lock of its own; the brief lists it under "all others: no grip of their own, re-vendor
  only".
