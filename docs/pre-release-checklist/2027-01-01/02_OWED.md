# PremadeGroupsFilterExtension: owed before the release, 2027-01-01

## The owner, in game

Ten smoke checks (B8), all on Retail. Run each, or rule it, and write the result on its `Result:` line.

- **PANEL-10**, docs/smoke-tests.md:142, blank, new since tag: the Enable label without Ka0s, on one line.
- **PANEL-11**, docs/smoke-tests.md:146, blank, new since tag: the region tag switch's tooltip says its default.
- **DIAG-9**, docs/smoke-tests.md:331, blank, new since tag: the log explains the panel, the season data, Apply and Clear, and stays quiet.
- **DIAG-10**, docs/smoke-tests.md:342, blank, new since tag: the report's `pgf` section.
- **DIAG-11**, docs/smoke-tests.md:352, blank, new since tag: the versions of Premade Groups Filter and PremadeRegions in the report.
- **FADE-13**, docs/smoke-tests.md:455, blank, new since tag: Tool window scale's tooltip names this addon's three windows.
- **APPLY-34**, docs/smoke-tests.md:683, blank, new since tag: the filters switch's new name and tooltip, and what unticking it does.
- **BLOCK-14**, docs/smoke-tests.md:804, blank, new since tag: the Blocked Leaders page's two tooltips.
- **BLOCK-15**, docs/smoke-tests.md:811, blank, new since tag: a block in combat, and names the client protects.
- **SKIN-62**, docs/smoke-tests.md:1290, blank, new since tag: the panel's dropdowns draw the Ka0s chevron.

The addon is Retail only, so no load check per client is owed (B7), and no capture is owed (B11).

## The owner, a decision

No question is open.

- Confirm 2.3.0 (minor), or name another number. The battery names 2.3.0, so another number needs a new battery.
- W1: 5 older smoke checks are still blank: PANEL-6 :109, APPLY-27 :611, APPLY-28 :626, APPLY-29 :638, APPLY-30 :645.
- W2: 3 open enhancements (#29, #2, #1), no medium or low bug.
- W3: the captures date from 2026-12-13. The panel's dropdown arrows and the name of its first checkbox have changed since.

## A command

- B13: `/dev-copilot:sync-docs` (`/dev-copilot:wow-pre-release` runs it), for two sentences:
  - docs/panel-chrome.md:80-81 says this addon writes no line onto the Group Finder tooltips. It does: `Blocklist.OnSearchEntryTooltip` (modules/Blocklist.lua:271-277, hooked at :288) adds *Blocked by PGFE* to a blocked leader's listing. The sentence is from 2026-12-08, before the blocklist (2d3bba8). docs/ARCHITECTURE.md and docs/scope.md have it right.
  - docs/scope.md:48 says Clear removes only the marked block. It also puts the dungeon checkboxes back as they were before Apply (modules/Apply.lua:126-131, PGE-50). docs/data-flow.md and the README have it right.

  Both files are under docs/, so the 2.3.0 battery still counts after the fix.
- W3, if the owner wants it: `/dev-copilot:wow-screenshot-showcase`.

## The bump

- B12: `/dev-copilot:bump-version 2.3.0`, once the record reads ready (`/dev-copilot:wow-release` runs it).

## After the bump is merged and pushed

- B14: `/dev-copilot:wow-update-curseforge-project apply`, then `/dev-copilot:wow-release-checklist after-bump`.
