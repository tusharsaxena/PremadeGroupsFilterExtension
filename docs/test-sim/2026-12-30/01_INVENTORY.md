# 01 Inventory: PremadeGroupsFilterExtension test mode and sim data, 2026-12-30

Phase 1 of `/dev-copilot:wow-test-sim-mode-data release` (dev-copilot 3.1.0), the `sim` step of the
pre-release chain, on branch `feat/2026-12-30-pre-release` at `7fad002`.

- **Standard:** v2.153.1 (WowAddonStandards `2a41941`; the sibling checkout is clean and equals origin's `master`)
- **Library:** LibKa0s v1.150.0 (`libs/LibKa0s/Sim.lua` minor 9, unused here; test kit revision 84)
- **Clients:** Retail only (`roster_clients.py`: `retail`), TOC `## Interface: 120107`
- **Why now:** `prerelease.py holds --step sim` answered "changed since docs/test-sim/2026-12-26: 0a098aa".

The whole-addon inventory stands in the 2026-12-09, 2026-12-14, 2026-12-16 and 2026-12-26 bundles. This file
re-checks it and adds what changed since `99430af`, the last commit of the 2026-12-26 bundle.

## What changed since 2026-12-26

| Commit | Change | Drawn by the test mode? |
|---|---|---|
| `b31f2b6` RV-PG (LibKa0s v1.148.0) | *Tool window scale*, a fourth row on General > Window (`window.toolScale`, 0.5 to 2, default 1), and the default sentence in a composed row's tooltip | No. It sizes the library's debug console, copy window and skin picker, never the filter panel |
| `0a098aa` R2-PG (v1.149.0) | The row's tooltip names those three windows (`settings/Panel.lua`, `TOOL_SCALE`) | No, a settings tooltip |
| `a8337bb`, `3cabf32` | Version 2.1.1 and 2.2.0 | No |
| `122eb06` (v1.150.0) and the audit, settings and debug bundles | Test kit and documents | No |

`modules/`, `locales/` and the test-mode wiring in `core/` and `settings/` are unchanged since the last re-look.

## 1.1 What the addon draws: the new rows

| # | Feature or state | Source |
|---|---|---|
| X1 | *Tool window scale*: the three library windows at 0.5, 1 and 2 | `settings/Panel.lua:153-172`, `defaults/Profile.lua:52-55` |
| X2 | Its tooltip names this addon's three windows | `settings/Panel.lua`, `TOOL_SCALE` |
| X3 | A library-composed row's tooltip says its default once | the library, over `Helpers.FadeRows` and the Master controls |

New event-driven features: none.

## 1.2 Test and sim data

Both discovery commands were run again. The hits are those of 2026-12-26.

- **A. Test mode.** One handler, the schema's session row `state.testMode` (`settings/Schema.lua:33-48`) over
  `Panel.SetTestMode`. Its surfaces are `/pgfe test [on|off]`, the Master controls box, the launcher entry and the
  skin picker's preview. It ends by its switch, at combat start, at the stand-down and at *Reset all settings*.
  It has no data set by ruling R7-PG: the panel alone draws the player's live filters.
- **B. Unlock preview.** None; the panel is not movable (a ratified row).
- **C. Simulator.** None (a MAY; why no feature has a step is in `docs/testing.md`, *Test mode and simulator*).
- **D. One-shot previews.** The Region tags preview line and the blocked-leader tooltip line, both in the settings.
- **E. Sample people.** None shipped. `tests/test_sample_names.lua` holds that.
- **F. Suites.** `test_testmode`, `test_fade`, `test_window_titles`, and the panel-alone cases of `test_presets`
  and `test_skin_eui`.
- **G. Smoke rows.** TEST-1 to TEST-9, FADE-4, FADE-5, FADE-9, FADE-10, BLOCK-8, APPLY-31. For X1 to X3: FADE-11 and
  FADE-12 (passed 2026-12-29) and FADE-13 (Result blank).
- **H. Docs.** `docs/testing.md`, `docs/scope.md`, `docs/slash-dispatch.md`: current.

## 1.4 Client split and currency

Retail only. No test data names game content; the dungeon list on the panel is read from the client.

## 1.5 Secret values and combat

The one value that can arrive secret is a leader's or applicant's **name**. Four guards stop it:
`Regions.GetRegion` (`modules/Regions.lua:76`), `RegionTags.Tag` (`modules/RegionTags.lua:71`), and
`Blocklist.Key` and `leaderOf` (`modules/Blocklist.lua:46`, `:214`).

The cases on those paths feed a **plain string** and replace `NS.IsConcatSafe` with a stub. So no case proves
that the library's real probe catches a secret, or that nothing reads the name first. Earlier bundles kept it that way
because `Kit.secret` answers `type() == "table"` and stopped at the type guard. The kit now has
`Kit.installSecretType` (`tests/_kit/secrets.lua`, revision 73), which makes `type()` answer "string" for a secret
string, as the client does. The reason no longer holds: `03_FIX_LIST.md`, TS-1.

Combat ending the test mode, and its refusal in combat, are covered (`test_testmode`, `test_fade`, TEST-4).

## 1.7 Baseline

`luacheck .`: 0 warnings, 0 errors in 84 files. `lua tests/run.lua`: 714 passed, 0 failed, 1 skipped. Green.
