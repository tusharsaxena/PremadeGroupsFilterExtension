Status: closed
Lenses: coverage, layout, words

# Settings review 2026-12-30: plan

## Rulings

Every decision was ruled "yes, as recommended". The answers are in `docs/pre-release-checklist/attempt.json`.

| Decision | Findings | Question id | Ruling | Date |
|---|---|---|---|---|
| D-1 | SC-1 | `SETTINGS:gap:docs/settings-panel.md:fixed-by-design` | yes, as recommended | 2026-12-31 |
| D-2 | SR-1 | `SETTINGS:words:General/Master controls` | yes, as recommended | 2026-12-31 |
| D-3 | SR-2, SR-3, SR-4 | `SETTINGS:words:General/Filters` | yes, as recommended | 2026-12-31 |
| D-4 | SR-5 | `SETTINGS:words:General/Region tags` | yes, as recommended | 2026-12-31 |
| D-5 | SR-6, SR-7 | `SETTINGS:words:Blocked Leaders/General` | yes, as recommended | 2026-12-31 |

## Final layout

The target panel of `03_PROPOSAL.md`, unchanged. No row is added or moved, and no tab gains or loses a section, so every
count in `01_INVENTORY.md` stands.

## Claude's calls

- The fifteen fixed values are one question, because a yes changes one document and no code.
- The region colors are not grayed with their switch: the ruling of 2026-12-09 stands.
- The two library findings are not asked here. Two other addons' reviews already ask them.
- The register names a function rather than a line number under *Where*, because the lines have already moved since the draft.

## Ledger

All fixes keep every stored path. *Commit* is the subject's first word.

| Decision | Findings | Ruling | Files | Test | Smoke row | Status | Commit |
|---|---|---|---|---|---|---|---|
| D-1 | SC-1 | fixed, all fifteen | `docs/settings-panel.md` | none, a document | none | done | `D-1` |
| D-2 | SR-1 | fix | `settings/Panel.lua` | `test_settings_layout` | PANEL-10 | done | `D-2` |
| D-3 | SR-2, SR-3, SR-4 | fix both | `locales/enUS.lua` | `test_settings_layout` | APPLY-34 | done | `D-3` |
| D-4 | SR-5 | fix | `locales/enUS.lua` | `test_settings_layout` | PANEL-11 | done | `D-4` |
| D-5 | SR-6, SR-7 | fix | `locales/enUS.lua`, `settings/Blocklist.lua` | `test_settings_layout` | BLOCK-14 | done | `D-5` |
