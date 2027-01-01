# 04 Plan and ledger: PremadeGroupsFilterExtension test mode and sim data, 2026-12-31

Phase 2b of `/dev-copilot:wow-test-sim-mode-data release`. The approval is the owner's standing ruling of 2026-12-28.
Branch: `feat/2026-12-30-pre-release`.

## Claude's calls

- TS-1 to TS-3 land in one commit with this bundle: they are small and share the regenerated case inventory.
- TS-1 and TS-2 pin code that already works, so their cases pass on arrival. Each was proved in a scratch copy: without the
  *shown alone* branch of `modules/Panel.lua` the first fails, and with the panel's state tied to the window in
  `modules/Diagnostics.lua` the second does.
- The new steps go into DIAG-9 and DIAG-10 instead of a new smoke row: neither has been run yet.
- No addon code changed.

## Ledger

| ID | Status | Commit |
|---|---|---|
| TS-1 | Done | the commit that adds this bundle |
| TS-2 | Done | the commit that adds this bundle |
| TS-3 | Done | the commit that adds this bundle |
| `SIM:2026-12-14:TS-9` | Refused by the owner, written down | the commit that adds this bundle |

Gate after the fixes, Retail: `luacheck .` 0 warnings, 0 errors in 86 files; `lua tests/run.lua` 756 passed, 0 failed,
1 skipped, with `--jobs 1` and `--jobs 4` (754 before; two cases added). `docs/test-cases.md` and the README badge are
regenerated to 756.
