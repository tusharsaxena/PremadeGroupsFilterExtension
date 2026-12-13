# 04 Execution plan: PremadeGroupsFilterExtension, LibKa0s v1.132.0

1. **Re-vendor commit** (`RV-PGFE: ...`): both payloads copied whole from `git archive v1.132.0`, prune by the tag's
   `tools/prune-icons.lua`, provenance rolled to v1.132.0 (`CLAUDE.md`), icons line kept, `tests/loader.lua`
   gains `WidgetsFramePick.lua` after `WidgetsDragPlace.lua`, doc lines rolled (`CLAUDE.md` status paragraph,
   `docs/ARCHITECTURE.md:34`, `docs/module-map.md:4`), this bundle and the v1.131.1 span bundle.
2. **LibKa0s#138 guard** (same commit): `tests/test_testmode.lua` gains a case that installs `T.guardRealName`
   on the mock before any source loads (`opts.mock`), runs the test mode on and off, hovers Apply and Clear, and
   asserts no leak; it then plants the real name on a panel child and asserts the guard reports it, so the case
   is falsifiable. Smoke TEST-8.
3. **LibKa0s#135 PGFE-RM-1** (same commit): a red-first case in `tests/test_apply.lua` pins the Clear tooltip
   (no "stay as they are"; says the checkboxes go back to how they were before Apply; keeps your own text), then
   the `locales/enUS.lua` rewording. Smoke APPLY-32.
4. SkinEUI 5 arrives with the copy; smoke SKIN-60.

Gate at each step: `~/.claude/dev-copilot/bin/ka0s-bounded luacheck .` 0/0 and
`~/.claude/dev-copilot/bin/ka0s-bounded lua tests/run.lua` green.
