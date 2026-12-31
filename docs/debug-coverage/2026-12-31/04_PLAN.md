# Premade Groups Filter Extension: debug coverage, plan, 2026-12-31

Status: closed

## The rulings

2026-12-31, the owner: DC-1, "yes, as recommended". The answer is in `docs/pre-release-checklist/attempt.json`, under the `debug` step,
marked applied.

## The ledger

| Row | Id | Blocks | Ruling | Test | Smoke row | Commit |
|---|---|---|---|---|---|---|
| DC-1 | `DEBUG:missing:diagnostics:dependency versions` | no | yes, 2026-12-31 | `tests/test_diagnostics.lua`, "dependencies gives the versions of PGF and PremadeRegions" and "a version that cannot be read is none, never an error" | DIAG-11 | `fc6b77a` |

## The counts

| | Before | After |
|---|---|---|
| Lines in a normal session | 102 | 102 |
| Lines in a steady state of 100 passes | 0 | 0 |
| Lines in the diagnostics report | 55 | 55 |

The check was run again after the build: `docs/debug-coverage/2026-12-31-2/`.
