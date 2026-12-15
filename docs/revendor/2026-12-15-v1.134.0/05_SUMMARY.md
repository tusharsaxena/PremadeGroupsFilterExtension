# 05 Summary: PremadeGroupsFilterExtension, LibKa0s v1.133.0 -> v1.134.0

Written 2026-12-15 on `feat/2026-12-15-fade-fold-marker` (item FF-1 of Ka0sAddonsCommonTasks
`docs/2026-12-15-FADE_AND_FOLDED_MARKER/`), following `/dev-copilot:wow-revendor-libka0s` (dev-copilot 2.30.0).
Nothing pushed, no GitHub write.

## The delta

- Base v1.133.0 from the `CLAUDE.md` provenance line. Tag v1.134.0 (`a7d4b3a8`, local, unpushed).
- Eleven file minors moved and one file is new (`WidgetsFade.lua` minor 1); kit revision 75 -> 76
  (`01_DELTA.md`).

## Blockers

Two, fixed in the copy commit: the loader's explicit LibKa0s list and the Options stub's `FadeRows`.

## The copy

- Both payloads copied whole; content and byte diffs empty in both directions before the prune.
- Provenance rolled to v1.134.0; `LibKa0s icons:` line kept (fourteen names); the prune removed the 362
  `callout` sound files the copy brought back. No credit change, no dead stub mirror.

## For free (class A)

The debug console and its copy window fade (defaults until FF-2 registers the addon's config).

## Adopted

The fade, in FF-2. The fold marker does not apply (no `W.Fold`).

## Gates

- Before the copy: `luacheck .` 0 / 0 in 82 files; `lua tests/run.lua` 681 passed, 0 failed, 1 skipped.
- After: `luacheck .` 0 / 0 in 82 files; `lua tests/run.lua` 681 passed, 0 failed, 1 skipped (Retail only).
