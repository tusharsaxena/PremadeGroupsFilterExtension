# 04 Execution plan: PremadeGroupsFilterExtension, LibKa0s v1.130.1

No candidate was adopted (`03_DECISIONS.md`), so the plan is the re-vendor commit alone:

1. Copy both payloads whole from `git archive v1.130.1`; both diffs, both directions, content empty before the prune.
2. Roll the `CLAUDE.md` provenance line to v1.130.1 and keep the `LibKa0s icons:` line under it unchanged.
3. Run the tag's `tools/prune-icons.lua` (icons to the declaration, sounds `none`).
4. Roll the live version mentions that name the vendored tag (`CLAUDE.md:27`, `docs/ARCHITECTURE.md:34`,
   `docs/module-map.md:4`). Mentions that cite v1.130.0 as the release a behavior arrived in are history and stay.
5. Gate: `luacheck .` 0 / 0 and `lua tests/run.lua` green through `ka0s-bounded`; the 1500-line cap; the test
   count, `docs/test-cases.md` and the badge if the count moves (the kit change adds no consumer-side test);
   `git check-attr eol` on every touched file.
6. One commit, subject starting `SF-RV: `, carrying the payloads, the provenance roll, the doc lines and this bundle.

No characterization test is owed: no addon Lua changes.
