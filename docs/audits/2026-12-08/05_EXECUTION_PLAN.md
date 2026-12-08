# 05 — Execution plan: Ka0s Premade Groups Filter Extension

This plan follows `04_TECHNICAL_DESIGN.md`, step by step. Each step names its deviation IDs from
`02_DEVIATIONS.md`, which audited standard v2.127.0 at `ec9ef44`.

Before every commit, run the green gate:

- `~/.claude/dev-copilot/bin/ka0s-bounded lua tests/run.lua`, which must be green;
- `~/.claude/dev-copilot/bin/ka0s-bounded luacheck .`, which must report 0/0.

Then regenerate `docs/test-cases.md` and the README `[tests]` badge whenever the case count moves.

**Counts this plan works to.** The headline is **11 roots**: 1 Medium and 10 Low. With the one
Info dependent (PGE-31) the total is **12**. Of these, **9 root MUST failures** (10 with PGE-31) and
**2 root SHOULDs**. These are the same figures as `02_DEVIATIONS.md`.

## Sprint 1: the stand-down (the Medium first)

- [ ] **S1.1 (PGE-32).** Move the test mode's combat watch off `combatWatch` onto `NS.addon`:
  `PLAYER_REGEN_DISABLED` → `OnTestModeCombat` through `NS.SafeRegisterEvent`, and
  `UnregisterEvent` on the mode's end and at stand-down. Delete the private frame.
- [ ] **S1.2 (PGE-32).** Move the skin picker's combat retry off `pickerTarget` onto `NS.addon`:
  `PLAYER_REGEN_ENABLED` → `OnPickerCombatEnd`, unregistered in the handler and in
  `dropPickerDeferral`. Delete the private frame.
- [ ] **S1.3 (PGE-30).** Replace `C_Timer.After(NOTICE_RETRY, …)` in `NS.MaybeShowSkinNotice` with
  the combat-end edge from S1.2 (shape a), or with a `C_Timer.NewTimer` canceled in `NS.STAND_DOWN`
  (shape b).
- [ ] **S1.4 (PGE-31).** Have `scheduleTimer` (`settings/OptionsSetup.lua`) return a cancelable
  `C_Timer.NewTimer`, and cancel any pending one in `NS.STAND_DOWN`. Or record why the 50 ms
  player-act throttle is out of reach.
- [ ] **S1.5 (PGE-30, -32).** Add the three `tests/test_disabled.lua` cases from design §1, each
  with a `-- red under:` comment.
- [ ] **S1.6.** Update `docs/ARCHITECTURE.md` `## Event Subscriptions` (the two edges now ride the
  AceEvent object) and `docs/performance.md`'s sweep rows. Run the green gate and commit.

## Sprint 2: the conformance suite (PGE-12, PGE-05)

- [ ] **S2.1 (PGE-12).** Have the Slash descriptor's `isEnabled` read
  `not NS.Lifecycle:IsHeld(NS.HOLD_DISABLED)`, plus the perf refusal through one helper if the
  vendored Slash minor does not print it. Add the locale key. Or ratify the latch reading as a
  register row (see the decline note below).
- [ ] **S2.2 (PGE-05 a).** Assert `__fireUnconditional(...) >= 1` per fire in step 6 where it can
  reach. Keep the direct handler calls. Remove the bare `PLAYER_REGEN_DISABLED` fire at `NS.addon`,
  which S1.5's test-mode case replaces.
- [ ] **S2.3 (PGE-05 b).** Add the step-7 perf-hold-alone dispatch of `apply`, asserting exactly one
  `Not available during a performance capture.` line.
- [ ] **S2.4.** Run the green gate, regenerate `docs/test-cases.md`, update the README badge and
  commit.

## Sprint 3: complexity and the record (PGE-33)

- [ ] **S3.1.** Refactor `Panel.UpdateVisibility` into named helpers (no per-call tables), plus a
  characterization case for the dock-width carry if one is missing.
- [ ] **S3.2.** Peel `extent` in `tests/test_skin.lua` as its watch-list disposition says.
- [ ] **S3.3.** Split `build` in `tests/loader.lua`.
- [ ] **S3.4.** Confirm `bash tests/_kit/run-automated-tests.sh --suite complexity --no-bundle`
  (bounded) reports 0 warnings.
- [ ] **S3.5.** Cut a fresh full automated-test bundle (bounded). Update `CLAUDE.md`'s
  newest-record line. Record the `modules/Panel.lua` split plan in the watch list's Disposition.

## Sprint 4: docs and labels (PGE-34, -35, -36, -37, -38, -39)

- [ ] **S4.1 (PGE-34).** Add the README's single-client reason sentence, through the de-AI pass,
  and the Retail-only reason paragraph in `## Module Map`.
- [ ] **S4.2 (PGE-35).** Add *Not applicable* rows for `known-limitations.md`, `taint.md` and
  `forever-probes.md`, and fix the `midnight-quirks.md` trigger wording.
- [ ] **S4.3 (PGE-36).** Spill the eight non-mandated hub sections to Tier 3 docs and register
  them, bringing the hub under ~400 lines.
- [ ] **S4.4 (PGE-37).** Turn the `modules/Panel.lua:954-956` citation into the `buildMarks`
  symbol. Date or list the six flagged counts.
- [ ] **S4.5 (PGE-38).** Re-word the performance-§12 row's Why to the current sweep, after Sprint 1.
- [ ] **S4.6 (PGE-39).** Change `L.MAX_AGE` to "Maximum group age" and update the docs that quote
  it.
- [ ] **S4.7.** Run `/dev-copilot:sync-docs`, then the green gate, and commit.

## Done when

- `02_DEVIATIONS.md`'s eleven roots are closed or ratified.
- The suite is green, with the new cases.
- The complexity suite reports 0 warnings, and a fresh record exists.
- The next audit re-measures against the then-current standard.

## Declines

Per the owner's instruction for this run (2026-12-08), an item the owner chooses not to adopt is
**not filed as a GitHub issue**. It is added to the collected declines list in the documentation,
for the owner to review later. Where the decline is a ratified departure from a MUST or a SHOULD,
the standard still requires its `docs/ARCHITECTURE.md` → `## Documented deviations` row, because a
deviation not in the register is not ratified (documentation-§3). Likely candidates are PGE-12
(latch reading while no perf harness exists), PGE-31 (the 50 ms throttle) and PGE-36 (hub length,
a SHOULD).
