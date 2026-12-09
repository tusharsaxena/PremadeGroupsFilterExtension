# 05 Summary: PremadeGroupsFilterExtension, LibKa0s v1.129.0 -> v1.130.0

Written 2026-12-09 by the re-vendor executor of the 2026-12-09 addon polish (Ka0sAddonsCommonTasks
`docs/2026-12-09-ADDON_POLISH/`, P4 follow-up), on `feat/2026-12-09-addon-polish`. Nothing pushed.

## The delta

- Base v1.129.0 from the `CLAUDE.md` provenance line. It agrees with the last payload commit (`a440575`). One tag in
  range: v1.130.0 (`b59690cd`, pushed).
- Eleven file constants moved (Callout 8, WaypointArrow 4, Options 41, OptionsWidgets 48, OptionsFlow 4,
  OptionsHeader 2, OptionsCompose 22, OptionsComposeMaster 2, Sim 8, SimPanel 13, SimPanelRender 6). `Schema.lua` and
  `SimTimeline.lua` changed in comments only. No file was added or removed, so `tests/loader.lua` is unchanged. No
  `NEEDS_*` floor rises. Kit revision 72 -> 73. The full table is in `01_DELTA.md` 3c.
- Step 0 pre-flight: every roster row `ok`. No span bundle (every vendored tag recorded). No base correction.

## Blockers

One. The library-absent Options stub in `settings/OptionsSetup.lua` lacked the new published member
`RefuseInCombat`, and `tests/test_surface_parity.lua` caught it in a trial re-vendor (1 failure). The stub gained
`H.RefuseInCombat = function() return false end` in the re-vendor commit. No contract changed under a surface this
addon hands over: no `__Attach*` site exists here, and the Test mode default, the flow report and the tooltip wording
leave its pages as they were (`01_DELTA.md` 3g).

## What arrived for free (class A)

The Test mode row's `default = false` (already matched by the host override), kit 73's prose gate skipping
`docs/test-sim/` and `docs/settings-rework/` (no waiver to retire), kit 73's secret installers, OptionsFlow 4's report
(nothing here to report), the skin tooltip rewording (no composer here draws it), and the Sim document's corrected
contract (not consumed).

## The copy

- Both payloads were copied whole from `git archive v1.130.0`. Content and byte diffs were empty before the prune.
- Provenance rolled to v1.130.0. The `LibKa0s icons:` line was kept unchanged (twelve names: chevron-down, chevron-up,
  clear, close, confirm, copy, eye, info, move, reset, settings, volume-high). No provenance split.
- The tag's `prune-icons.lua` kept 14 icon files. It removed 5828 undeclared icon files (Open Iconic 212, Phosphor
  1436, Game-icons 4180) and the 362 files of the `callout` sound pack (no `LibKa0s sounds:` line). The working tree
  after the prune matches what v1.129.0's prune left, file for file (`git status` lists no media path).
- README credits unchanged (Open Iconic only, the one set that ships). No dead stub mirror.
- Doc lines rolled: `docs/ARCHITECTURE.md:34`, `docs/module-map.md:4`.
- Kit 73's new prose self-test moved the count 636 -> 637. `docs/test-cases.md` was regenerated and the badge moved,
  folded into the re-vendor commit by `--amend` before any candidate commit.

## Adopted

| # | Surface | Commit |
|---|---|---|
| - | Re-vendor (payloads, provenance, doc lines, Options stub `RefuseInCombat`, count 637) | `9ec0570` |
| B2 | Reset all popup's accept refused in combat through `O.RefuseInCombat`; `/pgfe resetall` keeps the slash rule (count 639, smoke COMBAT-4) | `a6cc386` |
| B1 | Drop `defaults.testMode`; the library's row carries `default = false` (G-11) | `8aec1d6` |
| B4 | The Skin tab advice wrap cites skinning-§3 (G-42) | `c219f92` |
| B5 | The panel alone's test strip cites preview-mode v2.129.0 (G-18) | `b30f412` |
| B3 | The Documentation map calls the settings-rework and test-sim stores frozen (G-23) | `3868394` |

## Declined

B6 `needs` (no composed group), B7 `PageHeader{ layout }` (no band), B8 `Section{ parent }` (no bespoke editor), B9
kit secret installers (no secret simulation), C1 Callout (no call-out), C2 WaypointArrow (no arrow), and C3 Sim
(settled: no simulator ships, TS-3). The run makes no GitHub writes, and none of these is worth a side-findings row.

## Unreached

None.

## Gates

| Gate | luacheck | headless (`lua tests/run.lua`) |
|---|---|---|
| Trial re-vendor (scratch copy, before the fix) | not run | 636 passed, 1 failed, 1 skipped |
| Re-vendor commit `9ec0570` | 0 / 0 in 78 files | 637 passed, 0 failed, 1 skipped |
| B2 `a6cc386` | 0 / 0 | 639 passed, 0 failed, 1 skipped |
| B1 `8aec1d6` | 0 / 0 | 639 passed, 0 failed, 1 skipped |
| B4 `c219f92` | 0 / 0 | 639 passed, 0 failed, 1 skipped |
| B5 `b30f412` | 0 / 0 | 639 passed, 0 failed, 1 skipped |
| B3 `3868394` | 0 / 0 | 639 passed, 0 failed, 1 skipped |

The `KA0S_KIT_CLIENT=forever` pass was skipped because this addon is Retail-only and its `CLAUDE.md` names none. No
authored file is over the 1500-line cap. Smoke rows owed in-client: COMBAT-4, new (B2). TEST-7 (B5) was reworded with
no behavior change. The owner's icon smoke stays the backstop for the kept declaration.
