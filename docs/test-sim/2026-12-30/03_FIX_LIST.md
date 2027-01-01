# 03 Fix list: PremadeGroupsFilterExtension test mode and sim data, 2026-12-30

No P1 and no P2. The release adds nothing that the test mode draws.

| ID | Priority | What | Kind | Outcome |
|---|---|---|---|---|
| TS-1 | P3 | The protected-name paths are tested with a stubbed probe, never with a secret | suite | taken |
| TS-2 | P3 | The sample-name guard reads five frozen stores it should skip | suite | taken |
| TS-3 | P3 | Four panel states cannot be shown on demand (first listed as TS-9 of 2026-12-14) | state words | left for the owner: `SIM:2026-12-14:TS-9` |

## TS-1 (P3): the protected-name paths meet a kit secret

- **Closes:** R5 and B7 in `02_COVERAGE.md`. It retires the carried row "the region tags' protected name stays `K`"
  (TS-7 of 2026-12-16, TS-10 of 2026-12-14), whose reason no longer holds (01, 1.5).
- **Cases, each red when its guard is dropped:**
  - `test_regiontags`: "a secret name reaching either painter leaves the row as Blizzard wrote it" (`RegionTags.Tag`);
  - `test_envinject`: "a secret leader name injects no region and is never blocked, and nothing raises"
    (`Regions.GetRegion`, `Blocklist.Key`);
  - `test_blocklist`: "a secret leader name is never keyed, matched, menued or tooltipped, and nothing raises"
    (`Blocklist.Key`, `leaderOf`).
- **Files:** those three suites, and `tests/run.lua`, which hands the kit's `secret` and `installSecretType` to them.
- **Smoke:** none owed. Client: Retail.

## TS-2 (P3): the sample-name guard skips every dated store

- **Gap:** `tests/test_sample_names.lua` skips six frozen stores. It does not skip `docs/test-sim/`, `docs/settings/`,
  `docs/settings-rework/`, `docs/debug-coverage/` or `docs/pre-release-checklist/`, so a bundle that quotes a test's
  sample name turns the suite red. The last three bundles listed it as a side finding.
- **Case:** `test_sample_names`: "every dated store under docs/ is skipped, and the living docs are not". Red when a
  store is dropped from the list, or when `docs/settings/` is written wide enough to hide `docs/settings-panel.md`.
- **Smoke:** none owed.

## TS-3 (P3): panel states the test mode cannot show on demand

- **Id for the owner:** `SIM:2026-12-14:TS-9`, from the first bundle that numbered it (then TS-6 of 2026-12-16).
- **States:** the readout while the season data loads, the readout with names too long for its width, the regions
  dropdown on an unsupported portal, and the line shown when Premade Groups Filter's own code has changed.
- **What it would take:** words after `/pgfe test` (`loading`, `overflow`, `portal`, `unsupported`), each feeding the
  panel made-up data. That changes what the addon draws, and ruling R7-PG says the test mode shows the panel as it is.
- **Today:** each state has a suite case, and the loading state has a smoke row (APPLY-25).
- **Recommendation:** no. They are brief or rare states, and a made-up data path beside the live one would have to be
  maintained with every panel change. A "no" ends the row, which has been carried since 2026-12-14.

## Retired: a simulator (TS-11 of 2026-12-14, TS-8 of 2026-12-16)

It is not a gap. The standard makes a simulator optional and asks only that each event-driven feature say why it has no
step, which `docs/testing.md` does. Building one would mean made-up Group Finder results inside Blizzard's own frames.
It is no longer carried.

## Side findings (left alone)

- With the test mode on, closing the Group Finder moves the panel to the middle without a fade-in. Compliant.
- The preset note, when Premade Groups Filter's window was never opened, says it is not on the Dungeons category.
- A typed name with an accented capital does not match its lower-case form in the blocklist (`Blocklist.Key`).
- `CLAUDE.md` names `docs/test-sim/2026-12-16/` as the newest re-look. The audit's PGE-53 already asks to replace that
  history with a pointer.

## Upstream items

None.
