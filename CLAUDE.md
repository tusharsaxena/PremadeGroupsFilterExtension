# CLAUDE.md — Ka0s Premade Groups Filter Extension

**Ka0s WoW addon.** Adheres to the **Ka0s WoW Addon Standard** —
https://github.com/tusharsaxena/WowAddonStandards

## Standards compliance (read first)

This repo is built to the **Ka0s WoW Addon Standard** (URL above). All development here — features,
refactors, doc changes — MUST conform to it. The standard is the source of truth for layout, TOC
shape, the Ace substrate, schema-driven settings, slash/prefix conventions, locales, Compat,
tests/lint, and doc structure.

**If a change would deviate from the standard, STOP and flag the deviation explicitly.** Do not
silently deviate and do not silently "fix" to match. Surface it and let the user decide which of
two things it is:

1. **An accepted deviation** — this addon intentionally differs; record it as a row in
   `docs/ARCHITECTURE.md` -> `## Documented deviations`, shaped
   `| Rule | What differs | Why | Decided | Re-check trigger |`. That register is the single home:
   a deviation not in it is not ratified.
2. **A change to the standard itself** — the standard's definition should evolve; the update
   belongs upstream in the WowAddonStandards repo, after which this addon conforms to the new rule.

The newest compliance snapshot is `docs/audits/2026-10-10/` (standard v2.78.0; its findings and the
review bundle `docs/reviews/2026-10-10/` were consolidated in
`docs/reviews/2026-10-10/06_CONSOLIDATED_FINDINGS.md` and fixed on `fix/2026-10-10-audit-review`,
closing issues #4-#19, or filed upstream as LibKa0s#46, LibKa0s#47, WowAddonStandards#8, #9, #10;
the re-vendor they waited on landed at LibKa0s v1.75.0, kit 41, closing #25; its record is
`docs/revendor/2026-10-22-v1.75.0/`). The newest automated-test record is
`docs/automated-tests/20261104-042256/`.

When in doubt, treat standard conformance as a hard requirement and ask.

Start here, then read the docs:

- **`docs/ARCHITECTURE.md`** — module map, settings schema, slash surface, event wiring, taint
  notes, known limitations, documented deviations, and a one-line link to each topic doc it spilled
  (`pgf-seams.md`, `ellesmereui-seams.md`, `panel-chrome.md`, `expression-block.md`). What this addon
  actually is.
- **`docs/testing.md`** — how to verify: the headless harness, lint, and the green commit gate. It
  also records the exact stand-down accessor and the test factory names later work must use.
- Topic detail in `docs/` as needed (`scope.md`, `module-map.md`, `schema.md`, `settings-panel.md`,
  `data-flow.md`, `common-tasks.md`, `smoke-tests.md`, …), registered in `docs/ARCHITECTURE.md` ->
  `## Documentation map`.
- **`DEPENDENCIES.md`** — the toolchain contract: what to install to build, run, test or release.
- The M+ v0.1 plan and spec live in `docs/superpowers/`.

Green gate before every commit: `lua tests/run.lua` and
`~/.claude/dev-copilot/bin/ka0s-bounded luacheck .` (0/0; the kit bounds the suite on load, and
`luacheck` loads no kit, so it runs through the bounded runner, testing-§15). Never edit `libs/` or
`tests/_kit/` (vendored; re-vendor instead). Never auto-stage/commit/push and never bump the version
without an explicit instruction.

Bundles [LibKa0s](https://github.com/tusharsaxena/LibKa0s) v1.130.0 (MIT).
LibKa0s icons: chevron-down, chevron-up, clear, close, confirm, copy, eye, info, move, reset, settings, volume-high.
