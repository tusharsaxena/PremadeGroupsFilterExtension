# Premade Groups Filter Extension: debug coverage, plan, 2026-12-30

Status: closed, 2026-12-31

## The rulings

2026-12-31: the owner answered "yes, as recommended" to all thirteen. The answers are in `docs/pre-release-checklist/attempt.json`,
under the `debug` step, with these ids.

The step was interrupted by a restart of the PC on 2026-12-31 after the last row was built. The check that measures the result is
`docs/debug-coverage/2026-12-31/`.

## The ledger

| Row | Id | Blocks | Ruling | Test | Smoke row | Commit |
|---|---|---|---|---|---|---|
| DC-1 | `DEBUG:unsafe:modules/EnvInject.lua:RefreshPlayer` | yes | yes | `tests/test_envinject.lua` | none | `28c1abb` |
| DC-2 | `DEBUG:missing:modules/Panel.lua:UpdateVisibility` | yes | yes | `tests/test_panel.lua` | DIAG-9 | `4db9831` |
| DC-3 | `DEBUG:missing:modules/Season.lua:GetDungeons` | yes | yes | `tests/test_season.lua` | DIAG-9 | `3cd617a` |
| DC-4 | `DEBUG:missing:modules/Apply.lua:Run` | no | yes | `tests/test_apply.lua` | DIAG-9 | `b58e949` |
| DC-5 | `DEBUG:noise:modules/Apply.lua:OnFiltersToggled` | no | yes | `tests/test_apply.lua`, `tests/test_testmode.lua` | DIAG-9 | `1cc09ed` |
| DC-6 | `DEBUG:missing:settings/Schema.lua:New:regionColors` | no | yes | `tests/test_regiontags.lua`, `tests/test_testmode.lua` | none | `6f399b0` |
| DC-7 | `DEBUG:missing:core/PGFBridge.lua:Refilter` | no | yes | `tests/test_blocklist.lua`, `tests/test_envinject.lua` | BLOCK-15 | `c05fbbd` |
| DC-8 | `DEBUG:missing:modules/Presets.lua:PruneSelection` | no | yes | `tests/test_presets.lua` | none | `e98444a` |
| DC-9 | `DEBUG:missing:core/SkinSetup.lua:MaybeShowSkinPicker` | no | yes | `tests/test_skin_picker.lua` | none | `c3d50d0` |
| DC-10 | `DEBUG:missing:diagnostics:pgf` | no | yes | `tests/test_diagnostics.lua` | DIAG-10 | `88e22db` |
| DC-11 | `DEBUG:missing:settings/Slash.lua:runTest` | no | yes | `tests/test_panel.lua`, `tests/test_slash.lua` | none | `f62dd2e` |
| DC-12 | `DEBUG:missing:modules/EnvInject.lua:Apply` | no | yes | none, documents only | none | `0bd5d58` |
| L-1 | `DEBUG:unsafe:LibKa0s/Schema.lua:ResetCounted` | no | yes | none | none | none here; `fcffacf` records that the main session reported it on LibKa0s |

## The counts

| | Before | After |
|---|---|---|
| Lines in a normal session | 85 | 102 |
| Lines in a steady state of 100 passes | 0 | 0 |
| Lines in the diagnostics report | 49 | 55 |

The same script played the same session at `0bd5d58`. What moved the total:

- **More lines:** the reasons the panel is hidden, the season data, the filter options (PGE-57 of the audit), refused blocks,
  refused commands and typed values, and the skin picker.
- **Fewer lines:** Apply writes one line instead of three, Clear one instead of two, and the two switches are said once.
- **The report:** the `pgf` section (4 lines), the test mode (1), and one line of the library's own list of modules, which grew
  with LibKa0s v1.151.0.

With logging off, 12 calls are left on the way to a debug call, down from 662. None of them builds text on a repeating path.
