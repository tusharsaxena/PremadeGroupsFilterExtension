# PremadeGroupsFilterExtension: owed before the release, 2026-12-26

## The owner, a decision

- Confirm the version: 2.1.1 proposed (patch). See 03_VERSION.md.
- W1: 5 older open smoke checks, all blank: PANEL-6 :108, APPLY-27 :558, APPLY-28 :573, APPLY-29 :585, APPLY-30 :592.
- W2: 3 open enhancements (#29, #2, #1); no medium or low bugs.
- W3 (optional): `/dev-copilot:wow-screenshot-showcase`: screenshots date from 2026-12-13; 65212de (title without Ka0s) and 398f5fc (Blocked Leaders rows) change what they show.

## The bump

- B4 (battery), B12 (version everywhere), B15 (test and sim re-look): `/dev-copilot:bump-version 2.1.1`.

## After the bump is merged and pushed

- B14: `/dev-copilot:wow-update-curseforge-project apply`, once the bump commit is on master and pushed (releasing-§4), then a re-run of this check.
