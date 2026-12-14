# 04 Execution plan: PremadeGroupsFilterExtension, LibKa0s v1.133.0

1. **Re-vendor commit** (`RV133-PGFE: ...`): both payloads copied whole from `git archive v1.133.0`, the prune by
   the tag's `tools/prune-icons.lua`, provenance rolled to v1.133.0 and the icon line grown by the mark's two
   faces (`CLAUDE.md`), the prose waiver for the catalog name, README icon credits, doc lines rolled (`CLAUDE.md`
   status paragraph, `docs/ARCHITECTURE.md`, `docs/module-map.md`), smoke DIAG-5, and this bundle.

Gate: `~/.claude/dev-copilot/bin/ka0s-bounded luacheck .` 0/0 and
`~/.claude/dev-copilot/bin/ka0s-bounded lua tests/run.lua` green (Retail only, per the roster's Clients).
