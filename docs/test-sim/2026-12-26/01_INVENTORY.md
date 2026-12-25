# 01 Inventory: PremadeGroupsFilterExtension test mode and sim data, 2026-12-26

Phase 1 of `/dev-copilot:wow-test-sim-mode-data` (dev-copilot 2.37.0, the installed plugin), run on branch
`feat/2026-12-26-release` at `105390a`, read-only on addon code. The owner asked on 2026-12-26 to
"regenerate test/sim mode data for all addons in the roster" ahead of a release of every addon.

**Scope.** What changed since the last deep re-look (`docs/test-sim/2026-12-16/`, executed 2026-12-17 as
TS2-1 to TS2-5) and the 2.1.0 release answer (`docs/automated-tests/20261217-222606/ANALYSIS.md`,
**Refreshed**): every commit from `bce05ea` (2026-12-17) to `HEAD` touching `core/`, `modules/`,
`settings/`, `defaults/` or `locales/`, plus what earlier bundles left open. The whole-addon inventory is
carried by reference from the 2026-12-09, 2026-12-14 and 2026-12-16 bundles and re-checked for fidelity.

## Inputs

| Input | Value |
|---|---|
| Standard | **v2.142.0** (2026-12-26). The sibling `../WowAddonStandards` checkout is clean and its HEAD (`10ff37b`) equals `git ls-remote origin master`, so it stood in for the fetch. Section files found through the Sections list. Read whole: preview-mode, whose only change since v2.134.0 is the Search Master rename (`b72fee3`). |
| Vendored LibKa0s | **v1.142.0**. `libs/LibKa0s/Sim.lua` minor 9; Sim document at the tag `docs/api/Sim/version-9.3.13.8-docs.md`. No simulator, so H1 to H10 bind nothing; *Sample characters* read for the one library person the test mode could show (none: TEST-8). |
| Clients | `retail` (`scripts/roster_clients.py PremadeGroupsFilterExtension`). TOC `## Interface: 120107`, unchanged since `acbbcb1` (2026-12-10). |
| Documented deviations | No row added or changed that bears on the test mode (the `docs/ARCHITECTURE.md` diff since 2026-12-17 is module-map prose: the Blocked Leaders virtual list, the timing section). |
| Last release answer | `docs/automated-tests/20261217-222606/ANALYSIS.md`: **Refreshed** (2.1.0). |
| Last deep re-look | `docs/test-sim/2026-12-16/`: TS-1 to TS-5 landed (the fade's test-mode paths, FADE-10, owner-marked pass 2026-12-17). **TS-6, TS-7, TS-8 Deferred**, carried below. |

## What changed since 2026-12-17

| Commit(s) | Change | Touches the test mode? | Covered by |
|---|---|---|---|
| `65212de` WT-PGFE | the attached panel's title, and so the panel alone in test mode, reads `NS.BRAND_SHORT` (*Premade Groups Filter Extension*, no "Ka0s"); collapsed alone it reads *Test mode: Premade Groups Filter Extension* (`locales/enUS.lua:12-15,130`) | **yes: the title the test mode draws, expanded and collapsed** | `tests/test_window_titles.lua:9-22`, `tests/test_setup.lua:285`, `tests/test_testmode.lua:384-399` (read `L.PANEL_TITLE`, so they follow); DIAG-6 (docked only); TEST-7 updated. **TEST-1, TEST-5 and FADE-10 step 4 still name the old title** (02, F-W1) |
| `c6b4cfe` MEASURE | `[TIMING]` lines: panel open, show, fold, and `panel test mode` (`modules/Panel.lua:236-260,588`) | debug output on the test-mode start | `tests/test_diagnostics.lua` (the `panel test mode` timer), DIAG-7 |
| `398f5fc` VIRT, `0e85d15` CACHE, `452bb48` | Blocked Leaders page through `VirtualList`; `Blocklist.Entries` kept sorted until it changes; `IsBlocked` takes `IsEmpty`'s fast path | no: a settings page and the result filter; the test mode draws the panel only | the Blocklist suites, PANEL/BLOCK smoke rows |
| `dd0df31` STEP, `3014092` #154 | long reports fill the debug console in steps; diagnostics queued behind a filling report | no | DIAG-8 |
| `7d65bf2` PRR2-DOC | `NS.FadeShow` and `NS.FadeIsFading` wrappers dropped (unused) | the panel's fade calls `NS.FadeSetShown` / `NS.FadeHide`, unchanged | `tests/test_fade.lua` (green) |
| re-vendors v1.137.0 to v1.142.0, SD-FIN-10, README, REL | library and docs | no addon test-mode surface | revendor bundles |

## 1.1 What the addon draws

Unchanged surface list (`docs/test-sim/2026-12-09/01_INVENTORY.md` §1.1, the 2026-12-14 blocklist,
preset and accent rows, the 2026-12-16 fade rows F1 to F14). The test mode is the attached panel shown
alone, drawing the player's live filters (R7-PG); it has no placeholder data set by ruling. New or
changed rows:

| # | Feature or state | What the player sees | Source |
|---|---|---|---|
| W1 | The panel alone, expanded: its title | *Premade Groups Filter Extension*, plain, the amber strip under the band | `locales/enUS.lua:130`, `modules/Panel.lua` `syncTestMarker` |
| W2 | The panel alone, collapsed: its title marker | *Test mode: Premade Groups Filter Extension* (`L.PANEL_TITLE_TEST:format(L.PANEL_TITLE)`) | `modules/Panel.lua:202-215` |
| W3 | `[TIMING] panel test mode` | one line in `/pgfe debug` at the mode's start | `modules/Panel.lua:588` |

**Event-driven features (new):** none.

**Fidelity re-check.** The test mode still writes and reads `state.testMode` through the schema row
(`modules/Panel.lua:533-600`), drives the same `Panel.UpdateVisibility` (`:602-633`), and its strip's
`onEnd` still sets the row off (`:196`). The picker's `spec.preview` still writes the mode. No option the
mode or its suites set was removed. The two fade helpers dropped in `7d65bf2` were not on its path.

## 1.2 Inventory of test and sim data

Both discovery commands from the spec were run over tracked files outside `libs/`, `tests/_kit/` and
`docs/`. Hits are those of 2026-12-16; nothing new.

- **A. Test mode.** `/pgfe test` (`on`/`off`), the Master-controls *Test mode* box, the launcher's *Test
  mode* entry, the skin picker's preview: one handler (`state.testMode`, `Panel.SetTestMode`). Ended by
  its switch, combat start (`endOnCombat`), the stand-down and *Reset all settings*. Session-only. Data
  set: none (the live panel, R7-PG). State words: `on`, `off`.
- **B. The unlock preview.** None: the panel is not lockable.
- **C. The simulator.** None (TS-8 Deferred).
- **D. One-shot previews.** The skin picker's preview (the test mode).
- **E. People.** None drawn: the panel shows filters, never a character (TEST-8, LibKa0s#138).
- **F. Suites.** `tests/test_testmode.lua` (the mode, its marker, title and strip), `tests/test_fade.lua`
  (the fade paths, 2026-12-16 TS-1 to TS-4), `tests/test_window_titles.lua` (new: the bare name),
  `tests/test_setup.lua:285`. Each title assertion reads `L.PANEL_TITLE`, so each goes red if the panel
  draws another string.
- **G. Smoke rows.** TEST-1 to TEST-9, FADE-10: signed. DIAG-6 (WT-PGFE, docked title and console):
  pass (owner-marked 2026-12-19). DIAG-7 (timing): owner reported pass (2026-12-25).
- **H. Docs.** `docs/testing.md` *Test mode and simulator*, `docs/scope.md`, `docs/slash-dispatch.md`:
  none spells the panel's title, so none is stale.

## 1.4 The client split

Retail only. One column per source.

**Currency.** The test mode names no game content of its own: it draws the player's live filters, and
the dungeon list it shows comes from the client at run time. The Interface number is the one the
2026-12-16 re-look graded.

## 1.5 Secret values and combat

Unchanged since 2026-12-16: the mode refuses combat and ends at the pull (TS-1 of 2026-12-16, pinned live).
No new combat read. The leader-name `IsConcatSafe` path stays `K` (TS-7 Deferred).

## 1.7 The baseline

Run once on `105390a`, output to the session scratchpad:

| Gate | Result |
|---|---|
| `ka0s-bounded luacheck .` | 0 warnings / 0 errors in 84 files |
| `ka0s-bounded lua tests/run.lua` (Retail, the only client) | 709 passed, 0 failed, 1 skipped (710) |

Green.
