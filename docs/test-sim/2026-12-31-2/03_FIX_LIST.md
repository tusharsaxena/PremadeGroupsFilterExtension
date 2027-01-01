# 03 Fix list: PremadeGroupsFilterExtension test mode and sim data, 2026-12-31, second look

Nothing to fix.

No P1, P2 or P3 row, and nothing is left for the owner. No deferred row is carried over: the last one,
`SIM:2026-12-14:TS-9`, was answered **no** on 2026-12-31.

## Side findings (left alone)

- SKIN-41 and SKIN-47 are signed off and describe the old triangle. SKIN-62 already says it replaces that part of them.
- With the test mode on, closing the Group Finder moves the panel to the middle without a fade-in. Compliant.
- A typed name with an accented capital does not match its lower-case form in the blocklist (`Blocklist.Key`).

All three were noted in the last bundle and have not changed.

## Upstream items

None.
