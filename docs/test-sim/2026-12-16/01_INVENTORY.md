# 01 Inventory: PremadeGroupsFilterExtension test mode and sim data, 2026-12-16

Run: `/dev-copilot:wow-test-sim-mode-data` (dev-copilot 2.31.2), Phase 1 and Phase 2a, on branch
`feat/2026-12-16-pre-release` at `3a4be1b` (the merge of `feat/2026-12-16-owner-feedback-r9`), tree
clean at start. Item TS2-0 of the pre-release run.

**Focus area:** everything the next release carries, which is everything on `master` since the tag
`2.0.0-release` (`git log 2.0.0-release..HEAD`). The inventory still covers the whole addon. For the
surfaces nothing has touched since then, the rows of `docs/test-sim/2026-12-09/` and
`docs/test-sim/2026-12-14/` stand as those bundles left them after their fixes.

## What the release adds (player-visible)

Read from `git log 2.0.0-release..HEAD` and the diffs of the feature commits:

| Change | Commits | Test/sim record before this bundle |
|---|---|---|
| **Leader blocklist** (menu entry, Blocked Leaders page, `/pgfe block\|unblock\|blocklist`, the tooltip line) | `2d3bba8` (PGFE-3) | Re-looked in `docs/test-sim/2026-12-14/`; TS-1 to TS-4, TS-7, TS-8 landed (`7ac931f`, `141dbc2`, `af3e0c9`, `0f6142a`, `ad372f7`, `0b8a844`) |
| **Presets save PGF's own Dungeons settings** | `7a71217` (PGFE-27) | Same bundle, TS-5 (`823813d`) |
| **EllesmereUI checkbox accent** | `486bc1b` (PGFE-28), `131550f` | Same bundle, TS-6 (`a7b7fe6`) |
| **The Blocked Leaders page previews the tooltip line** | `7ac931f` (TS-1 of 2026-12-14) | It is itself the preview; BLOCK-8 |
| **Clear's tooltip says the dungeon checkboxes go back** (LibKa0s#135, PGFE-RM-1) | `1d53835` (RV-PGFE) | Not in a test-sim bundle. `K:test_apply:413`, `M:APPLY-32` |
| **Test mode never shows the player's name or realm** (LibKa0s#138) | `1d53835` (RV-PGFE) | Not in a test-sim bundle. `K:test_testmode:560` (under `T.guardRealName`), `M:TEST-8` |
| **The panel keeps its own chevron** (minimize rollout, ruling D1 B) | `e271c12` (MIN-PGFE) | Recorded in `docs/ARCHITECTURE.md`'s deviations; TEST-7's folded word unchanged |
| **The window fade** (LibKa0s#98): General → *Window* tab (three rows), the filter panel shown and hidden through the library's fader, docked and alone in the test mode, the stand-down fading it out | `2889f4c` (FF-2), `6053c0d` (FF-1) | **Not yet re-looked.** `tests/test_fade.lua` (10 cases), `M:FADE-1` to `M:FADE-9` |
| **No `W.Fold` mode word to replace** (the panel's folded word stays its own) | `0fbedba` (FF-3, empty commit) | Not yet re-looked |
| **Library windows** (debug console fold, LibKa0s v1.133.0; the library's windows fading, v1.134.0; a locked grip hidden, v1.135.0) | `99e1f84`, `6053c0d`, `550953d` | Library-owned. The addon builds no resizable window and uses no `W.Fold` or `W.Footer` (`docs/revendor/2026-12-16-v1.135.0/01_DELTA.md`) |

So the new material for this re-look is the **window fade** as it meets the test mode (FF-2), plus a
check that the two RV-PGFE changes and FF-3 are recorded. The batch features of 2026-12-13 were
re-looked two days ago, and nothing in them has changed since (`git log 0b8a844..HEAD -- modules/
settings/ core/` touches only the fade).

## Inputs

- **Standard:** Ka0s WoW Addon Standard **v2.134.0 (2026-12-16)**, read from the sibling
  `../WowAddonStandards` checkout, which was clean on `master` with HEAD `4d318fe` equal to
  `git ls-remote origin master`. The section files were found by following `standards/STANDARDS.md`'s
  Sections list. preview-mode was read whole; standalone-windows' *Fading in and out* was read whole,
  as was anti-patterns #134 and #135. options-ui, launcher, slash-commands, skinning, frame-layering,
  compat, clients, client-quirks, forever-quirks, events-frames-taint, localization, savedvariables,
  library-stack, testing, automated-tests, documentation and anti-patterns were read for the rules
  this bundle cites.
- **Library:** the `CLAUDE.md` provenance line names `LibKa0s v1.135.0`. The addon does not use the
  Sim major: no file outside `libs/` names `LibKa0s-Sim-1.0`, `NewSeam`, `RunVerb`, `Sim.Sample` or
  `SampleCrowd` (the discovery grep below). So the Sim document's host contract H1-H10 and the
  descriptor table bind nothing here. The fader is `libs/LibKa0s/WidgetsFade.lua` (WidgetsFade
  minor 1); its header (lines 20-40) and `FADER:Show` / `FADER:Hide` were read for TS-1 to TS-4.
- **Clients:** `roster_clients.py PremadeGroupsFilterExtension` answers `retail`. One client column.
- **Deviations:** `docs/ARCHITECTURE.md` → `## Documented deviations`. The rows that touch the test
  mode are unchanged: the panel is reparented to UIParent in the session-only test mode; it has no
  close mark; it keeps its own collapse chevron (MIN-PGFE, ruling D1 B). None is new since
  2026-12-14 apart from what FF-3 recorded.
- **Earlier records:**
  - `docs/test-sim/2026-12-09/` (TS-1 to TS-3 done) and `docs/test-sim/2026-12-14/` (TS-1 to TS-8
    done, ledger in its `04_PLAN.md`; TS-9 to TS-11 deferred).
  - The newest release record, `docs/automated-tests/20261210-234040/ANALYSIS.md`, answers
    `## Preview and simulation data` **Refreshed**, citing 2026-12-09. Everything above came after it.

## 1.1 What the addon draws (rows this bundle adds)

### The window fade, as it meets the test mode (`core/WidgetsSetup.lua`, `modules/Panel.lua`)

| # | Feature or state | Source |
|---|---|---|
| F1 | General → *Window*: *Fade windows and displays*, *Fade-in duration (s)*, *Fade-out duration (s)*; sliders dim while the box is off | `settings/Panel.lua:152-165`; `defaults/Profile.lua` (`window`) |
| F2 | The config read live from the active profile (a write or a profile switch needs nothing more) | `core/PGFE.lua` `OnInitialize` → `NS.RegisterFade` |
| F3 | The docked panel fades in and out with PGF's dialog | `modules/Panel.lua` `Panel.UpdateVisibility` → `NS.FadeSetShown` |
| F4 | A show during the docked panel's fade-out reverses it | the fader (`FADER:Show`) |
| F5 | 0 s, or the switch off: instant | `WidgetsFade.lua` `FADER:Show` / `FADER:Hide` (`quick`) |
| F6 | **The panel alone** (test mode): fades in with its strip; fades out where it stands; docks once hidden (`OnHide`) | `modules/Panel.lua:442-447`, `:594-596` |
| F7 | A double toggle of the test mode mid-fade keeps the panel up, alone | `Panel.UpdateVisibility` (`if want then transition`) |
| F8 | The stand-down fades an alone panel out and docks it | `modules/Panel.lua` `NS.STAND_DOWN` entry |
| F9 | **Combat start ends the test mode**: the panel fades out, alone, in combat, then docks from `OnHide`. The fader's own combat watch is not armed at rest, so the fade-out the addon starts after the pull runs its full length | `modules/Panel.lua:519-529` (`endOnCombat`); `WidgetsFade.lua:31-34`, `:185-199` |
| F10 | **The skin picker's preview** (`/pgfe skin`, its eye, the first-run picker after *Reset all settings*): the panel fades in alone under the picker, and every close fades it out and docks it | `core/SkinSetup.lua` (`spec.preview` → `state.testMode`) |
| F11 | **Test mode on, PGF's dialog opens and closes:** the panel docks while shown, and goes alone again when the dialog closes. Both are re-parents of a frame that stays shown, not shows, so no fade runs and the alpha stays 1. With UIParent hidden (Alt-Z) the `OnHide` guard keeps an alone panel from docking while the test mode wants it | `Panel.UpdateVisibility`, `transition`; `modules/Panel.lua:442-447` |
| F12 | **The collapsed panel alone fades as one unit**, its title reading *Test mode: …* through the fade | `modules/Panel.lua:202-215` (`syncTestMarker`), F6 |
| F13 | The library's windows (debug console, its copy window, the skin picker) follow the addon's config | `NS.RegisterFade`; standalone-windows, *Fading in and out* |
| F14 | The rows, boxes and the test strip inside the panel never fade on their own | `modules/Panel.lua:22-30` (header) |

### The other changes since 2.0.0-release

| # | Feature or state | Source |
|---|---|---|
| C1 | Clear's tooltip (docked): the block removed, the dungeon checkboxes put back as before Apply | `locales/enUS.lua:238` (`L.CLEAR_TOOLTIP`) |
| C2 | Nothing the test mode draws names the player's character or realm | LibKa0s#138; `tests/test_testmode.lua:560` |
| C3 | The collapsed panel alone keeps its own *Test mode:* title word, since no `W.Fold` carries the library's | `modules/Panel.lua:202-215`; `docs/panel-chrome.md:99-101` |

### Event-driven features (new since 2026-12-14)

- **E11.** *I open the Group Finder on Dungeons, and the panel fades in under PGF's window; I switch
  category or close it, and the panel fades out.* (The dialog hook → `Panel.UpdateVisibility` →
  `NS.FadeSetShown`.) This is the existing "PGF's dialog docks and undocks the panel" event with a
  fade on it.
- **E12.** *I pull a mob with the test mode on, and the panel fades away.* (`PLAYER_REGEN_DISABLED` →
  `endOnCombat`.) The existing "Combat ends the test mode" event with a fade on it.

## 1.2 Inventory of test and sim data (whole addon)

Discovery over tracked files outside `libs/`, `Libs/`, `tests/_kit/` and `docs/`:

- **The name pattern** lists `media/screenshots/showcase.json` and its renders (showcase data, not
  drawn by the addon), `tests/test_sample_names.lua`, `tests/test_testmode.lua` and
  `tests/wow_mock.lua`, as on 2026-12-14.
- **The switch-and-builder grep** hits the test-mode wiring in `core/LauncherSetup.lua`,
  `core/SkinSetup.lua`, `core/WidgetsSetup.lua`, `modules/Panel.lua`, `settings/Panel.lua`,
  `settings/Schema.lua` and `settings/Slash.lua`, and in the suites `tests/test_disabled.lua`,
  `tests/test_fade.lua` (new), `tests/test_presets.lua`, `tests/test_settings_layout.lua`,
  `tests/test_setup.lua` and `tests/test_testmode.lua`. The only person-shaped literals are in
  `tests/test_blocklist.lua`, on the convention since TS-7 of 2026-12-14.
- **Not found:** no `Mock*` data file, no builder, no `SAMPLE` or `PLACEHOLDER` table, no sample data
  set, no Sim use. **No commit since 2.0.0-release added test or sim data** apart from the Blocked
  Leaders preview line (TS-1 of 2026-12-14).

### A. Test mode

- **Switch.** The schema session row `state.testMode`, whose set is `Panel.SetTestMode`
  (`modules/Panel.lua:559-571`). It is reached by `/pgfe test [on|off]`, the Master controls box, the
  launcher pair and the skin picker's `spec.preview`. Unchanged.
- **What ends it.** Its own switch, combat start, *Reset all settings*, the stand-down, a reload, and
  the strip's right-click *End test mode*. Unchanged.
- **Surface.** The filter panel alone, centered, at the docked width and the dialog's effective scale,
  with the amber `TestStrip` under its title band and, collapsed, the mode word in its title.
  **New since 2.0.0-release:** every show and hide of it goes through `NS.FadeSetShown`, so the panel
  fades in when the mode puts it up and fades out, where it stands, when the mode lets it go; it docks
  once hidden (F6). `Panel.IsShown` reads the logical state.
- **Data set.** **None.** The mode draws the player's live options, presets and readout through
  `Panel.Refresh` (R7-PG). The fade adds no data.
- **State words:** `on` and `off` only.

### B. Unlock preview

**None.** The panel is not movable (ratified row).

### C. Simulator

**None** (preview-mode's simulator is a MAY). `docs/testing.md` → *Test mode and simulator* lists the
event-driven features with no step and why. E11 and E12 ride rows already there ("PGF's dialog docks
and undocks the panel", "Combat ends the test mode"), but neither row nor the paragraph above them
says the panel now fades (TS-5).

### D. One-shot previews and showcases

- The Region tags preview line (`settings/Panel.lua`, TS-2 of 2026-12-09).
- The Blocked Leaders page's tooltip-line preview (`settings/Blocklist.lua`, TS-1 of 2026-12-14).
- The skin picker's preview is the test mode (F10).
- The Window tab has no preview of its own: the panel and the library's windows are the preview, and
  FADE-1 to FADE-9 walk them.

### E. Sample people

**None in shipped code**, guarded by `tests/test_sample_names.lua`. Nothing in the fade names a
person. `tests/test_blocklist.lua`'s fixtures follow the convention (TS-7 of 2026-12-14).

### F. Suites (changed features)

- **`tests/test_fade.lua`, 10 cases** (`:45` to `:219`): the Window tab's rows and place (`:45`,
  `:66`), the config read live (`:82`), the docked panel through the fader at rest alpha (`:99`),
  docked fades with the profile's durations (`:109`), a reversal (`:137`), 0 s and the switch off
  (`:154`), the test mode's panel fading in alone and out where it stood, docking once hidden
  (`:174`), a double toggle mid-fade (`:199`) and the stand-down (`:219`, instant).
  - **Not covered under a live fade:** combat start ending the mode (F9; `test_testmode:426` runs it
    with the kit's instant fades only); the skin picker's preview (F10; `test_testmode:491` to
    `:543` are instant); the dialog opening and closing while the mode is on, and the Alt-Z `OnHide`
    guard (F11); the collapsed panel alone (F12).
  - Each is a path a fade could break that an instant fade cannot show: a fade-out started after the
    pull, a picker close that docks before the fade ends, an `OnHide` that docks a panel the mode still
    wants, an alpha left below 1 after a re-parent.
- **`tests/test_apply.lua:413`**: the Clear tooltip's wording (C1).
- **`tests/test_testmode.lua:560`**: the whole test mode under `T.guardRealName` (C2).
- **`tests/test_testmode.lua`**: the folded word cases (C3), unchanged.

### G. Smoke rows (changed features)

| ID | What | Result |
|---|---|---|
| FADE-1 to FADE-9 | The Window tab; the docked panel; a reversal; the panel alone fading where it stands; a double test-mode toggle; 0 s; the switch off; the library's windows; the stand-down and profiles | pass (owner-marked 2026-12-16) |
| TEST-4 | Combat and the off switch | Passed (owner, 2026-11-04), **before the fade** |
| TEST-6 | Reset all settings, the first-run picker previewing on the panel alone | blank |
| TEST-7 | The strip and the folded word | pass (owner-marked 2026-12-10), **before the fade** |
| TEST-8 | No real name or realm in test mode | pass (owner-marked 2026-12-16) |
| APPLY-32 | Clear's tooltip | pass (owner-marked 2026-12-16) |

**Rows the fade lacks:** no row pulls a mob with the test mode on and the fade at a visible length,
none opens the skin picker with the fade on, none opens and closes the Group Finder while the mode is
on with the fade on, and none collapses the panel alone with the fade on. TEST-4 and TEST-7 predate the
fade and are signed off, so they are not amended (a changed step would clear their Results).

### H. Docs

- `README.md:73-74`: the panel and the debug console fade; Settings → General → *Window*.
- `docs/settings-panel.md:79-80`, `docs/schema.md`, `docs/module-map.md`, `docs/panel-chrome.md`:
  the Window tab and the routed panel (FF-2).
- `docs/testing.md:60-67`: the `test_fade` suite row.
- `docs/testing.md` → *Test mode and simulator*: the paragraph and the why-no-step table say nothing
  of the fade (TS-5).
- `docs/smoke-tests.md` → *Window fade*: FADE-1 to FADE-9.

## 1.4 The client split

Clients are `retail`, so there is one column. The fade is the library's on both clients, but the addon
ships on Retail only. **Currency:** nothing in the test mode or the fade names game content, so there
is no id to check.

## 1.5 Secret values and combat

- **The test mode cannot show a combat state.** It is refused in combat and ended at combat start,
  unchanged.
- **The fade in combat.** The panel is not protected, so the fader fades it out in combat as out of
  it (standalone-windows, *Fading in and out*, the secure bullet, binds only a secure or protected
  frame). The fader finishes at once any fade-out **already running** when combat starts
  (`WidgetsFade.lua:31-34`), but its combat watch is registered only while a fade runs (`arm`,
  `:185-199`). At rest it is not, so the fade-out that `endOnCombat` starts after the pull runs its
  whole length in combat, then hides the panel, whose `OnHide` docks it. Nothing there is secret, and
  the re-parent touches no protected frame. **No case runs that path with fades live** (F9, TS-1).
- **Secret values.** None on the fade's paths: alpha, durations and booleans only.
- **Restriction model.** None. Nothing is sent.

## 1.7 Baseline

Run on 2026-12-16 at `3a4be1b` through `~/.claude/dev-copilot/bin/ka0s-bounded`, with output to the
session scratchpad:

| Gate | Result |
|---|---|
| `luacheck .` | **0 warnings / 0 errors** in 83 files |
| `lua tests/run.lua` (Retail) | **691 passed, 0 failed, 1 skipped** (692). The skip is the kit's diagnostics-contract opt-out case, as before |

The addon is Retail only, so there is no Forever run. The baseline is **green**.
