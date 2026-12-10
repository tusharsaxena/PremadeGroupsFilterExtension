# 04 Execution plan: PremadeGroupsFilterExtension, LibKa0s v1.131.0

No candidate was adopted (`03_DECISIONS.md`), so the plan is the re-vendor commit alone:

1. Copy both payloads whole from `git archive v1.131.0`; both diffs, both directions, content empty before the prune.
2. Roll the `CLAUDE.md` provenance line to v1.131.0 and keep the `LibKa0s icons:` line under it unchanged.
3. Run the tag's `tools/prune-icons.lua` (icons to the declaration, sounds `none`).
4. Roll the live version mentions that name the vendored tag (`CLAUDE.md:27-29` status paragraph,
   `docs/ARCHITECTURE.md:34`, `docs/module-map.md:4`).
5. Gate: `luacheck .` 0 / 0 and `lua tests/run.lua` green through `ka0s-bounded`; the 1500-line cap; payloads equal
   to the tag ignoring CR; the OptionsFlow probe (`02_CANDIDATES.md`); the test count, `docs/test-cases.md` and the
   badge if the count moves (no consumer-side test is added).
6. One commit, subject starting `RV-PGFE: `, carrying the payloads, the provenance roll, the doc lines and this
   bundle. Then re-checkout every written file so the working tree matches `.gitattributes` (eol=crlf), and re-gate.

No characterization test is owed: no addon Lua changes.
