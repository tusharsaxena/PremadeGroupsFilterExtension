# 03 Fix list: PremadeGroupsFilterExtension test mode and sim data, 2026-12-14

Ranked P1 first. The cells each row closes are in `02_COVERAGE.md`. Every row applies to Retail, the
only client. **Nothing here has been edited.** Phase 2b runs from the approval below.

## Owner approval

The owner's instruction, in the session that ran this pass (Ka0sAddonsCommonTasks
`feat/2026-12-14-test-sim`, 2026-12-14):

> "add test mode/sim mode data for all the new features you added - e.g. in AbsorbTracker, add sim
> mode data for the new heal absorbs"

The run lead applied it as follows:

- **APPROVED:** every P1 row, and every P2 or P3 row that closes a gap on one of the 2026-12-13 batch
  features. Those features are the leader blocklist, presets that save PGF's Dungeons settings, and
  the EllesmereUI checkbox accent.
- **DEFERRED:** rows about older features, left for the owner to choose later.
- **Open decisions:** Claude made them (below), and they are recorded here.

| ID | Priority | Feature | Status |
|---|---|---|---|
| TS-1 | P2 | Blocklist: tooltip line preview | **APPROVED** |
| TS-2 | P3 | Blocklist: list tab empty and long states | **APPROVED** |
| TS-3 | P3 | Blocklist: protected leader name, faithful shape | **APPROVED** |
| TS-4 | P3 | Blocklist: non-ASCII leader name | **APPROVED** |
| TS-5 | P3 | Presets: Save and Load on the panel alone in test mode | **APPROVED** |
| TS-6 | P3 | Accent: on the panel alone in test mode | **APPROVED** |
| TS-7 | P3 | Blocklist and presets fixtures: sample-character convention | **APPROVED** |
| TS-8 | P3 | Docs: the why-no-step table and the test-mode paragraph | **APPROVED** |
| TS-9 | P3 | Older: held state words (loading, unsupported portal, PGF unsupported, readout overflow) | DEFERRED |
| TS-10 | P3 | Older: region tags' protected name stays `K` | DEFERRED |
| TS-11 | — | Older: a simulator | DEFERRED |

**No P1 rows.** No preview or sim surface breaks a MUST, and no data is unfaithful or stale (02,
*Standards check*).

**What "sim mode data" means for this addon.** The addon ships no simulator, and building one would
not reach the new features:

- **The blocklist** lives on Blizzard's Group Finder frames over `C_LFGList` results. Fabricating
  those results taints the frames and hands invented ids to the client (02, note 1).
- **The preset part and the accent** are drawn live by the test mode already.

So the owner's instruction lands here in two ways:

- **New preview data where the player otherwise meets a state only live** (TS-1, and the smoke rows
  of TS-2 and TS-4);
- **Pinned test-mode paths for the two features the test mode already draws** (TS-5, TS-6).

## TS-1 (P2): the Blocked Leaders page previews the tooltip line

- **Gap.** B5b, and E8 has no stand-in.
  - The *Blocked by PGFE* line is drawn in the skin's `sem.bad` color (`modules/Blocklist.lua:225-227`).
  - The player first sees it on a live listing's tooltip, after blocking someone. No preview shows
    its look in any skin, and no case asserts its color.
  - The Region tags tab's preview line is this addon's precedent for a Group Finder decoration with
    no test-mode surface (`settings/Panel.lua:152-160`, TS-2 of 2026-12-09).
- **Fix kind.** Data in a one-shot preview, in the settings canvas (02, note 2, so no marker is
  owed).
  - **`Blocklist.TooltipLine()`.** The escaped line moves into this function in
    `modules/Blocklist.lua`. `OnSearchEntryTooltip` adds exactly that, so the preview and the hook
    cannot drift.
  - **The preview row.** The General tab gains a text row after the switch: a lead-in, then the line
    as `TooltipLine()` returns it. It registers a refresher (`ctx.refreshers`, as the Region tags line
    does), so a skin switch repaints it.
  - **No sample person.** It shows the line only, with no leader name, so preview-mode's *Sample
    characters* draws nothing in.
- **Claude's calls.**
  - **The lead-in.** A new `L` key, in `locales/enUS.lua`'s blocklist group:
    `L.BLOCKED_TOOLTIP_PREVIEW = "A blocked leader's listing ends its tooltip with:"`. The line itself
    stays `L.TOOLTIP_BLOCKED`.
  - **Placement.** On the General tab, under the switch and before the note, because that is where
    the switch's tooltip already talks about the line.
- **Files.**
  - `modules/Blocklist.lua` (`TooltipLine`, and the hook calls it);
  - `settings/Blocklist.lua` (the row and its refresher);
  - `locales/enUS.lua`;
  - both header comments.
- **Characterization test, written first, in `tests/test_blocklist.lua`.** The case is "blocklist
  page: the General tab previews the tooltip line in the skin's bad color, the hook's own string".
  - **What it asserts.**
    - The General tab draws a text row whose text contains `Blocklist.TooltipLine()`.
    - Under Ka0s Default, `TooltipLine()` starts with `NS.SkinEscape("sem.bad")` and contains
      `Blocked by PGFE`.
    - The hook's added line (the existing `tooltip()` stub) equals `TooltipLine()`.
    - After a skin switch the row's text is re-read, and equals the new `TooltipLine()`.
  - **`-- red under:`** no preview row on the General tab, or a preview built from its own string
    rather than `TooltipLine()`.
- **Test churn.** `blocklist page: a General tab with the switch, …` (`:224`) is unaffected: it looks
  for the CheckBox.
- **Smoke.**
  - **New BLOCK-8**, Result blank: Settings → Blocked Leaders → General shows the lead-in and *Blocked
    by PGFE* in red under Ka0s Default. Switching skins recolors it, and it matches BLOCK-2's live
    line.
  - BLOCK-4's steps are unchanged.
- **Docs.**
  - `docs/settings-panel.md` (the page's General tab);
  - `README.md`, the blocklist paragraph, if it lists the page's contents;
  - `docs/test-cases.md` and the README badge.
- **Clients.** Retail.

## TS-2 (P3): the Blocked leaders tab, empty and long

- **Gap.** B10 and B12.
  - **Empty.** No case draws the list tab with no entries: the count heading `0 blocked leader(s):`
    and the empty-state line (`settings/Blocklist.lua:113-116`) are unasserted. No smoke row reads
    them.
  - **Long.** No case draws a list long enough to scroll, and no row checks one.
- **Fix kind.** A suite-only case and a smoke row. The tab is the player's own content in the
  settings canvas, so a held test-mode state would only duplicate it (*Not taken*, below).
- **Files.** `tests/test_blocklist.lua` only. No addon code changes.
- **Characterization test.** The case is "blocklist page: the list tab says when it is empty, and
  lists a long list sorted under its count".
  - **Empty.** The tab draws the heading with `0` and the line starting `No leaders are blocked yet.`.
  - **Long.** After 25 `Blocklist.Add` calls with names from a seeded loop over the sample
    convention (a rule-1 name plus a letter, on the convention's fictional realm, built in the test),
    the tab draws exactly 25 Remove
    buttons, in name order, under `25 blocked leader(s):`.
  - **`-- red under:`** the empty branch drawing no line, or an entry cap. As coverage it is additive:
    the case pins existing behavior, so it passes at once. The `-- red under:` comment names what
    would fail it.
- **Test churn.** None.
- **Smoke.** **New BLOCK-9**, Result blank:
  - With the list empty, the tab shows `0 blocked leader(s):` and the empty-state line.
  - Then block 25 obviously fake names (any made-up name a letter apart, on a realm that does not
    exist) through the add line, or a short macro of `/pgfe block` lines. The tab scrolls, the names
    are sorted, and the count reads 25.
  - The row's text names no sample-convention literal: `tests/test_sample_names.lua` scans
    `docs/smoke-tests.md`, and the library is the only source of those names.
  - Remove them all, and the empty line is back.
  - Fake names hide no real player's group.
- **Docs.** `docs/test-cases.md` and the badge.
- **Clients.** Retail.

## TS-3 (P3): the protected leader name, in the faithful shape

- **Gap.** B7.
  - The protected-name cases (`tests/test_blocklist.lua:79`, `:134`) feed a `SECRET` table, so only
    the `type` guard is exercised.
  - A client secret string answers `type() == "string"` and must be stopped by `NS.IsConcatSafe`
    before `:match`, `:lower` or `..` (`modules/Blocklist.lua:44`, `:199`).
  - The faithful shape is the one the region tags use (`tests/test_regiontags.lua:97-104`).
- **Fix kind.** A suite-only case.
- **Files.** `tests/test_blocklist.lua`.
- **Characterization test.** The case is "blocklist: a protected leader string (concat-unsafe) is
  never matched, menued or tooltipped". With `NS.IsConcatSafe` stubbed to answer false for one
  string `P`, and the list holding that same name, it asserts:
  - `Key(P)` is nil;
  - `IsBlocked(P)` is false;
  - the env hook's `pgfe_blocked` is false;
  - the menu for a result led by `P` has 0 items;
  - the tooltip adds 0 lines;
  - `/pgfe block` with that text prints the bad-name line.

  The stub is restored afterwards. **`-- red under:`** a `Key` or `leaderOf` that drops the
  `NS.IsConcatSafe` check. This case is additive and passes at once.
- **Test churn.** None. The table-shape cases stay.
- **Smoke.** None. No protected leader name can be produced on demand, so BLOCK-6's combat steps are
  the in-game cover.
- **Docs.** `docs/test-cases.md` and the badge.
- **Clients.** Retail.

## TS-4 (P3): a non-ASCII leader name

- **Gap.** B13.
  - `Key` lowercases byte-wise (`modules/Blocklist.lua:43-57`), so an accented capital is kept as
    typed.
  - A listing's `leaderName` arrives exactly as the client spells it, so a block from the menu and
    the later match agree.
  - No case pins that, and no row checks a non-ASCII leader. The side finding below records the
    typed-name edge.
- **Fix kind.** A suite-only case and a smoke step.
- **Files.** `tests/test_blocklist.lua`.
- **Characterization test.** The case is "blocklist: a non-ASCII leader blocked from the menu is
  matched on every listing they lead and listed under their own spelling". It uses a result led by
  a sample-shaped name whose first letter is an accented capital, on the convention's fictional
  realm, built in the test.
  - **Menu block.** The menu's Block stores it, `pgfe_blocked` is true for that exact `leaderName`,
    the tooltip line shows, and `Entries()[1].name` keeps the accent.
  - **Long name.** A 12-letter name with a long realm round-trips the same.
  - **`-- red under:`** a `Key` that strips or folds non-ASCII bytes. It is additive.
- **Test churn.** None.
- **Smoke.** BLOCK-5 is unsigned, so it gains a step rather than a new row: "block a leader whose
  name has an accented letter, from the menu → their groups hide, and the page lists the name with
  its accent." BLOCK-5's Result is already blank.
- **Docs.** `docs/test-cases.md` and the badge.
- **Clients.** Retail.

## TS-5 (P3): presets on the panel alone in test mode

- **Gap.** R7.
  - On the panel alone (PGF's dialog closed), *Save as* and the Presets menu run `Presets.Save` and
    `Presets.Load` as docked.
  - With PGFE-27 they now also read and write PGF's dialog state through the bridge. That state
    holds whenever PGF's dialog was last on Dungeons, open or not (`core/PGFBridge.lua:100-103`
    reads `activeId`).
  - A load then calls `Bridge.Commit`, which Inits the hidden panel when it is still the dialog's
    active one (`:216-222`).
  - When PGF's dialog was never opened this session, one note says it is not on Dungeons.
  - The player meets all of this in test mode, which draws it live, but no case or smoke row pins
    it.
- **Fix kind.** A suite-only case and a smoke row.
- **Files.** `tests/test_presets.lua`, or `tests/test_testmode.lua` beside the other alone cases.
  **Claude's call:** `tests/test_presets.lua`, next to the PGFE-27 cases it extends.
- **Characterization test.** The case is "presets: on the panel alone in test mode, a preset saves
  and loads PGF's Dungeons part when the closed dialog was last on Dungeons, and says so once when it
  never was".
  - **Never opened.** `/pgfe test` with the dialog never opened. *Save as* prints one
    `MSG_PRESET_PGF_NOT_DUNGEONS` line and stores no `pgf` part, and the extension's options are
    stored.
  - **Opened, then closed.** Open the dialog on Dungeons, set a PGF row, close it, then `/pgfe test`.
    The panel is alone, Save stores the part with no line, and changing the row then loading puts it
    back in PGF's dungeon state.
  - **No error.** Commit on the hidden dialog raises nothing.
  - **`-- red under:`** `IsDungeonCategory` reading `IsShown`, which would skip the part whenever the
    dialog is closed, or a load that errors on the hidden panel. It is additive.
- **Test churn.** None.
- **Smoke.** **New TEST-9**, Result blank:
  - With the Group Finder never opened since `/reload`, `/pgfe test`, then *Save as* `t9`. One line
    says Premade Groups Filter is not on the Dungeons category, and the preset saves.
  - Open the Group Finder on Dungeons, set an M+ Rating minimum, close it, `/pgfe test`, then *Save
    as* `t9b`. No line.
  - Open PGF and change the rating, close, `/pgfe test`, and pick `t9b`. No line.
  - Open PGF on Dungeons, and the rating is back.
  - Fail: a Lua error, two lines, or the rating not restored.
- **Docs.** `docs/testing.md`'s test-mode paragraph (TS-8), `docs/test-cases.md` and the badge.
- **Clients.** Retail.

## TS-6 (P3): the EllesmereUI accent on the panel alone in test mode

- **Gap.** A1 alone and A5.
  - The panel alone runs `Panel.Refresh`, which ends in `Accent.Sync` (`modules/Panel.lua:489-490`).
    So the test mode shows the accent wherever the gate holds, and the skin picker's eye previews the
    panel with it.
  - Every accent case and SKIN-61 are **docked**.
  - Alone, the panel takes the dialog's effective scale (`tests/test_testmode.lua:287`), so the
    square's pixel snap runs at a scale no case uses.
- **Fix kind.** A suite-only case and a smoke step.
- **Files.** `tests/test_skin_eui.lua`, beside the six accent cases.
- **Characterization test.** The case is "eui accent: on the panel alone in test mode the ring and
  square show on checked boxes, snapped at the dialog's effective scale". With the gate open (the
  file's existing setup) and `/pgfe test` with the dialog closed:
  - every checked box's `markRing` is shown, and every unchecked box's is hidden;
  - the checked texture's size equals `Accent.CenteredSize(px, 16, 10)` for the alone panel's
    `NS.PixelSize`, under a stubbed scale different from the docked one;
  - docking again keeps the ring.

  **`-- red under:`** a `Sync` reached only from the docked path, or a layout cached across a scale
  change (`cb.accentPx` never refreshed). It is additive.
- **Test churn.** None.
- **Smoke.** SKIN-61 is unsigned, so it gains a step rather than a new row: "close the Group Finder,
  `/pgfe test` → the panel alone shows the same rings and squares, centered in each box." SKIN-61's
  Result is already blank.
- **Docs.** `docs/ellesmereui-seams.md`, one sentence: the accent also shows on the panel alone in
  test mode. Also `docs/test-cases.md` and the badge.
- **Clients.** Retail.

## TS-7 (P3): fixtures in the sample-character convention

- **Gap.** 01, group E.
  - `tests/test_blocklist.lua` pairs real-looking names with real realms (`Bob-Frostmourne`,
    `Amy-Kazzak`, `zed-Kazzak`).
  - preview-mode → *Sample characters* asks such a fixture to move to the convention: "**SHOULD**
    move … at the same time".
- **Fix kind.** Suite only.
- **Claude's calls.**
  - **What moves.** Every person in `tests/test_blocklist.lua` becomes a rule-1 name on one of the
    convention's two fictional realms (preview-mode, *Sample characters*, rules 1 and 2). The sort
    case keeps one lowercase-led name to pin case-insensitivity.
  - **What stays.** The **normalization case** (`:27-43`) keeps its real punctuated realms, because
    `Regions.Normalize` is tested against realm spellings only real realms have. Its **character
    names** move to a rule-1 name.
  - **New cases.** TS-2 to TS-6 use the convention from the start.
  - **No library call.** The fixture literals stay in `tests/`, where a person literal is allowed, so
    no `Sim.Sample` call is needed in tests.
- **Files.** `tests/test_blocklist.lua`.
- **Characterization test.** None new. Every existing case must stay green with the renamed people.
  **`-- red under:`** is n/a, because this is a rename.
- **Test churn.** Every `test_blocklist` case's literals change, with the same case names and counts.
- **Smoke.** None.
- **Docs.** None.
- **Clients.** Retail.

## TS-8 (P3): the why-no-step table and the test-mode paragraph

- **Gap.**
  - `docs/testing.md` → *Test mode and simulator* has no row for E7 to E10. preview-mode, *Kept
    current at every release*, *Coverage*, asks the scenario list to say why each has no step.
  - The paragraph still says "TEST-1 to TEST-7" (there are eight, nine after TS-5).
  - The paragraph does not say that the panel alone also runs the preset part and the accent live.
- **Fix kind.** A doc line.
  - **Four rows**, as `02_COVERAGE.md`'s table words them, each naming its stand-in: TS-1's preview
    line, or the case and smoke rows.
  - **The paragraph** says TEST-1 to TEST-9. One sentence notes that presets (with PGF's part) and
    the EllesmereUI accent behave on the panel alone as docked (TS-5, TS-6).
- **Files.** `docs/testing.md`.
- **Characterization test.** None. It is doc-only.
- **Smoke.** None.
- **Clients.** Retail.

## Deferred (older features, for the owner to choose later)

- **TS-9 (P3): held state words for the readout and panel states.**
  - **States:** P8 loading, P10 readout overflow, P13 unsupported portal and P19 PGF unsupported,
    from `docs/test-sim/2026-12-09/` *Not taken as rows*.
  - **Why it was not taken then:** a state word means a fake data path beside the live one, in a
    mode ruled to show the panel as it is (R7-PG).
  - **Why it is deferred now:** these predate the batch.
- **TS-10 (P3): the region tags' protected name stays `K`.** This is R5 of 2026-12-09. The stubbed
  `IsConcatSafe` cases were ruled the faithful shape. It is carried forward unchanged and has no work.
- **TS-11: a simulator.**
  - **Why not:** it is a MAY. E1, E3 and E5 (2026-12-09) and E7 to E9 (here) cannot be fed through a
    seam over `NS.Compat` without fabricating `C_LFGList` results, which taints Blizzard's frames and
    breaks the invented-id rule.
  - **Status:** deferred, with no recommendation to build.

## Not taken as rows (recorded, with reasons)

- **A test-mode state word or sample data for the blocklist**, such as `/pgfe test blocked` filling
  the Blocked leaders tab with sample entries.
  - **Why not:** the tab is the player's own account-wide list in the settings canvas, and its Remove
    and note boxes write `global.blocklist`. Sample rows there would sit beside live writes, which is
    the "sample sent where a capture can read it" pitfall.
  - **What covers it instead:** TS-2's smoke row lets the owner fill it with obviously fake names, and
    TS-1 covers the only look the player cannot otherwise see.
- **A sample Group Finder listing** to show the menu entry or the tooltip live. It would taint
  `C_LFGList` frames and hand an invented `resultID` to the client (02, note 1).
- **A preview of the preset notes.** They are one-line chat messages, already asserted case by case
  (R5) and read in APPLY-33.

## Trade-offs

- **One data set against many states.** There is no data set, by ruling (R7-PG). TS-1 adds one
  preview line, not a state word. TS-5 and TS-6 pin what the live mode already draws.
- **Overflow without noise.** TS-2's long list is a suite case plus a smoke row with fake names. It
  is tuned to 25 entries, more than the tab shows at the panel's default height at any of the
  library's font sizes, so it scrolls without crowding a default view.
- **Determinism.** TS-1's line is static text. TS-2's names come from a fixed loop. Nothing reads
  `math.random`.
- **A scenario against a suite case.** No scenario can exist (TS-11), so edge paths stay as cases:
  TS-2 to TS-6.
- **Per-client scenarios.** Not applicable: the addon is Retail only.
- **Test churn.**
  - TS-7 renames literals across `tests/test_blocklist.lua`, keeping the same case names.
  - TS-1 to TS-6 only add cases: about 6 new, regenerating `docs/test-cases.md` and the README badge.

## Side findings (reported, left alone)

- **The preset note when the dialog was never opened.** On the panel alone with PGF's dialog never
  opened this session, a preset's save or load prints *Premade Groups Filter is not on the Dungeons
  category*. The dialog is simply closed, not on another category, so the wording can mislead. It is
  a message choice, not a test or sim gap. TS-5 pins the current wording, and a change would only
  update that case.
- **Typed names with an accented capital.** `Blocklist.Key` lowercases byte-wise, so a name typed with
  a different case of an accented capital, such as `/pgfe unblock ésample-…` for `Ésample`, does not
  match. The same byte-wise rule is in `modules/Regions.lua`. A menu block is unaffected (TS-4), so
  this touches only hand-typed names. It could be a `/dev-copilot:review` item.

- **The sample-name guard does not skip `docs/test-sim/`.** `tests/test_sample_names.lua`'s
  `SKIP_DIRS` lists the other frozen bundle stores but not `docs/test-sim/`, so a re-look bundle that
  spells a convention name fails the suite. This bundle avoids the literals instead (an early draft
  tripped it). Adding `docs/test-sim/` to the list is a one-line test change, left for Phase 2b or a
  later pass.

## Upstream items

- **Library:** none. Nothing here needs `TestStrip`, `Sim` or the kit's secrets helper changed.
- **Standard:** none.

## Deferred carry-overs

From `docs/test-sim/2026-12-09/`:

- the P8, P10, P13 and P19 state words, now TS-9;
- R5, now TS-10;
- a simulator, now TS-11.

Each keeps its reason.

## Claude's open-decision calls

1. **Scenario names.** There are none: no simulator (TS-11).
2. **State words.** No new state word (*Not taken*). `/pgfe test` keeps `on` and `off`.
3. **TS-1's lead-in key and placement.** `L.BLOCKED_TOOLTIP_PREVIEW`, on the General tab under the
   switch.
4. **Smoke IDs.** New rows: BLOCK-8 (TS-1), BLOCK-9 (TS-2), TEST-9 (TS-5). Steps go into the
   unsigned BLOCK-5 (TS-4) and SKIN-61 (TS-6), whose Results are already blank, so no sign-off is
   lost.
5. **TS-5's home.** `tests/test_presets.lua`.
6. **TS-7's reach.** Every person literal moves. The real realms stay in the normalization case only.
