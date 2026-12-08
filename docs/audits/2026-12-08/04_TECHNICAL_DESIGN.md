# 04 — Technical design: Ka0s Premade Groups Filter Extension

This design closes the eleven roots and one dependent in `02_DEVIATIONS.md` (standard v2.127.0,
commit `ec9ef44`). Nothing here touches `libs/` or `tests/_kit/`. Every change is the addon's own
code, docs and tests.

## 1. The stand-down: timers and private frames (PGE-30, PGE-31, PGE-32)

These three share one seam, the combat edges, so they are designed together.

### Combat edges move onto the AceEvent object (PGE-32, and the half of PGE-30 that suits it)

- **Today.** Two private frames carry combat edges: `combatWatch` (`modules/Panel.lua`,
  `watchCombat`) and `pickerTarget` (`core/SkinSetup.lua`, `NS.MaybeShowSkinPicker`). AceEvent keeps
  one handler per event per target, and `NS.FEATURE_EVENTS` registers no `PLAYER_REGEN_*` row. So
  both edges can ride `NS.addon` with no clobber today.
- **Shape.**
  - **Panel combat watch.** `NS.addon.OnTestModeCombat = endOnCombat`. `watchCombat(true)` becomes
    `NS.SafeRegisterEvent(NS.addon, "PLAYER_REGEN_DISABLED", "OnTestModeCombat", NS.rejectedEvents)`,
    and `watchCombat(false)` becomes `NS.addon:UnregisterEvent("PLAYER_REGEN_DISABLED")`.
  - **Picker retry.** `NS.addon.OnPickerCombatEnd`, registered for `PLAYER_REGEN_ENABLED` in the
    combat branch of `NS.MaybeShowSkinPicker`, and unregistered both in its own handler and in
    `dropPickerDeferral` (reached from `NS.HideSkinPicker`, which the stand-down already runs).
- **Guard.** Add a comment at each registration naming the other owner of the event, so a later
  `NS.FEATURE_EVENTS` row for `PLAYER_REGEN_*` is seen to collide. The `tests/test_layers.lua`-style
  static pin is optional.

### The skin notice retry becomes cancelable (PGE-30)

Two acceptable shapes:

- **(a) Fold it into the combat-end edge (preferred).** When `O.SkinNotice` answers `combat`,
  register `PLAYER_REGEN_ENABLED` (the same `OnPickerCombatEnd` path, or a sibling method). Its
  handler unregisters itself and calls `NS.MaybeShowSkinNotice()` once. This removes the 5 s poll
  entirely and makes PGE-R05's "repeating ticker" question moot.
- **(b) Keep a timer, but a handle.** `noticeTimer = C_Timer.NewTimer(NOTICE_RETRY, fn)`, with
  `if noticeTimer then noticeTimer:Cancel(); noticeTimer = nil end` added to an `NS.STAND_DOWN`
  entry. `noticeWaiting` becomes `noticeTimer ~= nil`.

Either way, the stood-down branch of `NS.MaybeShowSkinNotice` is no longer reachable from a timer.
It stays reachable from `OnEnable` and the profile callbacks, which are setup and the library's
SG-L3 design.

- **Risk.** The `combat` answer comes from the library's `O.SkinNotice`. Shape (a) relies on
  `PLAYER_REGEN_ENABLED` firing after the lockdown clears, the same assumption the picker retry
  already makes.

### The Options drag throttle (PGE-31)

- `scheduleTimer` returns `C_Timer.NewTimer(delay, fn)` when available.
- Keep a module-level `pendingDrag` handle, and cancel it in `NS.STAND_DOWN`.
- The library's contract only needs the callback called once. Check that `O`'s throttle does not
  use the return value as anything but opaque.

### Tests

In `tests/test_disabled.lua`, add three cases:

- the notice refused for combat, then `disable`, then advance the kit clock: no timer, zero writes,
  zero prints;
- test mode on, then `disable`, then fire `PLAYER_REGEN_DISABLED` (asserting reach ≥ 1 on the
  AceEvent method): zero writes, zero prints, zero shows;
- the picker held in combat, then `disable`: `PLAYER_REGEN_ENABLED` is not registered.

Each case carries a `-- red under:` comment.

## 2. The conformance suite's last two gaps (PGE-05, PGE-12)

- **Step 6 reach (PGE-05 a).** Replace the discarded `m.__fireUnconditional(...)` calls with
  `assertTrue(m.__fireUnconditional(NS.addon, row[1], "player") >= 1, row[1])`. Where a fire
  cannot reach a handler, as with the feature rows, keep the direct handler call. Delete the bare
  `PLAYER_REGEN_DISABLED` fire at `NS.addon` and replace it with the test-mode case from §1, which
  is the registration that actually carries the combat-entry event.
- **The refusal by hold (PGE-12).** The Slash descriptor's `isEnabled` reads
  `not NS.Lifecycle:IsHeld(NS.HOLD_DISABLED)`, with the stub falling back to `not NS.IsStoodDown()`.
  - Check the vendored Slash minor's contract first. If it prints `Not available during a
    performance capture.` itself when `isEnabled` is true and the latch is down, the host change is
    only the accessor.
  - If it does not, add one host helper `NS.RefusalLine()` and route the feature verbs through it.
    That is slash-commands-§7's *every refusal site uses one helper*.
  - Add the locale key `L["Not available during a performance capture."]`.
- **Step 7 perf half (PGE-05 b).** After `enable`, take `HOLD_PERF` alone and dispatch `apply`.
  Assert exactly one line, that text, and no match on `DisabledLine()`.
- **Alternative to PGE-12's code change.** Because production never takes the `perf` hold, the
  owner may instead ratify "refusal reads the latch until a perf harness is wired" as a register row
  citing `slash-commands-§7`, with the trigger "PGE-R05's exemption is withdrawn". PGE-05 (b) is
  then pinned against that row instead.

## 3. Complexity and the release record (PGE-33)

- **`Panel.UpdateVisibility`** (CCN 21, guarding). Extract `local function wantedState()`,
  returning `docked, alone`, and `local function rememberDockedWidth(f, dialog)`. Name each helper
  for what a reader would recognize (anti-pattern #52). Build no tables inside the function, since
  it runs on every dialog hook (#43). `tests/test_testmode.lua` and `tests/test_panel.lua` already
  pin its outcomes; add one characterization case for the dock-width carry if none pins it
  (testing-§13).
- **`extent`** (`tests/test_skin.lua`, CCN 18). Do what the watch list already says: hoist the
  TOP/BOTTOM/middle classification and the height completion into local helpers.
- **`build`** (`tests/loader.lua`, CCN 16). Split the option seeding from the file-loading loop.
- **`modules/Panel.lua`** is at 1359 lines and on notice. Plan the row-builder split (for example
  `modules/PanelRows.lua`, TOC-annotated LOAD-BEARING if it publishes at load) before 1500.
- Then run `bash tests/_kit/run-automated-tests.sh` (full, bounded) to write a fresh bundle, and
  update `CLAUDE.md`'s "newest automated-test record" line.

## 4. Docs (PGE-34, -35, -36, -37, -38, -39)

All of these are doc and locale edits with no behavior change. `/dev-copilot:sync-docs` can carry
PGE-37 and -38.

- **PGE-34.** In the README, after "Retail only.", add one plain sentence giving the reason (for
  example, that the Mythic+ Group Finder and Premade Groups Filter it extends exist on Retail only),
  through the de-AI pass. In `docs/ARCHITECTURE.md` `## Module Map` (or `module-map.md`), add a
  two-line *Clients* paragraph in place of the per-client feature table, stating the same reason.
- **PGE-35.** In `### Conditional`:
  - add three rows: `known-limitations.md` (*Not applicable*: Known Limitations under ~60 lines),
    `taint.md` (*Not applicable*: Taint Notes under ~60 lines) and `forever-probes.md`
    (*Not applicable*: Clients value `Retail`);
  - re-word the `midnight-quirks.md` trigger to "Clients value `Retail` (client-quirks-§1)".
- **PGE-36.** Spill the eight non-mandated hub sections into Tier 3 docs:
  - `pgf-seams.md`: PGF seams and Injected variables;
  - `ellesmereui-seams.md`;
  - `panel-chrome.md`: title-bar marks, tooltip placement and frame layering;
  - `expression-block.md`.
  
  Move *Contracts later tasks build on* into `docs/testing.md` or `common-tasks.md`. Each leaves a
  one-line summary and a link, and each new doc gets a `### Addon-specific` row. The aim is a hub
  under ~400 lines. The ten mandated sections and both registers stay.
- **PGE-37.** Cite `buildMarks` (`modules/Panel.lua`) by symbol in register row `:578`. Date
  ("as measured on <date>") or list the counts at `ARCHITECTURE.md:540`, `:545` and `:577`,
  `performance.md:44` and `:49`, and `testing.md:34`.
- **PGE-38.** Re-word the performance-§12 row's Why to match `docs/performance.md`'s sweep (the
  timers it names) and re-stamp the sweep's commit. After §1 lands, the notice retry is gone or
  cancelable, so the text can say so.
- **PGE-39.** `L.MAX_AGE = "Maximum group age"`. Grep `docs/` for "Max group age" and update
  `settings-panel.md`, `smoke-tests.md` and the README, if any quote it.

## Ordering constraints

- Do §1 before PGE-05's new cases and PGE-38's re-wording: both describe §1's result.
- PGE-12 comes before PGE-05 (b).
- Do PGE-33's refactors before the fresh automated-test record, so the record measures them.
- Do the docs last, then run `/dev-copilot:sync-docs` once.

## Declined items

Any item the owner declines rather than fixes is recorded by the run's owner instruction
(2026-12-08): it is not filed as a GitHub issue. Instead it goes on the collected declines list kept
in the documentation for the owner's later review. A decline that ratifies a departure from a MUST
or a SHOULD also gets its `## Documented deviations` row, because the standard keeps that register as
the single home of a ratified deviation (documentation-§3).
