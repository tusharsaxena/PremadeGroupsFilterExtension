# 02. Deviations: Ka0s Premade Groups Filter Extension

**Standard:** v2.153.1. **Verdict: minor deviations.**

| Basis | High | Medium | Low | Info | Total | MUST failures |
|---|---|---|---|---|---|---|
| Headline (roots only) | 0 | 0 | 7 | 0 | **7** | 7 |
| Including dependents | 0 | 0 | 7 | 0 | **7** | 7 |

No player can hit any of these as an error, a lost setting or a wrong value. There are no dependents.
Grades are by impact; each row still names the MUST it fails.

PGE-53 to PGE-58 are the six of 2026-12-30. The owner ruled all six in on 2026-12-31 (`docs/pre-release-checklist/attempt.json`)
and none is built yet. PGE-59 is new.

## Deviations

| ID | Section | Grade | MUST/SHOULD | Description | Fix direction |
|---|---|---|---|---|---|
| **PGE-53** | `documentation-§5` | Low | MUST | Live docs are behind the tree, in part. `CLAUDE.md:24-45` narrates each re-vendor and stops at v1.142.0 (v1.151.1 is vendored). The General row of `docs/settings-panel.md:11` leaves out *Tool window scale*. The two docs that named v1.145.0 (`docs/ARCHITECTURE.md:34`, `docs/module-map.md:4`) are right again, but still repeat a number that the provenance line holds | Replace the narrative with a pointer to the stores, complete the row, and name no version where the provenance line already does |
| **PGE-54** | `documentation-§3` (*Documentation map*) | Low | MUST | The map's out-of-scope list (`docs/ARCHITECTURE.md:365-371`) does not name `docs/pre-release-checklist/`, which the repo has and tracks, and names `docs/investigations/`, which it does not have | Correct the list |
| **PGE-55** | `toc-file-§5` | Low | MUST | `settings\Blocklist.lua` is labeled *Conventional* (`PremadeGroupsFilterExtension.toc:137-139`) but its position is load-bearing: it uses `Settings.Helpers` and `NS.SchemaRuntime.AddRows` at file load, both published by earlier lines, and its page is queued in TOC order. Line 57 also says `NS.Compat` is read inside functions only, while `settings/Panel.lua:242` reads it at load | Relabel the line; correct the Compat comment |
| **PGE-56** | `library-stack-§8` (*The catalog is the vocabulary*), anti-pattern #63 | Low | MUST | The panel's four dropdowns draw Blizzard's `ChatFrameExpandArrow`, rotated (`modules/PanelRows.lua:56`, `:382`). The catalog has `chevron-down`, and the addon declares and ships it. No register row records the choice | Take the library's default arrow, as the owner ruled |
| **PGE-57** | `debug-logging-§8`, `debug-logging-§10` | Low | MUST | Player changes and refusals that leave no debug line: every filter option on the panel (`modules/Filters.lua:12` and the toggles and clears after it), the key level Smart rewrites (`:162`), a blocklist note (`modules/Blocklist.lua:145`, now written by the save box), a refused block or unblock (`:113-116`, `:125-128`) and a refused test mode (`modules/Panel.lua:587`, `:591`) | One line per change at its one writer and one per refusal naming the guard, or a dated ruling in `docs/debug.md` |
| **PGE-58** | `architecture-§5` (named non-setting state) | Low | MUST | `char.dungeonSnapshot` is documented with "one writer, `modules/Apply.lua`" (`docs/ARCHITECTURE.md:141`, `docs/schema.md:59-62`). A preset load also clears it (`modules/Presets.lua:109`) | Name `Presets.Load` as the second writer in both docs |
| **PGE-59** | `performance-§13` (*Measured offline*) | Low | MUST | Four blocklist scenarios in `tests/perf.lua` keep ceilings, and a comment, measured on LibKa0s v1.151.0. Since v1.151.1 each allocates 5280 bytes less, so the ceilings sit 5.5% to 7.2% over the measured figures instead of about 2%, and a slowdown of that size would pass unseen | Measure again and set the four ceilings and the comment from the new figures |

## Ruled in elsewhere and not built yet (not counted)

The settings review and the debug coverage check of 2026-12-30 have their own rows in the attempt file, answered on 2026-12-31:
five of the settings review, twelve of the debug check. They include the `## Fixed by design` table that `docs/settings-panel.md` owes
(options-ui-§27). Those steps apply them, so they are not filed again here.

## Recorded deviations (accepted, not counted)

No register row changed its rule, reason or trigger since 2026-12-30. None has fired. PGE-R04's list of reactions gained the dropped
unsaved text of the save box, which is written in the row.

| ID | Rule | Register row |
|---|---|---|
| PGE-R01 | `library-stack-§6`, `toc-file-§1`: hard dependency on Premade Groups Filter | `docs/ARCHITECTURE.md:429` |
| PGE-R03 | `architecture-§5`: `char.filters` and `panelCollapsed` outside the write seam | `:430` |
| PGE-R04 | `architecture-§4`: no message bus | `:431` |
| PGE-R06 | `standalone-windows`, `library-stack-§8`, `options-ui-§15`: the panel on PGF's dialog template, no visibility row | `:432` |
| PGE-R07 | `frame-layering-§1`: the panel takes PGF's strata | `:433` |
| PGE-R05 | `performance-§12`: no harness | `:434` |
| PGE-R08 | `standalone-windows`: no close mark | `:435` |
| PGE-R09 | `standalone-windows`: no stock minimize mark | `:436` |

## Observations (no rule fails; not entries)

- The save box code and docs cite `options-ui-§36`. The published standard ends at `options-ui-§35`; §36 is on the local branch
  `feat/2026-12-31-save-boxes` of `../WowAddonStandards`. The citations resolve once that branch is released, so the
  standard should go out before or with this addon.
- The LibKa0s v1.151.1 tag is local only. The provenance line names a tag nobody else can fetch until it is pushed.
- Comments that no longer match the code (`core/SkinSetup.lua`, `settings/Panel.lua`, `settings/Schema.lua`, `core/WidgetsSetup.lua`,
  the TOC) are already ruled in as `DOCS:` rows of the attempt file.
