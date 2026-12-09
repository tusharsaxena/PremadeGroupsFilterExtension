# Notes: gap-triage consumer items and the standards refresh (2026-12-09)

Written 2026-12-09 by the LG consumer pass of the 2026-12-09 addon polish (Ka0sAddonsCommonTasks
`docs/2026-12-09-ADDON_POLISH/GAPS.md`), on `feat/2026-12-09-addon-polish`, after standard v2.129.0
and LibKa0s v1.130.0. Nothing pushed, no GitHub write. The run's own `docs/test-sim/2026-12-09/` and
`docs/settings-rework/2026-12-09/` bundles are complete (every ledger row `done`), so they are frozen
(documentation-§3 from v2.129.0) and this pass records its outcomes here instead.

## Per-item outcome

Every GAPS cluster whose consumer list or member rows name PremadeGroupsFilterExtension, plus the
*Late rows* table.

| Gap | Consumer note for this addon | Outcome |
|---|---|---|
| G-11 | May drop `defaults.testMode` at `settings/Panel.lua:65` (optional) | Done by the re-vendor: B1, `8aec1d6`. The library's Test mode row carries `default = false`; the test pins *Reset all settings* ending test mode. |
| G-18 | TS-1 becomes required; check the collapsed-alone mode word, check TEST-1/TEST-7 cite preview-mode v2.129.0, and revendor the standards reference | Done. TS-1 landed in `536d666` (strip alone, `L.PANEL_TITLE_TEST` leading the collapsed title, `modules/Panel.lua:159`, `:196`). B5, `b30f412`, cites v2.129.0 at `modules/Panel.lua:150` and in TEST-7 (`docs/smoke-tests.md:185-187`). TEST-1 points at TEST-7 for the strip (`docs/smoke-tests.md:138`). The standards refresh is below. |
| G-23 | Pick up kit 73 at the re-vendor; name both stores in the Documentation map's out-of-scope sentence | Done. The kit came in at `9ec0570` (revision 72 -> 73), and the out-of-scope sentence was rewritten in B3, `3868394` (`docs/ARCHITECTURE.md:330-335`). There was no local skipDirs waiver to retire. |
| G-42 | Keep the `withPGFSkinAdvice` wrap, reword the comment to cite skinning-§3, and update the settings-rework D1 follow-up text if it promises a re-vendor swap | Done for the live text in B4, `c219f92` (`settings/Panel.lua:387`, `docs/settings-panel.md:98-99`). The settings-rework bundle still promises that a later re-vendor will swap the wrap for `AppearanceTab{ after }` (`02_PROPOSAL.md:136-137`, `03_PLAN.md:58-59`, `APPROVAL.md:28`). That bundle is frozen, so it is not edited. The promise is superseded: LibKa0s v1.130.0 adds no such field, and skinning-§3's *Host lines under the rows* (v2.129.0) names the wrapped `render` as the route. No swap is owed. |
| G-02 (late row, joined) | Names AbsorbTracker only | Nothing owed. This addon consumes no Sim API and ships no simulator (TS-3, `1b1ba48`). The corrected Sim document arrived as class A in the re-vendor. |
| G-48 (late row) | Names AbsorbTracker; preview-mode's simulator refusal under the unlock-is-preview exception | Nothing owed. There is no simulator and no unlockable display, so neither the refusal nor the exception reaches this addon (TS-3). |

No side-findings row was needed.

## Standards refresh (`/dev-copilot:wow-revendor-standards`, this repo only)

- Standard resolved: **v2.129.0, 2026-12-09**, from the run branch
  (`https://raw.githubusercontent.com/tusharsaxena/WowAddonStandards/feat/2026-12-09-addon-polish`;
  v2.129.0 is not on `master` yet). `STANDARDS.md` plus the 32 section files its Sections list links
  were fetched.
- 3a, the three-place reference: the TOC `## X-Standard:` URL, the bare README badge and the
  `CLAUDE.md` *Standards compliance (read first)* block (with stop-and-flag and the two-way
  classification) all match documentation-§6. No edit. None of them carries a version, and none
  should.
- 3b sweep: `grep -rEn '§[0-9]+\.[0-9]' . --exclude-dir=.git --exclude-dir=libs --exclude-dir=_kit
  --exclude-dir=audits --exclude-dir=reviews --exclude-dir=automated-tests` gives 3 hits, all inside
  the frozen `docs/test-sim/2026-12-09/` bundle (`02_COVERAGE.md:53`, `:160`, `03_FIX_LIST.md:121`).
  They cite that bundle's own `01_INVENTORY.md` sections, not the standard, and are left as they are.
  A range check of every `filename-§N` outside the frozen stores against the fetched heading counts
  found no out-of-range or malformed citation. The only hit was `performance-§N` in
  `docs/superpowers/plans/2026-10-10-audit-review-fixes.md:789`, a placeholder in grep advice, not a
  citation. No code or config hit.
- 3c: the root set is `README.md`, `CLAUDE.md`, `DEPENDENCIES.md` and `LICENSE`. The `docs/` canonical
  trio, the four verification-and-record docs this addon owes under its performance-§12 exemption and
  the six Tier 1 docs are all present. Nothing is missing and no retired name was found.
- 3d: Clients is `retail` (from `roster_clients.py`), so the addon carries `docs/midnight-quirks.md`
  only. The vendored block was already byte-identical to v2.129.0's `client-quirks`, so the refresh
  moves only its stamp, v2.127.0 -> v2.129.0. The own section is empty and nothing was pruned.
- 3e: there is no `docs/agent-context.md`.
- 3f: the gate statements in `docs/testing.md` (`:84-93`) and `docs/automated-tests/README.md` (*What
  gates, and what only records*) already name the commit and release checkpoints. No edit. The
  `docs/automated-tests/RESULTS.md` lead-in is written by the runner, so this sweep does not touch it.
- 3g: `.gitattributes` is byte-identical to line-endings-§5's client body. Worktree stragglers: 0, from
  the line-endings-§7 check command. No renormalization was run.
