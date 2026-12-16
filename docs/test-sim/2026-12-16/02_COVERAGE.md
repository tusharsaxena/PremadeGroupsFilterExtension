# 02 Coverage: PremadeGroupsFilterExtension test mode and sim data, 2026-12-16

Focus: what the release adds since `2.0.0-release` and no earlier bundle re-looked (01, *What the
release adds*). Rows come from `01_INVENTORY.md` 1.1. The blocklist, preset and accent rows (B1-B19,
R1-R8, A1-A6) are `docs/test-sim/2026-12-14/02_COVERAGE.md`'s, closed by that bundle's TS-1 to TS-8,
and are not repeated.

**Columns.** T (the test mode: the panel alone, drawing live data), P (a one-shot preview), K (the
suites), M (the smoke rows). There is no unlock preview and no simulator, so U and S are omitted. One
client column (Retail).

**Marks** as the command defines them. `T (live)` means the test mode draws the row because the mode
itself is the subject. **`K (instant)`** means a case covers the row only with the kit's instant fades
(`LIBKA0S_FADE_MODE = "instant"`), so it shows the end state but not what a fade in flight does; for a
row about the fade that is a weaker shape, like the table-shaped secret of 2026-12-14.

## The window fade

| # | Row | T | P | K | M |
|---|---|---|---|---|---|
| F1 | Window tab: three rows, sliders dim with the box off | n/a¹ | — | `K:test_fade:45`, `:66` | `M:FADE-1` |
| F2 | Config read live; a profile switch | n/a¹ | — | `K:test_fade:82` | `M:FADE-9` |
| F3 | Docked panel fades in and out | n/a² | — | `K:test_fade:99`, `:109` | `M:FADE-2` |
| F4 | Docked reversal | n/a² | — | `K:test_fade:137` | `M:FADE-3` |
| F5 | 0 s, switch off: instant | `T (live)` | — | `K:test_fade:154` | `M:FADE-6`, `M:FADE-7` |
| F6 | Panel alone fades in with its strip, out where it stands, docks once hidden | `T (live)` | — | `K:test_fade:174` | `M:FADE-4` |
| F7 | Double toggle of the test mode mid-fade | `T (live)` | — | `K:test_fade:199` | `M:FADE-5` |
| F8 | Stand-down fades it out and docks it | `T (live)` | — | `K:test_fade:219` (instant) | `M:FADE-9` |
| F9 | **Combat start ends the mode: fade-out in combat, dock once hidden** | `T (live)`³ | — | **`K (instant)`**: `test_testmode:426` | **—** (TEST-4 predates the fade) |
| F10 | **Skin picker's preview: fade in under the picker, every close fades out and docks** | `T (live)` | — | **`K (instant)`**: `test_testmode:491`, `:508`, `:543` | **—** (no row with the fade on; TEST-6 blank) |
| F11 | **Mode on, dialog opens and closes: re-parent at alpha 1, no stuck fade; Alt-Z keeps it alone** | `T (live)` | — | **`K (instant)`** for the dock and undock; **—** for the Alt-Z `OnHide` guard | **—** (TEST-2 predates the fade) |
| F12 | **Collapsed panel alone fades as one unit, title word through the fade** | `T (live)` | — | **—** (the folded-word cases are instant and never fade) | **—** (TEST-7 predates the fade) |
| F13 | Library windows follow the addon's config | n/a¹ | — | `K:test_fade:82` (config) | `M:FADE-8` |
| F14 | Rows, boxes and the strip never fade on their own | `T (live)` | — | `K:test_fade:174` (frame-level alpha only) | `M:FADE-2` |

Notes:

1. **Settings canvas, or the library's windows.** The Window tab is a settings page, and the debug
   console and copy window are the library's. Neither is a display the test mode draws.
2. **Docked.** The docked panel is the panel in its normal place under PGF's dialog. The test mode
   never draws it docked; the dialog does.
3. **Seen only on a pull.** The test mode ends at combat start, so the player sees the fade-out only
   by pulling a mob with the mode on. That is what a smoke step can check; a scenario cannot (a
   simulator refuses in combat).

## The other changes

| # | Row | T | P | K | M |
|---|---|---|---|---|---|
| C1 | Clear's tooltip (docked) | n/a⁴ | — | `K:test_apply:413` | `M:APPLY-32` |
| C2 | No real name or realm in the test mode | `T (live)` | — | `K:test_testmode:560` (`T.guardRealName`) | `M:TEST-8` |
| C3 | The collapsed panel alone keeps its own *Test mode:* word (no `W.Fold`) | `T (live)` | — | `K:test_testmode` (folded-word cases) | `M:TEST-7` |

4. **Alone, Clear has its own tooltip.** While PGF's dialog does not show the panel, Clear is disabled
   with `L.TEST_MODE_CLEAR_TOOLTIP` (`locales/enUS.lua:137`), unchanged. The new wording is the docked
   tooltip's.

## Totals (Retail, the one client)

| | Before this bundle | After the approved rows |
|---|---|---|
| Rows | **17** | 17 |
| Drawn by the test mode (`T`) | 11 | 11 |
| ... of them pinned by a case under a live fade **and** a smoke row with the fade on | 7 (F5-F8, F14, C2, C3) | 11 (F9-F12 by TS-1 to TS-4) |
| `K (instant)` only, or `—` in K, for a fade row | **4** (F9, F10, F11, F12) | 0 |
| `—` in M for a fade row | **4** (F9, F10, F11, F12) | 0 (FADE-10) |
| `K`/`M` only, no `T`/`P` (n/a for T by note) | 6 (F1-F4, F13, C1) | 6 |
| `—` everywhere | 0 | 0 |

No row is uncovered outright. The four gaps are a fade path the test mode draws that no case runs
with fades live and no smoke row checks with the fade on.

## Event-driven features with no scenario step

There is no simulator (`docs/test-sim/2026-12-14/`, TS-11, carried forward as TS-8 here).

| Feature | Why no scenario step | Stand-in |
|---|---|---|
| **E11.** The panel fades in and out with PGF's dialog | The existing row "PGF's dialog docks and undocks the panel": the player drives it directly. The fade adds a duration, not an event | `K:test_fade:99`, `:109`, `:137`; `M:FADE-2`, `M:FADE-3` |
| **E12.** Pulling a mob with the mode on fades the panel away | The existing row "Combat ends the test mode": a combat-only transition, which a simulator refuses | **TS-1** (a live-fade case) and **FADE-10** |

`docs/testing.md`'s two existing rows should say the panel now fades on them (TS-5).

## Standards check (v2.134.0)

| Rule | Finding |
|---|---|
| standalone-windows, *Fading in and out*; anti-pattern #134 | **Compliant.** The filter panel, the one window the addon builds, is shown and hidden only through `NS.FadeSetShown` / `NS.FadeHide` (`modules/Panel.lua` `Panel.UpdateVisibility` and the stand-down entry), docked and alone. `Panel.IsShown` and the season-data refresh read the logical state (`NS.FadeShown`). The panel is not protected and has no opacity setting (resting alpha 1). Its rows, boxes and test strip are not routed (C8). `NS.RegisterFade` runs in `OnInitialize`. The Window tab is the library's `O.FadeRows`, stored in the profile. The suites carry a live-mode double-toggle case (`test_fade:137`, `:199`), as the testing bullet asks. |
| preview-mode, *A display fades in and out* | **Compliant.** The test mode's surface fades as one unit (F6, F14). |
| preview-mode, the marker bullet and *Where the strip sits*, the minimized-window bullet | **Compliant.** The strip fades with the panel and never on its own. The collapsed panel alone keeps its own mode word, because it folds by its own chevron, not `W.Fold` (ruling D1; FF-3; named in `docs/panel-chrome.md:99-101`, as the bullet asks). No #97, no #118. |
| anti-pattern #135 | **n/a.** The addon builds no resizable window (`docs/revendor/2026-12-16-v1.135.0/01_DELTA.md`). |
| preview-mode, the invented-id bullet | **Compliant.** No test data; the fade names no content. |
| preview-mode, *Sample characters* rules 1-6 | **Compliant.** No sample person is drawn; C2 pins that nothing names the real player either. #128 n/a. |
| preview-mode, the simulator | **n/a** (a MAY; none ships). #112 and #126 n/a. |
| preview-mode, *Kept current at every release*, *Coverage* | **Owed at the next release.** The fade is a changed display behavior the test mode draws; F9-F12 are drawn but not pinned with the fade on (TS-1 to TS-4). E11 and E12 have no step, and the why-not rows do not mention the fade (TS-5). This bundle and its Phase 2b commits, with 2026-12-14's, are the evidence for the release's *Refreshed* answer. |
| preview-mode, *Kept current*, *Currency* and *Fidelity* | **Current.** No content ids. The test mode still drives `Panel.Refresh`, and every control the FADE and TEST rows name exists. |
| preview-mode, the test mode's lifetime; options-ui-§15 | **Compliant**, unchanged: session-only, ended by combat and refused in it, ended by *Reset all settings* and the stand-down. The fade changes how the panel leaves, not when. |
| options-ui-§24 (the *Window* tab) | **Compliant.** Master controls, Filters, Region tags, Window, Skin (`test_fade:66`, `M:FADE-1`). |
| events-frames-taint | **Compliant.** The fade-out and the dock that `endOnCombat` triggers in combat touch only the addon's own unprotected panel and PGF's unprotected dialog. Nothing is sent. |
| localization | **Compliant.** The Window rows' labels are the library's; no new host string. |
| savedvariables | **Compliant.** `profile.window` is profile-scoped with defaults, no schema step. The test mode writes nothing new. |
| testing | **Depth owed** on the fade's test-mode paths (TS-1 to TS-4). New cases regenerate `docs/test-cases.md` and the README badge. |
| documentation | `docs/testing.md`'s *Test mode and simulator* paragraph and its two rows (TS-5). `docs/test-sim/` is already registered in `docs/ARCHITECTURE.md`'s Documentation map. |
