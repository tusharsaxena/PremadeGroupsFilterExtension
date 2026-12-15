# 04 Execution plan: PremadeGroupsFilterExtension, LibKa0s v1.134.0

1. **FF-1, re-vendor**: both payloads copied whole from `git archive v1.134.0`, the prune by the tag's
   `tools/prune-icons.lua`, provenance rolled to v1.134.0 (`CLAUDE.md`), the two blockers (loader list,
   `FadeRows` stub), doc lines rolled (`CLAUDE.md` status paragraph, `docs/ARCHITECTURE.md`,
   `docs/module-map.md`), the standard's vendored quirks block restamped to v2.133.0, and this bundle.
2. **FF-2, the fade**: characterization cases first (`tests/test_fade.lua`, red under the unrouted panel), then
   the defaults, `W.RegisterFade`, the Window tab and the panel's show and hide through the fader.
3. **FF-3, the folded marker**: none to replace (no `W.Fold`), recorded and skipped.

Gate: `~/.claude/dev-copilot/bin/ka0s-bounded luacheck .` 0/0 and
`~/.claude/dev-copilot/bin/ka0s-bounded lua tests/run.lua` green (Retail only, per the roster's Clients).
