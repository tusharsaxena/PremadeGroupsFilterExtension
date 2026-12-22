# 05 Summary: PremadeGroupsFilterExtension, v1.138.0 -> v1.139.0

- **Tag:** v1.138.0 -> v1.139.0, base from the provenance line (`f5c912b`). Minors moved: TooltipBlock 4->5,
  TooltipBlockRoles 1->2, WidgetsReorder 8->9, WidgetsReorderPool 1->2, WidgetsVirtualBand 1->2, ExportWindow 3->4,
  ExportChat new at 1, OptionsTabbed 5->6. Kit revision 81 unchanged.
- **Span bundle / base correction:** none.
- **Class A:** the band and tooltip-font fixes arrive as bytes; this addon draws neither.
- **Blockers (fixed in the re-vendor commit):** `tests/loader.lua` adds `ExportChat.lua`; the Options stub adds
  `KeepOwn` and `KeepDefer` for `Kit.assertSurfaceParity`.
- **Declarations:** icons line kept (14 names), `LibKa0s forever: no.` kept. Prune: kept 16 icon files, removed
  5826; sounds removed 362; Forever files removed 7. README credits unchanged (Open Iconic only, as before). No
  dead stub mirrors.
- **Adopted:** nothing. **Declined:** nothing filed. **Deferred, out of scope:** ReorderPool extensions,
  `KeepOwn`/`KeepDefer`, Export window chat.
- **Gate:** `ka0s-bounded luacheck .` 0 warnings / 0 errors in 84 files; `ka0s-bounded lua tests/run.lua` 708
  passed, 0 failed, 1 skipped (709), and the same with `--jobs auto` (16 shards); `tests/perf.lua` exit 0, 28
  budget checks, 0 over. Retail-only addon: one kit profile.
