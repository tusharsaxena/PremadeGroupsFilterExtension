# 03 Fix list: PremadeGroupsFilterExtension test mode and sim data, 2026-12-31

No P1 and no P2. Nothing is left for the owner.

| ID | Priority | What | Kind | Outcome |
|---|---|---|---|---|
| TS-1 | P3 | The log's *shown alone (test mode)* line has no case and no smoke step | suite, smoke | taken |
| TS-2 | P3 | The report's `pgf` section is never read with the panel alone | suite, smoke | taken |
| TS-3 | P3 | Two event-driven features say nowhere why no scenario plays them, and the ruling on state words is not in the docs | doc | taken |

## TS-1 (P3): the log's line for the panel alone

- **Closes:** Y4b. **Files:** `tests/test_testmode.lua`, `docs/smoke-tests.md` (DIAG-9). **Client:** Retail.
- **Case:** "test mode: the log says the panel stands alone, then docked, then why it is hidden". Red when the hidden reason
  is written while the test mode has the panel on screen.
- **Smoke:** one step added to DIAG-9, whose Result is still blank.

## TS-2 (P3): the report with the panel alone

- **Closes:** Y5b. **Files:** `tests/test_diagnostics.lua`, `docs/smoke-tests.md` (DIAG-10). **Client:** Retail.
- **Case:** "diagnostics: with the test mode on, the pgf section says the panel shows and the window does not". Red when the
  panel's state is worked out from Premade Groups Filter's window.
- **Smoke:** two values added to DIAG-10, whose Result is still blank.

## TS-3 (P3): the documented reasons

- **Files:** `docs/testing.md`, *Test mode and simulator*. No case and no smoke row: text only.

## Closed by the owner: `SIM:2026-12-14:TS-9`

Words after `/pgfe test` for four rare panel states. The owner answered **no** on 2026-12-31. The four states keep their
suite cases, `docs/testing.md` records the ruling, and the row is no longer carried.

## Side findings (left alone)

- SKIN-41 and SKIN-47 are signed off and describe the old triangle. SKIN-62 already says it replaces that part of them.
- With the test mode on, closing the Group Finder moves the panel to the middle without a fade-in. Compliant.
- A typed name with an accented capital does not match its lower-case form in the blocklist (`Blocklist.Key`).

## Upstream items

None.
