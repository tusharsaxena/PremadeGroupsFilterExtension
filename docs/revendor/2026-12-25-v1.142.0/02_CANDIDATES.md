# Candidates: LibKa0s v1.141.0 -> v1.142.0

- **Class A (delivered):** nothing. The addon consumes none of the four majors that moved.
- **Class B (new surface on a consumed major):** none.
- **Class C (new surface on a major this addon does not load):** the v1.142.0 settings
  (LibKa0s `CHANGELOG.md`, v1.142.0 block):
  - Callout 9: `alpha`, `tagScale`, `fade` (`docs/api/Callout/version-9.1.1.8-docs.md`);
  - WaypointArrow 6: `alpha` (`docs/api/WaypointArrow/version-6.4.1-docs.md`);
  - Toast 6: `d.alpha`, `d.channel`, `SetAlpha` (`docs/api/Toast/version-6-docs.md`);
  - Feed 6: `layout.alpha` (`docs/api/Feed/version-6.10.9.3.4.4-docs.md`).

  PremadeGroupsFilterExtension draws no call-out, waypoint arrow, toast or feed, so none applies
  today.

**Deferred** (per the run's instruction, not adopted, no issue filed): all of the above, to the
addon's next settings coverage pass (`/dev-copilot:wow-settings-coverage`), which would only pick
them up if the addon starts using one of these widgets.
