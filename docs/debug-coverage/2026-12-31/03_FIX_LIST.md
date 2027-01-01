# Premade Groups Filter Extension: debug coverage, fix list, 2026-12-31

One row, not blocking. It is for Retail, the only client.

The twelve rows of `docs/debug-coverage/2026-12-30/` were read again at the evaluated commit and are gone: eleven are built and one
is ruled in `docs/debug.md`. PGE-57 of the audit, which that bundle counted as open and blocking, is built too (`c84d32b`). No row of
the newest audit, `docs/audits/2026-12-31/`, on debug logging is open.

## Blocks a release

Nothing.

## Does not block

| Row | Stable id | Flow | Where | Rule |
|---|---|---|---|---|
| DC-1 | `DEBUG:missing:diagnostics:dependency versions` | F1 | `modules/Diagnostics.lua:82`, `:89` | debug-logging-§14 |

| Row | Before | After, with an example | Fires | Test |
|---|---|---|---|---|
| DC-1 | `PremadeGroupsFilter namespace=true dialog=true dungeonPanel=true`, and `PremadeRegions loaded=false` | `PremadeGroupsFilter version=7.6.6 namespace=true dialog=true dungeonPanel=true`, and `PremadeRegions loaded=true version=1.2.3`, with `none` when the addon is not there | only in the report; no line more, two values on lines it has | the two versions read from the fakes' addon data; no error when the client has none, or when either addon is missing |

- **DC-1.** This addon reads PGF's own files, and `core/PGFBridge.lua:5` records the PGF version those reads were checked against
  (7.6.6). After a PGF update breaks something, the version is the first thing to ask the player for. LibKa0s already has the reader
  (`GetAddOnMetadata`, `libs/LibKa0s/Env.lua:61`).

## For LibKa0s

Nothing new. L-1 of 2026-12-30 (`DEBUG:unsafe:LibKa0s/Schema.lua:ResetCounted`) is still in v1.151.1, at `libs/LibKa0s/Schema.lua:739`. The
owner agreed to report it, and `fcffacf` records that it was filed.

## Side findings

None.
