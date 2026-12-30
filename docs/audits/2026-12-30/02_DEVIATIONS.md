# 02. Deviations: Ka0s Premade Groups Filter Extension

**Standard:** v2.153.1. **Verdict: minor deviations.**

| Basis | High | Medium | Low | Info | Total | MUST failures |
|---|---|---|---|---|---|---|
| Headline (roots only) | 0 | 0 | 6 | 0 | **6** | 6 |
| Including dependents | 0 | 0 | 6 | 0 | **6** | 6 |

No player can hit any of these as an error, a lost setting or a wrong value. There are no dependents.
Grades are by impact; each row still names the MUST it fails.

## Deviations

| ID | Section | Grade | MUST/SHOULD | Description | Fix direction |
|---|---|---|---|---|---|
| **PGE-53** | `documentation-§5` | Low | MUST | Live docs are behind the tree. `docs/ARCHITECTURE.md:34` and `docs/module-map.md:4` say LibKa0s v1.145.0 is vendored; it is v1.150.0 (`CLAUDE.md:73`). `CLAUDE.md:22-42` narrates each re-vendor and stops at v1.142.0. The General row of `docs/settings-panel.md:11` leaves out *Tool window scale* | Name no version where the provenance line already does, and replace the narrative with a pointer to the stores |
| **PGE-54** | `documentation-§3` (*Documentation map*) | Low | MUST | The map's out-of-scope list (`docs/ARCHITECTURE.md:365-370`) does not name `docs/pre-release-checklist/`, which the repo has and tracks, and names `docs/investigations/`, which it does not have ("A repo names only the stores it has") | Correct the list |
| **PGE-55** | `toc-file-§5` | Low | MUST | `settings\Blocklist.lua` is labeled *Conventional* (`PremadeGroupsFilterExtension.toc:137-139`) but its position is load-bearing on both tests: it reads `Settings.Helpers` and calls `NS.SchemaRuntime.AddRows` and `Helpers.RegisterOptionsPage` at file load, all published by earlier `settings\` lines, and its page is queued in TOC order. Line 57 also says `NS.Compat` is read inside functions only, while `settings/Panel.lua:242` reads it at load (that position stays conventional; only the comment is wrong) | Relabel the line, naming what resolves and the page order; correct the Compat comment |
| **PGE-56** | `library-stack-§8` (*The catalog is the vocabulary*), anti-pattern #63 | Low | MUST | The panel's four dropdowns draw Blizzard's `ChatFrameExpandArrow`, rotated, as their arrow (`modules/PanelRows.lua:56`, `:382`). The catalog has `chevron-down`, the addon declares and ships it, and the library draws it by default for an owned dropdown. The code comment gives "the Leave list" (L10 of a 2026-11-01 cross-repo plan) as the reason, but no register row records it, so it is not ratified | Drop the private art and take the library's default, or record the choice as a row |
| **PGE-57** | `debug-logging-§8`, `debug-logging-§10` | Low | MUST | Player changes and refusals that leave no debug line: every filter option on the panel (`modules/Filters.lua`: `Set`, the three toggles, the three clears, `SetActive` apart), the key level Smart rewrites (`:162`), a blocklist note (`modules/Blocklist.lua:145`), a refused block or unblock (`:113-116`, `:125-128`) and a refused test mode (`modules/Panel.lua:587`, `:591`). `docs/debug.md` has no `## Not traced on purpose` list | One line per change at its one writer and one per refusal naming the guard, or a dated ruling in `docs/debug.md` |
| **PGE-58** | `architecture-§5` (named non-setting state) | Low | MUST | `char.dungeonSnapshot` is documented with "one writer, `modules/Apply.lua`" (`docs/ARCHITECTURE.md:141`, `docs/schema.md:59-62`). A preset load also clears it (`restorePGF`, `modules/Presets.lua:109`). The behavior is intended; the naming leaves a writer out | Name `Presets.Load` as the second writer in both docs |

## Recorded deviations (accepted, not counted)

Each row's rule, re-check trigger and evidence was read again. None has fired.

| ID | Rule | Register row |
|---|---|---|
| PGE-R01 | `library-stack-§6`, `toc-file-§1`: hard dependency on Premade Groups Filter | `docs/ARCHITECTURE.md:428` |
| PGE-R03 | `architecture-§5`: `char.filters` and `panelCollapsed` outside the write seam | `:429` |
| PGE-R04 | `architecture-§4`: no message bus | `:430` |
| PGE-R06 | `standalone-windows`, `library-stack-§8`, `options-ui-§15`: the panel on PGF's dialog template, no visibility row. It does not mention the dropdown arrow | `:431` |
| PGE-R07 | `frame-layering-§1`: the panel takes PGF's strata. LibKa0s DebugLog still takes no `strata` | `:432` |
| PGE-R05 | `performance-§12`: no harness | `:433` |
| PGE-R08 | `standalone-windows`: no close mark | `:434` |
| PGE-R09 | `standalone-windows`: no stock minimize mark (2026-12-14) | `:435` |

PGE-R03 ratifies where the filter options are written, not their silence in the log, so it does not cover
PGE-57.

## Closed since 2026-12-08 (not counted)

| ID | Evidence |
|---|---|
| PGE-05 | `tests/test_disabled.lua` asserts the reach of each fire (`:200`, `:269`, `:291`) |
| PGE-12 | The perf-hold line and both-holds cases (`tests/test_disabled.lua:451`, `:471`, `:481`) |
| PGE-30, PGE-32 | The skin notice and test mode use combat edges on `NS.addon` (`core/SkinSetup.lua:315`, `modules/Panel.lua:555`); no private event frame |
| PGE-31 | `C_Timer.NewTimer`, canceled at stand-down (`settings/OptionsSetup.lua:146`, `:158`) |
| PGE-33 | The 2.2.0 release run passed with no function above CCN 15; so does today's |
| PGE-34 | README and hub give the Retail-only reason |
| PGE-35 | The three *Not applicable* rows are in the map |
| PGE-36 | Eight topic sections spilled to their own docs |
| PGE-37 | The in-repo `path:line` sweep of the live docs finds none |
| PGE-38 | The performance-§12 row names the one timer and its cancelation |
| PGE-39 | The label reads *Maximum group age* |

## Observations (no rule fails; not entries)

- Two code comments no longer match the code: `core/SkinSetup.lua:239` describes a private retry frame that
  PGE-32 removed, and `settings/Panel.lua:5-8` says four tabs and a host-built landing page.
- While disabled, a login can record `db.global.skinNotice` when another Ka0s addon has already shown the
  notice. That is `O.SkinNotice`'s own record-only path, taken once at login, not from an event or a timer.
