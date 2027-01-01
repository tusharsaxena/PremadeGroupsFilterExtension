# PremadeGroupsFilterExtension: owed before the release, 2027-01-01

Every smoke check B8 reads is cleared, and no question is open.

## A command

- B4, the only row that blocks: the commit gate at HEAD, as CLAUDE.md writes it (`lua tests/run.lua`, the same with `--jobs auto`, and `ka0s-bounded luacheck .`), then `/dev-copilot:wow-release-checklist` again. This run was told to run no suite. The battery needs no new run.
- W3, if the owner wants it: `/dev-copilot:wow-screenshot-showcase`.

## The owner, a decision

- Confirm 2.3.0 (minor), or name another number. The battery names 2.3.0, so another number needs a new battery.
- W1: 5 older smoke checks are still blank in docs/smoke-tests.md: PANEL-6 :109, APPLY-27 :611, APPLY-28 :626, APPLY-29 :638, APPLY-30 :645. They do not block. b1e3b4a marked only the ten checks new since the tag.
- W2: 3 open enhancements (#29, #2, #1), no medium or low bug.
- W3: the captures date from 2026-12-13. The panel's dropdown arrows and the name of its first checkbox have changed since.

## The bump

- B12: `/dev-copilot:bump-version 2.3.0`, once the record reads ready (`/dev-copilot:wow-release` runs it).

## After the bump is merged and pushed

- B14: `/dev-copilot:wow-update-curseforge-project apply`, then `/dev-copilot:wow-release-checklist after-bump`.
