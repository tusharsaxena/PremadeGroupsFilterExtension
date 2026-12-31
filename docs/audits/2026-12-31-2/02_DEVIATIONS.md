# 02. Deviations: Ka0s Premade Groups Filter Extension

**Standard:** v2.154.0. **Verdict: minor deviations.**

| Basis | High | Medium | Low | Info | Total | MUST failures |
|---|---|---|---|---|---|---|
| Headline (roots only) | 0 | 0 | 3 | 0 | **3** | 3 |
| Including dependents | 0 | 0 | 3 | 0 | **3** | 3 |

There are no dependents. Grades are by impact; each row still names the MUST it fails. None blocks a release.

## Deviations

| ID | Section | Grade | MUST/SHOULD | Description | Fix direction |
|---|---|---|---|---|---|
| **PGE-60** | `standalone-windows` (*Typed text is saved on Enter or Save, and the box shows whether it is*), anti-pattern #151 | Low | MUST | New in v2.154.0. The panel's two number boxes, key level and maximum age, are hand-made edit boxes that store on Enter **and on leaving the box** (`modules/PanelRows.lua:300`, `:315-316`), show no saved state, and lose a half-typed number to a repaint (`modules/Panel.lua:512`, `:514`). No register row records them. None of the exempt kinds names a number box in a filter panel. Low because the box only ever shows the stored number or the one being typed, and a refused number goes back to the stored one | A row in `## Documented deviations`, as the rule allows for a box that cannot move |
| **PGE-61** | `documentation-§5` | Low | MUST | Two docs still count a third number box, the minimum score, that the panel no longer has: `docs/panel-chrome.md:65`, `docs/smoke-tests.md:526` and `:549`. The *Experienced leader* row is a checkbox alone. Missed by the earlier runs | Say two number boxes, and drop the score from APPLY-15 |
| **PGE-59** (carried) | `performance-§13` (*Measured offline*) | Low | MUST | Half done. The four blocklist ceilings are back at about 2% over the measured figures. The comment beside them gives neither the figures nor the date (`tests/perf.lua:425-430`) | Name the measured figures, the date and the library version in the comment |

PGE-59 is ruled in already (2026-12-31, "yes, as recommended") and waits for the fixes step.

## Closed since `docs/audits/2026-12-31/`

Each was read again at HEAD (`03_EVIDENCE.md` E4).

| ID | Commit |
|---|---|
| PGE-53 | `3c2ca37` |
| PGE-54 | `836ae1c` |
| PGE-55 | `5cdcefd` |
| PGE-56 | `407e074` |
| PGE-57 | `c84d32b`, `6f399b0`, `f62dd2e` |
| PGE-58 | `9301670` |

## Ruled in elsewhere and not built yet (not counted)

The attempt file holds two more answers for later steps: remove `Blocklist.Store` (`modules/Blocklist.lua:33`), and give the
versions of Premade Groups Filter and PremadeRegions in `/pgfe diagnostics`.

## Recorded deviations (accepted, not counted)

None of these rows covers PGE-60. No re-check trigger has fired since the last run.

| ID | Rule | Register row |
|---|---|---|
| PGE-R01 | `library-stack-§6`, `toc-file-§1`: hard dependency on Premade Groups Filter | `docs/ARCHITECTURE.md:431` |
| PGE-R03 | `architecture-§5`: `char.filters` and `panelCollapsed` outside the write seam | `:432` |
| PGE-R04 | `architecture-§4`: no message bus | `:433` |
| PGE-R06 | `standalone-windows`, `library-stack-§8`, `options-ui-§15`: the panel on PGF's dialog template, no visibility row | `:434` |
| PGE-R07 | `frame-layering-§1`: the panel takes PGF's strata | `:435` |
| PGE-R05 | `performance-§12`: no harness | `:436` |
| PGE-R08 | `standalone-windows`: no close mark | `:437` |
| PGE-R09 | `standalone-windows`: no stock minimize mark | `:438` |

## Observations (not entries)

- `tabBlocklistGeneral` has 4.0% of room over its measured bytes (89315 of 92900), a little more than "about 2%".
- The documentation comment of `Panel.UpdateVisibility` sits above `placement` (`modules/Panel.lua:608-610`), not above the function.
- Both notes of the last run are settled: `options-ui-§36` resolves in the published standard, and the vendored tag is published.
