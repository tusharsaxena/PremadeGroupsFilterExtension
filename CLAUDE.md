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

The newest compliance snapshot is the last folder under `docs/audits/`, and each earlier folder is
frozen as it was written. The other records are kept the same way, one dated folder per run:
`docs/revendor/` for every LibKa0s re-vendor (the version vendored now is the provenance line at the
end of this file), `docs/automated-tests/` for the recorded test runs (`RESULTS.md` lists them) and
`docs/pre-release-checklist/` for the release checks.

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

Bundles [LibKa0s](https://github.com/tusharsaxena/LibKa0s) v1.151.1 (MIT).
LibKa0s icons: chevron-down, chevron-up, clear, close, confirm, copy, expand, eye, info, minimise, move, reset, settings, volume-high.
LibKa0s forever: no.
