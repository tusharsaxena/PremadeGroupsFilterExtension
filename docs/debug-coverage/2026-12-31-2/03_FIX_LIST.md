# Premade Groups Filter Extension: debug coverage, fix list, 2026-12-31, second check

Nothing to fix.

The one row of `docs/debug-coverage/2026-12-31/` (DC-1, `DEBUG:missing:diagnostics:dependency versions`) is built, at
`modules/Diagnostics.lua:81`, `:89` and `:96`. The twelve rows of `docs/debug-coverage/2026-12-30/` still stand as built or ruled. The
code that changed since the last check added no flow: a leader's note is kept on Enter and has its line
(`modules/Blocklist.lua:179`). The newest audit, `docs/audits/2026-12-31-2/`, lists nothing on debug logging.

## For LibKa0s

Nothing new. L-1 of 2026-12-30 (`DEBUG:unsafe:LibKa0s/Schema.lua:ResetCounted`) is still in v1.152.0, at `libs/LibKa0s/Schema.lua:739`. The
owner agreed to report it, and `fcffacf` records that it was filed.

## Side findings

None.
