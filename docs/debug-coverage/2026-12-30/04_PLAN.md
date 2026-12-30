# Premade Groups Filter Extension: debug coverage, plan, 2026-12-30

Status: awaiting rulings

## The rulings

None yet. The thirteen questions are in `docs/pre-release-checklist/attempt.json`, under the `debug` step, with these ids.

## The ledger

| Row | Id | Blocks | Ruling | Test | Smoke row | Commit |
|---|---|---|---|---|---|---|
| DC-1 | `DEBUG:unsafe:modules/EnvInject.lua:RefreshPlayer` | yes | | | | |
| DC-2 | `DEBUG:missing:modules/Panel.lua:UpdateVisibility` | yes | | | | |
| DC-3 | `DEBUG:missing:modules/Season.lua:GetDungeons` | yes | | | | |
| DC-4 | `DEBUG:missing:modules/Apply.lua:Run` | no | | | | |
| DC-5 | `DEBUG:noise:modules/Apply.lua:OnFiltersToggled` | no | | | | |
| DC-6 | `DEBUG:missing:settings/Schema.lua:New:regionColors` | no | | | | |
| DC-7 | `DEBUG:missing:core/PGFBridge.lua:Refilter` | no | | | | |
| DC-8 | `DEBUG:missing:modules/Presets.lua:PruneSelection` | no | | | | |
| DC-9 | `DEBUG:missing:core/SkinSetup.lua:MaybeShowSkinPicker` | no | | | | |
| DC-10 | `DEBUG:missing:diagnostics:pgf` | no | | | | |
| DC-11 | `DEBUG:missing:settings/Slash.lua:runTest` | no | | | | |
| DC-12 | `DEBUG:missing:modules/EnvInject.lua:Apply` | no | | | | |
| L-1 | `DEBUG:unsafe:LibKa0s/Schema.lua:ResetCounted` | no | | | | |

## The counts

| | Before | After |
|---|---|---|
| Lines in a normal session | 85 | |
| Lines in a steady state of 100 passes | 0 | |
| Lines in the diagnostics report | 49 | |
