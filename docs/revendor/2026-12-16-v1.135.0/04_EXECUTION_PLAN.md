# 04 Execution plan: PremadeGroupsFilterExtension, LibKa0s v1.135.0

1. **R8B-RV1, re-vendor**: both payloads copied whole from `git archive v1.135.0`, the prune by the tag's
   `tools/prune-icons.lua`, provenance rolled to v1.135.0 (`CLAUDE.md`), doc lines rolled (`CLAUDE.md` status
   paragraph, `docs/ARCHITECTURE.md`, `docs/module-map.md`), the standard's vendored Retail quirks block restamped to
   v2.134.0 (content equal to v2.134.0's `client-quirks.md`), and this bundle.
2. **R8B-GRIP**: skipped, no grip of the addon's own (recorded in the R8B-RV1 commit and the run's report).

Gate: `~/.claude/dev-copilot/bin/ka0s-bounded luacheck .` 0/0 and
`~/.claude/dev-copilot/bin/ka0s-bounded lua tests/run.lua` green (Retail only, per the roster's Clients).
