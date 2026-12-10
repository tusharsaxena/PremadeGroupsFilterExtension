# 05 Summary: PremadeGroupsFilterExtension, LibKa0s v1.130.0 -> v1.130.1

Written 2026-12-10 on `feat/2026-12-10-side-findings`, following `/dev-copilot:wow-revendor-libka0s`
(dev-copilot 2.13.1). Nothing pushed, no GitHub write.

## The delta

- Base v1.130.0 from the `CLAUDE.md` provenance line. It agrees with the last payload commit (`9ec0570`). One tag in
  range: v1.130.1 (`8fbfb952`, pushed).
- No LibStub minor moved, no file was added or removed, no `NEEDS_*` floor rises (`01_DELTA.md` 3c, 113 files).
  The library payload is byte-identical between the two tags. Kit revision 73 -> 74, one runner file changed.
- Step 0 pre-flight: every roster row `ok`. No span bundle (27 vendored tags, 27 recorded). No base correction.

## Blockers

None. No major moved, no `__Attach*` site exists here, and no addon suite pins `KIT_VERSION` (`01_DELTA.md` 3f, 3g).

## What arrived for free (class A)

Kit revision 74's perf-row reader in `tests/_kit/run-automated-tests.sh`: rows wider than five columns now count
and table. This addon's `tests/perf.lua:347-349` prints five columns, which the version-74 document says render
byte for byte as before, so nothing visible changes here.

## The copy

- Both payloads were copied whole from `git archive v1.130.1`. Content and byte diffs were empty in both directions
  before the prune.
- Provenance rolled to v1.130.1 (`CLAUDE.md:54`). The `LibKa0s icons:` line was kept unchanged (twelve names:
  chevron-down, chevron-up, clear, close, confirm, copy, eye, info, move, reset, settings, volume-high). No
  provenance split.
- The tag's `prune-icons.lua` cut `media/icons/` back to 14 files (the twelve icons plus `CREDITS.txt` and
  `LICENSE-open-iconic.txt`), removing the 5828 undeclared icon files the copy brought back. It also removed the
  362 files of the `callout` sound pack (`sounds none (no LibKa0s sounds: line); kept 0 file(s), removed 362`).
  After the prune, `git status` lists no path under `libs/`: the tree matches what the v1.130.0 prune left.
- README credits unchanged (Open Iconic only, still the one set that ships). No README provenance line. No dead
  stub mirror.
- Doc lines rolled: `CLAUDE.md:27-28` (status paragraph), `docs/ARCHITECTURE.md:34`, `docs/module-map.md:4`.
  Lines that cite v1.130.0 as the release a behavior arrived in (`settings/OptionsSetup.lua:101`,
  `docs/smoke-tests.md` COMBAT-4 and others) are history and stay.

## Adopted

| # | Surface | Commit |
|---|---|---|
| - | Re-vendor (payloads, provenance, doc lines, this bundle) | the `SF-RV:` re-vendor commit |

No candidate: `02_CANDIDATES.md` lists zero class B and zero class C items.

## Declined

None, so no issue is owed.

## Unreached

None.

## Gates

| Gate | luacheck | headless (`lua tests/run.lua`) |
|---|---|---|
| Baseline, before the copy | 0 / 0 in 78 files | 639 passed, 0 failed, 1 skipped |
| Re-vendor commit | 0 / 0 in 78 files | 639 passed, 0 failed, 1 skipped |

The count did not move (639), so `docs/test-cases.md` and the README badge are unchanged. The
`KA0S_KIT_CLIENT=forever` pass was skipped because this addon is Retail-only and its `CLAUDE.md` names none. No
authored Lua file is over the 1500-line cap (largest `modules/PanelRows.lua`, 819). Touched files follow
`git check-attr eol` (CRLF working tree for the docs and the kit's `.md`/`.lua`; LF for `run-automated-tests.sh`).
No smoke row is owed.
