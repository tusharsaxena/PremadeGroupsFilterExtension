# 03 Fix list: PremadeGroupsFilterExtension test mode and sim data, 2026-12-09

Ranked P1 first. The cells it closes are in `02_COVERAGE.md`. The clients are Retail only, so every
row is Retail. **Nothing here has been edited:** Phase 2b runs only on approval.

## TS-1 (P1, conditional on the standard's reading): the panel alone carries the test strip

- **Gap.** P22. In test mode the panel is a window: it has a title bar, and it draws itself outside
  its host for the mode's sake. It carries no visible text marker. Its only sign is the grayed Apply
  and Clear (`docs/smoke-tests.md:136-138`, R7-PG2), which preview-mode's *What is not a marker*
  excludes, because a marker is readable text on the display.
- **Standard.**
  - preview-mode, the marker bullet (v2.86.0) and *Where the strip sits* (MUST from the re-vendor of
    `LibKa0s v1.103.0`; the addon is at v1.129.0).
  - *A minimized window … keeps a marker*, for the collapsed panel alone.
  - Anti-pattern #97 if the rule binds. A strip anchored by hand would be #118, so the docking is
    required.
  - It binds only if a test mode that draws **live** data counts as "test data". The standard is
    silent on that, so the reading is filed as a standard gap for P4 (Ka0sAddonsCommonTasks
    `docs/2026-12-09-ADDON_POLISH/plan-data/gaps/PremadeGroupsFilterExtension.md`).
- **Fix kind.** Standard finding, plus a new state on the panel.
  - **Expanded.** While `f.alone`, show a `W.TestStrip` (amber, `kind` test, `owner` the folder),
    docked with `dock = "title"` under the panel's title band (`titleBar` = the band, `window` = the
    panel), never anchored by hand.
  - **Body and height.** The body moves down by the strip's `BodyOffset()` through `onOffset`, and
    `expandedHeight` grows by `TEST_STRIP.HEIGHT` while the strip shows.
  - **Collapsed.** Collapsed alone, the strip hides with the body, and the title carries the mode
    word (an `L` key) or a badge.
  - **Right-click.** The strip's *End test mode* (`onEnd`) writes `state.testMode` false through the
    seam, the one handler.
  - **Docked.** Docked, there is no strip and no word: the title stays plain.
  - **Text.** The strip's line is a new `L` key in `locales/enUS.lua`'s key order.
- **Files.**
  - `modules/Panel.lua`: build the strip lazily in `standAlone` and hide it in `dock`. `applyLayout`
    adds the offset and swaps the title.
  - `core/WidgetsSetup.lua`, if the strip constructor is to be published as `NS.TestStrip` beside
    the other widget seams.
  - `locales/enUS.lua`.
  - The header comments of both code files.
- **Characterization test, written first, in `tests/test_testmode.lua`.** The case is "test mode:
  alone, the panel carries the test strip under its title bar; docked, none; collapsed alone, the
  title says so". It asserts four things:
  - alone and expanded, a shown strip whose `kind == "test"`, docked `title` to the panel;
  - the body's top moved by `TEST_STRIP.HEIGHT`;
  - docked again, the strip hidden and the title plain;
  - collapsed alone, the title text carries the mode word.

  `-- red under:` no strip built in `standAlone`, or a strip left shown when docked. It fails before
  the fix, because there is no strip.
- **Test churn.**
  - `tests/test_testmode.lua:236-330` (width, scale, the "plain title" header case at `:298`,
    docking restores) must allow the strip offset and the collapsed word.
  - `tests/test_panel_layout.lua` cases that pin `expandedHeight` are unaffected while docked.
- **Smoke.**
  - New **TEST-7**: the strip under the title alone, its right-click ending the mode, the word on the
    collapsed title, none docked. Result blank.
  - **TEST-1** and **TEST-5** have expectations that change ("the plain title (the grayed Apply and
    Clear mark the mode)", "looks like the docked panel"). Their Results are cleared and they owe a
    new sign-off.
- **Docs.** `docs/smoke-tests.md`, `docs/slash-dispatch.md` (the `test` row), `README.md:42-44`,
  `docs/ARCHITECTURE.md` (the Panel row), `docs/testing.md`, `docs/test-cases.md` and the badge.
- **Clients.** Retail.

## TS-2 (P2): the Region tags preview line shows the unknown realm's mark

- **Gap.** R2. A listing whose leader's realm the map does not know gets the skin's `?` mark
  (`modules/RegionTags.lua:53-55`), and the player first meets it live in the Group Finder. The tab's
  preview line (`settings/Panel.lua:151-155`) draws every known bucket and not the `?`. SKIN-46 checks
  it in game, but only on a real listing.
- **Fix kind.** Data in a one-shot preview: `Settings.RegionPreviewText(portal)` appends the unknown
  mark after the buckets, through the same `unknownTag()` path. That means exposing it, for example
  as `RegionTags.UnknownTag()`, so the preview line and the row painter cannot drift.
- **Files.**
  - `modules/RegionTags.lua`: publish the unknown tag.
  - `settings/Panel.lua`: the preview line.
  - Both header comments.
- **Characterization test, written first.** In `tests/test_regiontags.lua` (the Region tags tab case
  at `:148`, or a new one): "the Region tags tab's preview line ends in the unknown realm's mark, in
  the skin's color". It asserts that `Settings.RegionPreviewText("US")` and `("EU")` end with
  `RegionTags.UnknownTag()`, and that the mark follows a skin switch. `-- red under:` the preview line
  built from the buckets alone.
- **Test churn.**
  - `tests/test_settings_layout.lua`, if it pins the preview line's exact text.
  - `tests/test_regiontags.lua:148`.
- **Smoke.** **APPLY-26** gains a step ("the preview line ends in a `?` in the unknown-realm color").
  Its steps change, so its Result is cleared. Alternatively, a new APPLY-30 with the Result blank.
- **Docs.**
  - `docs/ARCHITECTURE.md` (the `regionColors.<key>` paragraph's preview-line clause).
  - `docs/settings-panel.md`, if it describes the line.
  - `docs/test-cases.md` and the badge, if a case is added.
- **Clients.** Retail.

## TS-3 (P3): record why there is no simulator, and the test mode in scope

- **Gap.**
  - The 02 table *Event-driven features with no scenario step* exists only in this bundle. preview-mode's
    *Coverage* count asks the scenario list to say why a feature has no step, and with no simulator
    there is no list to say it.
  - `docs/scope.md` never names the test mode (01, group H).
  - The next release's `## Preview and simulation data` answer needs both.
- **Fix kind.** A doc line.
  - `docs/testing.md` gains a short *Test mode and simulator* paragraph: the test mode draws live
    data through the one render path, and the addon ships no simulator. It gives the per-feature
    reason for E1, E3 and E5 (direct `C_ChallengeMode` / `C_MythicPlus` reads, an expression variable
    with nothing drawn, Blizzard's protected Group Finder rows).
  - `docs/scope.md` gains one bullet under *What it does* for the test mode.
- **Files.** `docs/testing.md`, `docs/scope.md`.
- **Characterization test.** None. It is doc-only, and no case count moves.
- **Smoke.** None.
- **Clients.** Retail.

## Not taken as rows (recorded, with reasons)

- **P8 readout loading, P13 unsupported portal, P19 PGF unsupported, P10 readout overflow.** A held
  state word (`/pgfe test loading`, …) could show each one. They are transient, error or locale
  states with cases, and P8 also has a smoke row (APPLY-25). A state word costs a fake data path
  beside the live one in a mode whose ruled purpose (R7-PG) is to show the panel as it is. *Not
  recommended now*; revisit if a player report shows confusion.
- **R5, a secret name in combat.** It stays `K`. The stubbed `IsConcatSafe` cases are the faithful
  shape, because Lua 5.1's `Kit.secret` wrapper is a table and fails the `type()` guard before the
  probe (01, §1.5). There is no row.
- **A simulator.** It is a MAY, and E1, E3 and E5 cannot be fed through an `NS.Compat` seam (02).
  There is no row.

## Trade-offs

- **One data set against many states.** There is no data set. TS-1 adds a marker, not data. State
  words are declined above.
- **Overflow without noise.** This does not apply to the test mode. TS-2 adds one glyph to a line
  that already fits twelve tags.
- **Determinism.** There is no builder, and the mode draws live state, so screenshots vary with the
  player's own options. That is intended (R7-PG).
- **A scenario against a suite case.** No scenario. Edge paths stay as cases.
- **Per-client scenarios.** These do not apply to a Retail-only addon.
- **Test churn.**
  - TS-1 moves `tests/test_testmode.lua:236-330`'s header and layout expectations alone.
  - TS-2 moves the preview-line expectations.
  - TS-3 moves no case.

## Side findings (reported, left alone)

- None found. The test mode's wiring is clean against the 2026-12-08 audit's fixes (PGE-32's watch is
  on `NS.addon`, `modules/Panel.lua:450-458`).

## Upstream items

- **Library:** none. The strip, its docking and `TEST_STRIP.HEIGHT` are shipped at the vendored
  v1.129.0 (`libs/LibKa0s/Widgets.lua:454`, `:550`, `:781`).
- **Standard (P4):** whether a test mode that draws the addon's **live** data on a non-positionable
  window owes preview-mode's marker and strip. Filed as a gap row (see TS-1). This addon's TS-1
  follows the answer.

## Deferred carry-overs

- None. This is the first test-sim bundle, and no release has yet recorded a preview answer.

## Open decisions (recommendations)

1. **TS-1, take now?** Recommended: **yes**, ahead of the P4 ruling. The strip is cheap at v1.129.0,
   it tells the player why the panel floats with Apply grayed, and it is compliant under either
   reading. If P4 rules that live data owes no marker, the strip is still allowed. Cost: TEST-1 and
   TEST-5 lose their sign-off.
2. **TS-1, collapsed alone: mode word or badge?** Recommended: **the mode word** in the title (an `L`
   key, for example `Ka0s Premade Groups Filter Extension: Test mode`), because a badge is new art.
3. **TS-2, take now?** Recommended: **yes**. It is a small data change with one case.
4. **TS-2, amend APPLY-26 or add APPLY-30?** Recommended: **add APPLY-30**, which keeps APPLY-26's
   sign-off.
5. **TS-3, take now?** Recommended: **yes**. It is doc-only, and the next release's preview answer
   reads it.
