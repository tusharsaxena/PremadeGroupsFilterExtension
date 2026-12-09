# 02 Candidates: PremadeGroupsFilterExtension, LibKa0s v1.130.0 -> v1.130.1

Sources, in the spec's order: `git -C ../LibKa0s log --oneline v1.130.0..v1.130.1` (4 commits, `01_DELTA.md` 3a);
the one CHANGELOG block in range, `## v1.130.1 — 2026-12-10` at the tag; and the `Since` markers of every major
whose minor moved, which is none (`01_DELTA.md` 3c), so no library API document is read. The kit's own document,
`docs/api/testkit/version-74-docs.md` at v1.130.1, was diffed against `version-73-docs.md`.

## A. Reached the addon on the re-vendor alone (delivered, not offered)

| # | Item | Evidence | Effect here |
|---|---|---|---|
| A1 | Kit revision 74: `run-automated-tests.sh` counts and tables perf rows wider than five columns | CHANGELOG v1.130.1, *The runner reads perf rows wider than five columns (SF-LIB, KC-AT-1)*; `docs/api/testkit/version-74-docs.md`, *What changed* | None visible. `tests/perf.lua:347-349` prints five columns, and a five-column table "renders byte for byte as before" (version-74 document). The fix is KickCD's (a sixth `book/iter` column) |

## B. Host change required

None. v1.130.1 adds no public surface, no descriptor field, no row type and no seam: "no public member moves"
(`docs/api/testkit/version-74-docs.md`, the paragraph under the header table), and no LibStub minor moved.

## C. Whole-module adoption

None new. The payload's majors are those of v1.130.0, whose unconsumed modules (Callout, WaypointArrow, Sim and the
rest) were ruled on in `docs/revendor/2026-12-09-v1.130.0/03_DECISIONS.md` (C1-C3). This range does not change any
premise of those rulings, so they stand as settled and are not re-offered.

## Candidates

Zero.
