# 02 Candidates: PremadeGroupsFilterExtension, LibKa0s v1.129.0 -> v1.130.0

Sources: `git -C ../LibKa0s log --oneline v1.129.0..v1.130.0` (26 commits), the CHANGELOG block v1.130.0 at the tag
(its thirteen LG entries and each entry's *What a consumer owes*), and the Options document pair 3g reads. The run's
gap list (Ka0sAddonsCommonTasks `docs/2026-12-09-ADDON_POLISH/GAPS.md`) names this addon in four consumer lists:
G-11, G-18, G-23 and G-42. The run lead's ruling adopts every one of them, plus any other candidate whose value
clearly beats its cost. The one blocker 3g found, the Options stub's `RefuseInCombat`, is in none of the classes
below: it was fixed in the re-vendor commit.

## A. Delivered on the copy (no host change)

- **The Test mode row's `default = false`** (OptionsComposeMaster 2, CHANGELOG *Reset all settings ends test mode
  (LG-03)*). This addon already passed `defaults.testMode = false`, so nothing changed on screen. Dropping the
  now-redundant override is B1.
- **Kit 73's prose gate skips `docs/seed-research/`, `docs/test-sim/` and `docs/settings-rework/`** (CHANGELOG *The
  prose gate skips ... (LG-13)*). This addon keeps the last two. `tests/prose_waivers.lua` carries no waiver for
  either, so there is nothing to retire. The Documentation map wording is B3.
- **Kit 73's secret installers** (`LG-12`). They are reachable, and no suite here shadows `issecretvalue` or `type`.
- **OptionsFlow 4's no-subgroup report** (`LG-09`). No host row here carries a `subgroup` (3g), so nothing is reported.
- **OptionsCompose 22's skin tooltip wording** (`LG-05`). This addon composes no `FontGroup` or `BarGroup`, so its
  pages show none of the reworded tooltips.
- **The Sim document's corrected host contract** (`LG-01`), docs only. Sim is not consumed here.

## B. Host change required (candidates)

| # | Surface | Evidence | Files here | Blast radius | Recommendation |
|---|---|---|---|---|---|
| B1 | Drop `defaults.testMode` from `MasterControls` (OptionsComposeMaster 2) | CHANGELOG v1.130.0 *Reset all settings ends test mode (LG-03)*, *What a consumer owes*: "PremadeGroupsFilterExtension may drop `defaults.testMode`"; GAPS G-11 consumer list | `settings/Panel.lua:65`, `tests/test_testmode.lua` | Removes one host override. The row's default is `false` either way | **Adopt** (G-11 consumer list) |
| B2 | `O.RefuseInCombat` on the Reset all popup's accept (Options 41) | New Options document, *`O.RefuseInCombat`, the combat refusal for a host's own confirmation (`LG-07`)*; LibKa0s `LibKa0s/Options.lua:549`; options-ui-§2 *A host confirmation is refused in combat too* (MUST from this re-vendor); anti-pattern #132 | `settings/Schema.lua` (`EnsureResetPopup`), `settings/Slash.lua` (`runResetAll`), `tests/test_reset.lua`, `docs/settings-panel.md`, `docs/smoke-tests.md` | Additive: one guard in the accept and a data marker on the slash path | **Adopt**. It fixes a live defect: the popup sits above the page's combat cover, and its Yes reset the profile mid-pull. Once this re-vendor lands the standard makes it owed |
| B3 | Documentation map names `docs/settings-rework/` and `docs/test-sim/` as frozen | CHANGELOG *LG-13*, *What a consumer owes*: "every host keeping `docs/test-sim/` or `docs/settings-rework/` name both stores"; GAPS G-23 consumer list | `docs/ARCHITECTURE.md:331-333` | Doc only | **Adopt**. Both stores were already named. The sentence now calls both frozen, where it said so of test-sim alone |
| B4 | Skin tab advice wrap cites skinning-§3 | GAPS G-42 consumer list ("Reword the :386 comment to cite skinning-§3"); WowAddonStandards `standards/standards/skinning.md:48` *Host lines under the rows (MAY, v2.129.0)* | `settings/Panel.lua:387`, `docs/settings-panel.md:96-97` | Comment and doc only | **Adopt**. The frozen `docs/settings-rework/2026-12-09/` D1 text is not edited |
| B5 | The panel alone's test strip cites preview-mode v2.129.0 | GAPS G-18 consumer list; WowAddonStandards `standards/standards/preview-mode.md:15`, `:30` | `modules/Panel.lua:150`, `docs/smoke-tests.md` TEST-7 | Comment and doc only. TS-1's code already meets the MUST (`modules/Panel.lua` `buildStrip`, `L.PANEL_TITLE_TEST`) | **Adopt** for the addon-side text. Moving the standards reference itself belongs to `/dev-copilot:wow-revendor-standards`, and this addon's three-place reference carries no version to roll |
| B6 | `needs`, the dependent tail on composed rows (OptionsCompose 22) | CHANGELOG *LG-04* | none | n/a | Decline. This addon composes no `ColorPair`, `PositionBlock`, `FontGroup`, `BorderGroup` or `BarGroup`. Its one dependent tail (the region colors under *Show region tags*) is hand-written in `L.REGION_COLOR_TOOLTIP` on host rows, where `needs` does not reach |
| B7 | `O.PageHeader{ layout }` (OptionsHeader 2) | CHANGELOG *LG-06* | none | n/a | Decline. No page band, and the only `PageHeader` here is the library-absent stub's no-op |
| B8 | `O.Section(ctx, label, { parent })` (OptionsWidgets 48) | CHANGELOG *LG-08* | none | n/a | Decline. The one `Helpers.Section` call (`settings/Panel.lua:182`) draws into the page scroll on a host tab. There is no bespoke editor container |
| B9 | Kit `installSecretType` / `installSecretValue(env)` (kit 73) | CHANGELOG *LG-12* | none | n/a | Decline. No suite here simulates a secret value |

## C. Whole-module adoption

| # | Major | Recommendation |
|---|---|---|
| C1 | `LibKa0s-Callout-1.0` (minor 8, the `tag` line) | Decline. The addon draws no call-out |
| C2 | `LibKa0s-WaypointArrow-1.0` (minor 4, `sampleStrip`) | Decline. No waypoint arrow |
| C3 | `LibKa0s-Sim-1.0` (minor 8, `close = "session"`) | Settled decline, premise unchanged. No simulator ships, and the test mode is the whole preview surface (`docs/scope.md`, TS-3 of `docs/test-sim/2026-12-09/`, commit `1b1ba48`) |

Perf, the other unconsumed major in the payload, did not move in this range. It stays the recorded performance-§12
exemption (`docs/ARCHITECTURE.md`, *Documented deviations*).
