# 05 Summary: PremadeGroupsFilterExtension, LibKa0s v1.134.0 -> v1.135.0

Written 2026-12-16 on `feat/2026-12-16-owner-feedback-r8b` (item R8B-RV1 of Ka0sAddonsCommonTasks
`docs/2026-12-15-OWNER_FEEDBACK_ROUND8/`), following `/dev-copilot:wow-revendor-libka0s` (dev-copilot 2.31.2).
Nothing pushed, no GitHub write.

## The delta

- Base v1.134.0 from the `CLAUDE.md` provenance line. Tag v1.135.0 (`ec4c6d03`, local, unpushed).
- Four file minors moved (Core 22, Widgets 33, WidgetsHeader 7, OptionsComposeMaster 4); no new file; kit
  revision 76 unchanged (`01_DELTA.md`).

## Blockers

None. No re-pin, no tooltip sentence, no Core stub member owed (`01_DELTA.md`, 3g).

## The copy

- Both payloads copied whole; content and byte diffs empty in both directions before the prune.
- Provenance rolled to v1.135.0; `LibKa0s icons:` line kept (fourteen names); the prune removed the 362
  `callout` sound files the copy brought back. No credit change, no dead stub mirror.
- Standard reference: the three places (TOC `X-Standard`, README badge, `CLAUDE.md` compliance section) carry no
  version and already match; the vendored Retail quirks block restamped to v2.134.0, content unchanged.

## Adopted

Nothing: the grip rule needs a resizable, lockable window, and this addon has none.

## Gates

- Before the copy: `luacheck .` 0 / 0 in 83 files; `lua tests/run.lua` 691 passed, 0 failed, 1 skipped.
- After: see the R8B-RV1 commit body (Retail only).
