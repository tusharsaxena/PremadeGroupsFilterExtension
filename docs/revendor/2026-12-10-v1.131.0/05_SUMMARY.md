# 05 Summary: PremadeGroupsFilterExtension, LibKa0s v1.130.1 -> v1.131.0

Written 2026-12-10 on `feat/2026-12-10-v1131-revendor` (item RV-PGFE), following
`/dev-copilot:wow-revendor-libka0s` (dev-copilot 2.15.0). Nothing pushed, no GitHub write.

## The delta

- Base v1.130.1 from the `CLAUDE.md` provenance line, agreeing with the last payload commit (`90e746c`). The run's
  task text said v1.130.0; the line says v1.130.1, and the line decides. One tag in range: v1.131.0 (`1eb4f011`,
  pushed).
- Four file minors moved: TooltipBlock 2 -> 3, OptionsSkinPicker 12 -> 13, OptionsSkinPickerQueue 2 -> 3, Perf
  17 -> 18 (`01_DELTA.md` 3c). No file added or removed, no `NEEDS_*` floor rises. Kit revision 74 on both sides,
  no kit file changed.
- Step 0 pre-flight: this addon's row `ok`. No span bundle (28 vendored tags, 28 recorded). No base correction.

## Blockers

None. Of the moved majors only Options is consumed, and its one behavioural change (the picker's settle on
`DefaultSkin()`) cannot fire here, because `NS.SkinChoice` already answers `DefaultSkin()` for an empty store
(`01_DELTA.md` 3g).

## What arrived for free (class A)

- OptionsSkinPicker 13 / Queue 3: the settle-on-default close. A no-op here (see Blockers).
- Perf 18: `(no bucket fired)` under an empty bucket table, in the library's report text.
- TooltipBlock 3: the `perfParent` bracket. Not consumed here.

## The copy

- Both payloads were copied whole from `git archive v1.131.0`. Content and byte diffs were empty in both directions
  before the prune.
- Provenance rolled to v1.131.0 (`CLAUDE.md:56`). The `LibKa0s icons:` line kept unchanged (twelve names). No
  provenance split.
- The tag's `prune-icons.lua` cut `media/icons/` back to 14 files (the twelve icons plus `CREDITS.txt` and
  `LICENSE-open-iconic.txt`), removing the 5828 undeclared icon files the copy brought back, and removed the 362
  files of the `callout` sound pack (sounds `none`). A second run reports `removed 0`. After the prune `git status`
  lists only the four changed library files under `libs/`.
- README credits unchanged (Open Iconic only). No README provenance line. No dead stub mirror.
- Doc lines rolled: `CLAUDE.md:27-29` (status paragraph), `docs/ARCHITECTURE.md:34`, `docs/module-map.md:4`.

## Adopted

| # | Surface | Commit |
|---|---|---|
| - | Re-vendor (payloads, provenance, doc lines, this bundle) | the `RV-PGFE:` re-vendor commit |

No candidate: `02_CANDIDATES.md` lists zero class B and zero class C items, and every consumer obligation (MODULES
re-pins, picker-close assertions, report line counts, OptionsFlow 4's stray-row report) checks out as already met.

## Declined

TooltipBlock's `perfParent`: not applicable (no tooltip block here). Recorded in `03_DECISIONS.md`; no issue filed,
under the pass's rule.

## Unreached

None.

## Gates

| Gate | luacheck | headless (`lua tests/run.lua`) |
|---|---|---|
| Baseline, before the copy | 0 / 0 in 78 files | 639 passed, 0 failed, 1 skipped |
| Re-vendor commit | 0 / 0 in 78 files | 639 passed, 0 failed, 1 skipped |

The count did not move (639), so `docs/test-cases.md` and the README badge are unchanged. OptionsFlow probe: 0
reports over the landing page and the General page's four tabs. This addon is Retail-only, so no
`KA0S_KIT_CLIENT=forever` pass is owed.

## Owner smoke

- On a fresh profile, open the first-run skin picker and close it with the close control without choosing: the
  panel stays on Ka0s Default, and `/pgfe` settings show Ka0s Default as the skin (no visible change from v1.130.1).
- `/pgfe skin`, preview another skin, press Escape: the preview is put back to the stored skin.
