# 04 Plan and ledger: PremadeGroupsFilterExtension test mode and sim data, 2026-12-30

Phase 2b of `/dev-copilot:wow-test-sim-mode-data release`. The approval is the owner's standing ruling of 2026-12-28:
a release takes every row it can close in the data, the suites and the docs, and asks nothing about them. Branch:
`feat/2026-12-30-pre-release`.

## Claude's calls

- TS-1 adds cases and leaves the stubbed ones, which also pin that the probe is asked at call time.
- TS-1 and TS-2 land in one commit with this bundle: they are small and share the regenerated case inventory.
- TS-1 pins guards that already work, so its cases pass on arrival. Each was proved in a scratch copy by dropping the
  guard it pins, one at a time, and seeing the case fail. TS-2's case was proved by dropping `docs/test-sim/`.
- The bundle was written up after the suite edits, not before them. No addon code changed in either phase.

## Ledger

| ID | Status | Commit |
|---|---|---|
| TS-1 | Done | the commit that adds this bundle |
| TS-2 | Done | the commit that adds this bundle |
| TS-3 | Left for the owner (`SIM:2026-12-14:TS-9`) | none |

Gate after the fixes, Retail: `luacheck .` 0 warnings, 0 errors in 84 files; `lua tests/run.lua` 718 passed, 0 failed,
1 skipped, serial and with `--jobs auto` (714 before; four cases added). `docs/test-cases.md` and the README badge are
regenerated to 718. No smoke row is added or changed.
