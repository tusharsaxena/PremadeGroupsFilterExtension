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

The newest compliance snapshot is `docs/audits/2026-12-30/` (standard v2.153.1; six Low findings,
PGE-53 to PGE-58). The one before it is `docs/audits/2026-12-08/` (standard v2.127.0), with the review
bundle `docs/reviews/2026-12-08/`; their findings were fixed in the `PGE-` commits merged from
`feat/2026-12-08-collection-sweep`. Since then the addon was refreshed to standard v2.129.0 and
re-vendored to LibKa0s v1.130.0 (`docs/revendor/2026-12-09-v1.130.0/`), then v1.130.1
(`docs/revendor/2026-12-10-v1.130.1/`), v1.131.0 (`docs/revendor/2026-12-10-v1.131.0/`) and the
v1.131.1 hotfix (commit `RV-1311`, back-filled by `docs/revendor/2026-12-13-v1.131.1-v1.131.1/`), then
v1.132.0 (`docs/revendor/2026-12-13-v1.132.0/`), v1.133.0 (`docs/revendor/2026-12-14-v1.133.0/`), v1.134.0
(`docs/revendor/2026-12-15-v1.134.0/`, with the standard refreshed to v2.133.0) and v1.135.0
(`docs/revendor/2026-12-16-v1.135.0/`, with the standard refreshed to v2.134.0) and v1.137.0
(`docs/revendor/2026-12-20-v1.137.0/`, with the standard refreshed to v2.136.0) and v1.138.0
(`docs/revendor/2026-12-22-v1.138.0/`, with the standard refreshed to v2.137.0) and v1.139.0
(`docs/revendor/2026-12-22-v1.139.0/`) and the v1.139.1 fix (`docs/revendor/2026-12-22-v1.139.1/`), then v1.140.0, v1.140.1 and v1.141.0
(`docs/revendor/2026-12-24-v1.141.0/`, with the standard refreshed to v2.138.0), then v1.142.0
(`docs/revendor/2026-12-25-v1.142.0/`), with the standard reference later moved to v2.139.0 and then
v2.140.1 (the vendored quirks catalogs), and the
settings-rework and test and sim mode passes ran
(`docs/settings-rework/2026-12-09/`, `docs/test-sim/2026-12-09/`), and the test and sim re-look of
the 2026-12-13 batch features (`docs/test-sim/2026-12-14/`) and the pre-release re-look with the fade live
(`docs/test-sim/2026-12-16/`). The
newest automated-test record is `docs/automated-tests/20261226-134107/`, the green release run for
2.2.0.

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

The filter panel shows and hides only through the library's fader (`NS.FadeSetShown`,
`core/WidgetsSetup.lua`; LibKa0s#98): a plain `Show` during a fade-out is invisible to it, and the
fade-out still ends in a real `Hide`. Its fade settings are the General > Window tab's `window.*`.

Green gate before every commit: `lua tests/run.lua`, the same with `--jobs auto` (every suite
stands on its own; `docs/testing.md`, *Suite order and `--jobs`*) and
`~/.claude/dev-copilot/bin/ka0s-bounded luacheck .` (0/0; the kit bounds the suite on load, and
`luacheck` loads no kit, so it runs through the bounded runner, testing-§15). Never edit `libs/` or
`tests/_kit/` (vendored; re-vendor instead). Never auto-stage/commit/push and never bump the version
without an explicit instruction.

Bundles [LibKa0s](https://github.com/tusharsaxena/LibKa0s) v1.150.0 (MIT).
LibKa0s icons: chevron-down, chevron-up, clear, close, confirm, copy, expand, eye, info, minimise, move, reset, settings, volume-high.
LibKa0s forever: no.
