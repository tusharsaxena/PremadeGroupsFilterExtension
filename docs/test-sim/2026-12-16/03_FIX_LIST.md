# 03 Fix list: PremadeGroupsFilterExtension test mode and sim data, 2026-12-16

Ranked P1 first. The cells each row closes are in `02_COVERAGE.md`. Every row applies to Retail, the
only client. **Nothing here has been edited.** Phase 2b runs from the approval below.

## Owner approval

The owner's instruction, in the session that runs the pre-release pass (Ka0sAddonsCommonTasks
`feat/2026-12-16-pre-release`, 2026-12-16):

> "update test/sim mode data (we'll be releasing changes soon) for all addons that support it"

The run lead applied it as follows:

- **APPROVED:** every P1 row, and every P2 or P3 row that closes a gap on a feature changed since
  `2.0.0-release`. Here that is the window fade as it meets the test mode (FF-2), the only change of
  the release that no earlier bundle re-looked.
- **DEFERRED:** rows about older, unchanged features, left for the owner.
- **Open decisions:** Claude made them (below), and they are recorded here.

| ID | Priority | Feature | Kind | Status |
|---|---|---|---|---|
| TS-1 | P3 | Fade: combat start ends the test mode | suite-only case, smoke | **APPROVED** |
| TS-2 | P3 | Fade: the skin picker's preview | suite-only case, smoke | **APPROVED** |
| TS-3 | P3 | Fade: the dialog opens and closes while the mode is on; the Alt-Z guard | suite-only case, smoke | **APPROVED** |
| TS-4 | P3 | Fade: the collapsed panel alone | suite-only case, smoke | **APPROVED** |
| TS-5 | P3 | Docs: the test-mode paragraph and two why-no-step rows name the fade | doc | **APPROVED** |
| TS-6 | P3 | Older: held state words (loading, unsupported portal, PGF unsupported, readout overflow) | state | DEFERRED |
| TS-7 | P3 | Older: region tags' protected name stays `K` | — | DEFERRED |
| TS-8 | — | Older: a simulator | scenario | DEFERRED |

**No P1 rows.** No preview or sim surface breaks a MUST: the fade is compliant with standalone-windows'
*Fading in and out* and anti-pattern #134, the marker stays on the panel alone through every fade, and
no data is unfaithful or stale (02, *Standards check*).

**No P2 rows.** Every state the fade adds is drawn by the test mode already, because the test mode is
the panel and the panel now fades. What is missing is the pinning: a case that runs each path with
fades live, and a smoke row that checks it with the fade at a visible length. The four fade rows are
therefore P3 depth, closed by cases and one new smoke row.

**What "update test/sim mode data" means here.** The addon has no placeholder data set by ruling
(R7-PG: the test mode shows the live panel alone) and no simulator (TS-8). The release changed no data
the test mode draws, and added one behavior to the panel it draws: the fade. So the update is the
cases and the smoke row that pin the fade's test-mode paths, and the docs that say so.

**One smoke row, FADE-10.** TS-1 to TS-4 share one new row with four steps, under *Window fade*,
Result blank. TEST-2, TEST-4 and TEST-7 are signed off and predate the fade; changing their steps would
clear their Results, so they stay as they are.

## TS-1 (P3): combat start ends the test mode, with the fade live

- **Gap.** F9. `endOnCombat` (`modules/Panel.lua:519-523`) ends the mode on `PLAYER_REGEN_DISABLED`,
  and `Panel.UpdateVisibility` fades the alone panel out. The fader's combat watch is armed only while
  a fade runs (`libs/LibKa0s/WidgetsFade.lua:185-199`), so at rest the fade-out starts **after** the
  pull and runs its whole length in combat. Then the real `Hide` fires `OnHide`, which docks the panel
  under PGF's dialog. The only case (`tests/test_testmode.lua:426`) runs with instant fades. TEST-4 was
  signed before the fade.
- **Fix kind.** A suite-only case and a smoke step.
- **Files.** `tests/test_fade.lua`.
- **Characterization test.** "fade: combat start ends the test mode; the panel fades out alone in
  combat and docks once hidden". With the dialog closed and fades live (`live(W, …)`):
  - `/pgfe test` (the schema row), step to full alpha;
  - `InCombatLockdown` answers true, then `NS.addon.OnTestModeCombat()`;
  - the mode is off, the one `L.TEST_MODE_COMBAT_END` line printed, `W.FadeIsFading(f) == "out"`,
    `f.alone` still true and the parent still UIParent (no dock mid-fade);
    `NS.Panel.IsShown()` false at once (the logical state);
  - step past the fade-out, fire `OnHide`: hidden, docked, parent PGF's dialog, alpha back at 1;
  - `/pgfe test` in combat is refused and starts no fade.

  **`-- red under:`** an `endOnCombat` that docks before the hide (the panel would vanish under PGF's
  hidden dialog instead of fading where it stood), or an `OnHide` that does not dock (left on
  UIParent). Additive: it pins behavior FF-2 built, so it passes at once; the comment names what
  fails it, and Phase 2b mutation-checks it against a dock-before-hide.
- **Test churn.** None.
- **Smoke.** FADE-10, step 1: durations at 1 s, the Group Finder closed, `/pgfe test`, then pull a
  target dummy → "Test mode ended: combat started.", the panel fades out where it stands over about a
  second and is gone; after combat, open the Group Finder on Dungeons → the panel is docked under PGF's
  dialog at full strength. **Fail:** the panel staying up into combat, jumping before it fades, half
  transparent afterwards, or a Lua error.
- **Docs.** `docs/test-cases.md` and the README badge.
- **Clients.** Retail.

## TS-2 (P3): the skin picker's preview, with the fade live

- **Gap.** F10. The picker's `spec.preview` writes `state.testMode` (`core/SkinSetup.lua`), so
  `/pgfe skin` over a hidden panel fades the panel in alone under the picker, and every close of the
  picker fades it out and docks it. The picker cases (`tests/test_testmode.lua:491`, `:508`, `:543`)
  run with instant fades. TEST-6 (the first-run picker after *Reset all settings*) is blank and predates
  the fade; no row opens the picker with the fade on.
- **Fix kind.** A suite-only case and a smoke step.
- **Files.** `tests/test_fade.lua`.
- **Characterization test.** "fade: the skin picker's preview fades the panel in alone, and its close
  fades it out and docks it". With the dialog closed and fades live:
  - `/pgfe skin`: the mode is on, `W.FadeIsFading(f) == "in"`, `f.alone`;
  - step to full alpha; close the picker: the mode is off, fading out, still alone;
  - reopen the picker before the fade-out ends: the fade reverses, the panel stays alone at alpha 1
    (the picker's own double toggle);
  - close it, step past the fade, fire `OnHide`: docked.

  **`-- red under:`** a picker close that writes the mode off and docks at once, or a reopen mid-fade
  that leaves the panel docked under a hidden dialog. Additive.
- **Test churn.** None.
- **Smoke.** FADE-10, step 2: durations at 1 s, the Group Finder closed, `/pgfe skin` → the panel
  fades in alone under the picker, with its strip; click the picker's eye twice quickly → the panel
  turns round and stays; close the picker → the panel fades out where it stands. **Fail:** the panel
  popping in or out, left half transparent, or a Lua error.
- **Docs.** `docs/test-cases.md` and the README badge.
- **Clients.** Retail.

## TS-3 (P3): the dialog opens and closes while the mode is on; the Alt-Z guard

- **Gap.** F11.
  - **Re-parent, not a show.** With the mode on, opening PGF's dialog on Dungeons docks the panel while
    it stays shown, and closing the dialog sends it alone again (`transition` in
    `Panel.UpdateVisibility`). The frame's own shown flag never drops, so `FADER:Show` answers at once
    and no fade runs (`libs/LibKa0s/WidgetsFade.lua`, `FADER:Show`: `if shown(self) then return
    true`). The panel must end at alpha 1, never stuck mid-fade, and alone again.
  - **The Alt-Z guard.** The `OnHide` hook docks an alone panel only when the test mode no longer
    wants it (`modules/Panel.lua:442-447`). UIParent hidden by Alt-Z fires the panel's `OnHide` with the
    mode still on; the guard keeps it alone. No case fires `OnHide` with the mode on.
  - The dock and undock are covered with instant fades only; TEST-2 predates the fade.
- **Fix kind.** A suite-only case and a smoke step.
- **Files.** `tests/test_fade.lua`.
- **Characterization test.** "fade: with the test mode on, PGF's dialog docks the panel and lets it go
  alone again at full alpha, and an OnHide while the mode is on keeps it alone". Fades live:
  - mode on, dialog closed, stepped to full alpha;
  - dialog shown, `UpdateVisibility`: docked, shown, no fade under way, alpha 1;
  - dialog hidden, `UpdateVisibility`: alone, parent UIParent, shown, no fade under way, alpha 1;
  - fire `OnHide` with the mode still on: still alone (the guard);
  - mode off: fades out alone, docks once hidden.

  **`-- red under:`** an `OnHide` hook that docks without asking `Panel.IsTestMode()` (Alt-Z would
  re-parent a panel the mode still wants under PGF's hidden dialog), or a transition that leaves the
  alpha below 1. Additive.
- **Claude's call.** The case pins today's behavior: the panel goes alone **at once**, with no fade-in,
  when the dialog closes. That is a re-parent, not a show, and the standard asks a fade on every show
  and hide the addon makes. Whether the panel should fade in after the Group Finder closes is a polish
  call for the owner (*Side findings*); a change there would only update this case's alpha assertion.
- **Test churn.** None.
- **Smoke.** FADE-10, step 3: durations at 1 s, `/pgfe test`, then open the Group Finder on Dungeons →
  the panel is docked under PGF's dialog at full strength, with no strip; close the Group Finder → the
  panel is alone in the middle of the screen at full strength, with its strip; press Alt-Z twice → the
  panel hides and comes back with the UI, still alone. `/pgfe test` to end it. **Fail:** a panel left
  half transparent, docked under a closed Group Finder, or a Lua error.
- **Docs.** `docs/test-cases.md` and the README badge.
- **Clients.** Retail.

## TS-4 (P3): the collapsed panel alone, with the fade live

- **Gap.** F12. Collapsed alone, the panel's marker is the *Test mode:* word in its title
  (`syncTestMarker`, `modules/Panel.lua:202-215`), not the strip. It fades as one unit like the
  expanded panel, but no case collapses the panel and fades it, and TEST-7 (the folded word) was signed
  before the fade.
- **Fix kind.** A suite-only case and a smoke step.
- **Files.** `tests/test_fade.lua`.
- **Characterization test.** "fade: the collapsed panel alone fades in and out as one unit, its title
  carrying the test-mode word throughout". With `profile.panelCollapsed` true, the dialog closed and
  fades live:
  - mode on: fading in, the title text is `L.PANEL_TITLE_TEST:format(L.PANEL_TITLE)`, the strip
    hidden;
  - mid fade-out (mode off): the title still carries the word (the marker does not drop before the
    frame does) and the strip stays hidden;
  - after `OnHide`: docked; the title is plain once docked.

  **`-- red under:`** a marker sync that drops the word at the start of a fade-out (the collapsed panel
  would fade out unmarked), or a strip shown on the collapsed panel. Additive.
- **Test churn.** None.
- **Smoke.** FADE-10, step 4: durations at 1 s, the Group Finder closed, `/pgfe test`, collapse the
  panel with its chevron, `/pgfe test` twice (off, on) → the collapsed panel fades out and back in, its
  title reading *Test mode: Ka0s Premade Groups Filter Extension* the whole time; expand it and end the
  mode. **Fail:** the word missing at any point of a fade, the strip on the collapsed panel, or a Lua
  error.
- **Docs.** `docs/test-cases.md` and the README badge.
- **Clients.** Retail.

## TS-5 (P3): `docs/testing.md` names the fade

- **Gap.** `docs/testing.md` → *Test mode and simulator* says nothing of the fade. The paragraph lists
  the test mode's headless stand-ins and TEST-1 to TEST-9; it does not say the panel alone fades in
  and out where it stands, or name `tests/test_fade.lua` and FADE-4, FADE-5, FADE-9 and FADE-10. The
  rows "PGF's dialog docks and undocks the panel" and "Combat ends the test mode" (E11, E12) do not
  mention that a fade now rides them (preview-mode, *Kept current at every release*, *Coverage*).
- **Fix kind.** A doc line.
  - **The paragraph:** one sentence. The panel alone fades in when the mode puts it up and fades out
    where it stands, docking once hidden; the `fade:` cases in `tests/test_fade.lua` and FADE-4,
    FADE-5, FADE-9 and FADE-10 cover it.
  - **The two rows:** each gains its fade stand-in (`fade:` cases, FADE-2/FADE-3 and FADE-10).
- **Files.** `docs/testing.md`.
- **Characterization test.** None; doc only.
- **Smoke.** None.
- **Clients.** Retail.

## Deferred (older, unchanged features, for the owner)

Carried forward from `docs/test-sim/2026-12-14/` with their reasons:

- **TS-6 (P3): held state words for the readout and panel states** (was TS-9 of 2026-12-14; P8
  loading, P10 readout overflow, P13 unsupported portal, P19 PGF unsupported, from 2026-12-09). A state
  word means a fake data path beside the live one, in a mode ruled to show the panel as it is (R7-PG).
  These features predate 2.0.0-release and are unchanged.
- **TS-7 (P3): the region tags' protected name stays `K`** (was TS-10; R5 of 2026-12-09). The stubbed
  `IsConcatSafe` cases are the faithful shape. No work.
- **TS-8: a simulator** (was TS-11). A MAY. The Group Finder's results, menu and tooltip cannot be fed
  through a seam over `NS.Compat` without fabricating `C_LFGList` results, which taints Blizzard's
  frames and hands invented ids to the client. Deferred, with no recommendation to build.

## Not taken as rows (recorded, with reasons)

- **A test-mode case for the Window tab or the library's windows.** F1, F2 and F13 are the settings
  canvas and the library's own windows, covered by `test_fade:45`, `:66`, `:82` and FADE-1, FADE-8,
  FADE-9. The test mode does not draw them.
- **Amending TEST-2, TEST-4, TEST-6 or TEST-7 for the fade.** TEST-2, TEST-4 and TEST-7 are signed;
  a changed step clears a sign-off. TEST-6's Result is blank, but its subject is the reset and the
  picker, not the fade. FADE-10 carries the fade's steps instead.
- **A fade preview.** The panel is its own preview: turning the test mode on shows the fade at the
  configured length.

## Trade-offs

- **One data set against many states.** No data set exists, by ruling (R7-PG), and none is added. The
  fade's states are drawn live by the test mode; the work is pinning them.
- **Overflow without noise.** Not applicable: the fade adds no content.
- **Determinism.** The fade cases step the library's driver by fixed amounts (`W.FadeStep`); nothing
  reads `math.random`.
- **A scenario against a suite case.** No scenario can exist (TS-8), and two of the paths (combat,
  Alt-Z) are ones a simulator would refuse or cannot drive. Cases plus one smoke row.
- **Per-client scenarios.** Not applicable: Retail only.
- **Test churn.** TS-1 to TS-4 add four cases to `tests/test_fade.lua` and change none; `docs/test-cases.md`
  and the README badge are regenerated (692 to 696 cases).

## Side findings (reported, left alone)

- **The panel goes alone without a fade-in when the Group Finder closes during the test mode.** The
  dialog's hide takes the docked panel off screen with it; `Panel.UpdateVisibility` then re-parents the
  still-shown frame to UIParent, and the fader, seeing a shown frame, has nothing to fade (TS-3). The
  panel appears in the middle of the screen at once. It is compliant (a re-parent is not a show), but
  with the fade on, a fade-in there would match the rest of the panel. A polish call for the owner; TS-3
  pins today's behavior so a change shows up as one assertion.
- **The sample-name guard still does not skip `docs/test-sim/`** (carried from 2026-12-14).
  `tests/test_sample_names.lua`'s `SKIP_DIRS` lists the other frozen bundle stores but not this one, so
  a bundle that spells a convention name fails the suite. This bundle avoids the literals. A one-line
  test change, not on a changed feature, so not a row here.
- **Carried from 2026-12-14, unchanged:** the preset note when PGF's dialog was never opened reads *not
  on the Dungeons category*; typed names with an accented capital do not fold case
  (`Blocklist.Key`, `modules/Regions.lua`).

## Upstream items

- **Library:** none. The fader's combat watch (armed only while a fade runs) is documented behavior
  (`WidgetsFade.lua:31-34`): a fade-out started after the pull on an unprotected frame is allowed by
  standalone-windows' *Fading in and out*. Nothing here needs `TestStrip`, `Sim`, the fader or the kit
  changed.
- **Standard:** none.

## Claude's open-decision calls

1. **Priority of the fade rows.** P3, not P2: the test mode already draws every fade state (it is the
   panel), so nothing is invisible to the player; what is missing is pinning.
2. **Scenario names.** None: no simulator (TS-8).
3. **State words.** None new. `/pgfe test` keeps `on` and `off`.
4. **Smoke IDs.** One new row, **FADE-10**, with four steps (TS-1 to TS-4), under *Window fade*,
   Result blank, and the owed-checks note at the end of `docs/smoke-tests.md` gains it. No signed row
   is changed.
5. **Case home.** `tests/test_fade.lua`, beside the other test-mode fade cases (`:174`, `:199`,
   `:219`), using its `docked()` and `live()` helpers.
6. **TS-3's assertion on the re-parent.** Pin today's instant re-parent at alpha 1, and report the
   missing fade-in as a side finding rather than change addon behavior in a test/sim pass.
7. **Order for Phase 2b.** TS-1 to TS-4 (cases, then FADE-10), then TS-5 last so its text names what
   landed.
