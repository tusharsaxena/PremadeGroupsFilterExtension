# 01 Inventory: PremadeGroupsFilterExtension test mode and sim data, 2026-12-14

Run: `/dev-copilot:wow-test-sim-mode-data`, Phase 1 and Phase 2a, on branch `feat/2026-12-14-test-sim` at
`8988e9a` (the merge of `feat/2026-12-13-issue-batch`), tree clean at start.

**Focus area:** the three features the 2026-12-13 issue batch added (merged 2026-12-14):

- **the leader blocklist** (PGFE-3, `2d3bba8`, GitHub #3): the *Block leader (PGFE)* menu entry, the
  Blocked Leaders page, `/pgfe block|unblock|blocklist`, and the *Blocked by PGFE* tooltip line;
- **presets that save PGF's own Dungeons settings** (PGFE-27, `7a71217`, GitHub #27);
- **the EllesmereUI checkbox accent** (PGFE-28, `486bc1b`, GitHub #28).

The inventory below still covers the whole addon, as the command asks. The matrix in `02_COVERAGE.md`
keeps only the focus rows. For every other surface, the rows of `docs/test-sim/2026-12-09/` stand as
that bundle left them after its fixes.

Inputs:

- **Standard:** Ka0s WoW Addon Standard **v2.132.0 (2026-12-14)**. It was read from the sibling
  `../WowAddonStandards` checkout, which was clean, with HEAD `8980ee5` equal to `git ls-remote origin
  master`. These sections were read by following `standards/STANDARDS.md`'s Sections list:
  - preview-mode, read whole;
  - options-ui, launcher, slash-commands, skinning, standalone-windows, frame-layering, compat, clients,
    client-quirks, forever-quirks, events-frames-taint, localization, savedvariables, library-stack,
    testing, automated-tests, documentation and anti-patterns, each read for the rules this bundle
    cites.
- **Library:** the `CLAUDE.md` provenance line names `LibKa0s v1.133.0`. `libs/LibKa0s/LibKa0s.xml`
  loads `Sim.lua`, but **the addon does not use the Sim major**. No file outside `libs/` names
  `LibKa0s-Sim-1.0`, `NewSeam`, `RunVerb`, `Sim.Sample` or `SampleCrowd` (the discovery grep, 1.2). So
  the host contract H1-H10 and the descriptor table bind nothing here, and no fix below draws a named
  person, so `Sim.Sample` is not needed either.
- **Clients:** `roster_clients.py PremadeGroupsFilterExtension` answers `retail`, so the matrix has
  one client column.
- **Deviations read:** `docs/ARCHITECTURE.md` → `## Documented deviations`. The two rows that touch the
  test mode are unchanged since 2026-12-09:
  - the panel is reparented to UIParent in the session-only test mode;
  - the panel has no close mark.

  No row touches the three focus features.
- **Earlier records:**
  - `docs/test-sim/2026-12-09/`, whose TS-1 to TS-3 are all done (its `04_PLAN.md` ledger), with these
    rows not taken: the P8, P10, P13 and P19 state words, R5, and a simulator.
  - The newest release record, `docs/automated-tests/20261210-234040/ANALYSIS.md`, answers
    `## Preview and simulation data`: **Refreshed**, citing that bundle.
  - The three focus features came after that release, so no release answer covers them yet.

## 1.1 What the addon draws (focus features)

### Leader blocklist (`modules/Blocklist.lua`, `settings/Blocklist.lua`)

| # | Feature or state | Source |
|---|---|---|
| B1 | The search entry's right-click menu: a divider, then *Block leader (PGFE)* | `modules/Blocklist.lua:208-217` `OnSearchEntryMenu` |
| B2 | The same menu, *Unblock leader (PGFE)* for a leader already listed | `modules/Blocklist.lua:212-216` |
| B3 | No entry: a nil, empty or protected leader name, no `resultID`, or the addon stood down | `modules/Blocklist.lua:195-203`, `:208-211` |
| B4 | The group leaves the shown results at once (`Bridge.Refilter`); in combat the refilter is skipped | `modules/Blocklist.lua:93-99`; `core/PGFBridge.lua:241-246` |
| B5 | The tooltip line *Blocked by PGFE*, its **text**, added after PGF's own lines, with the tooltip re-shown | `modules/Blocklist.lua:222-229` |
| B5b | The same line's **look**: the skin's `sem.bad` color, or plain when the skin leaves that token alone | `modules/Blocklist.lua:225-227` |
| B6 | The line with *Hide blocked leaders* off: the group stays listed and still carries the line | `modules/Blocklist.lua:82-90` |
| B7 | A protected (secret) leader name on the menu, the tooltip, the env value and `Key` | `modules/Blocklist.lua:44`, `:199` |
| B8 | *Hide blocked leaders* (profile `hideBlockedLeaders`): `pgfe_blocked` false while it is off | `modules/Blocklist.lua:82-90`; `settings/Blocklist.lua:28-34` |
| B9 | The Blocked Leaders page's General tab: the switch, the note, Defaults that keeps the list | `settings/Blocklist.lua:27-38`, `:127-142` |
| B10 | The Blocked leaders tab, **empty**: the count heading reads 0 and the empty-state line shows | `settings/Blocklist.lua:113-116` |
| B11 | The Blocked leaders tab, **typical**: the add line, then one line per leader (name, gray date, note box, Remove) | `settings/Blocklist.lua:73-118` |
| B12 | The Blocked leaders tab, **long**: more leaders than fit, so the tab scrolls; sorted by name; the count heading | `settings/Blocklist.lua:112-118`; `modules/Blocklist.lua:145-156` |
| B13 | A **non-ASCII** leader name (an accented capital) or a long name: matched, listed, sorted | `modules/Blocklist.lua:43-57` (byte-wise `lower`) |
| B14 | `/pgfe block Name-Realm [note]`, `/pgfe unblock`, the usage line, *already* and *not listed* | `settings/Slash.lua`; `modules/Blocklist.lua:166-191` |
| B15 | `/pgfe blocklist`: one chat line when empty, else a console report and one chat pointer | `settings/Slash.lua` |
| B16 | The diagnostics line `blocklist: entries=N hide= menu= tooltip=` | `modules/Diagnostics.lua` |
| B17 | Stood down: no menu entry, no tooltip line, verbs refused with the disabled line | `modules/Blocklist.lua:209`, `:223` |
| B18 | *Reset all settings* and the page's Defaults keep the account-wide list | `settings/Blocklist.lua:9-10`, `:129-133` |
| B19 | Another category: the player types `not pgfe_blocked` into PGF's advanced filter | `settings/Blocklist.lua:36-37` |

### Presets with PGF's own Dungeons settings (`modules/Presets.lua`, `core/PGFBridge.lua`)

| # | Feature or state | Source |
|---|---|---|
| R1 | Save on Dungeons stores `preset.pgf = { version, fields, dungeons, expression }` | `modules/Presets.lua:87-99`, `:116-131` |
| R2 | Load writes PGF's rows, ticks and expression back, then `Bridge.Commit` | `modules/Presets.lua:101-113`, `:133-152` |
| R3 | Only the user's part of the advanced filter is stored (the `[pgfe]` block stripped) | `modules/Presets.lua:94-97` |
| R4 | The player's own dungeon picks are stored while an Apply holds the snapshot, and a load drops the snapshot | `modules/Presets.lua:92`, `:109` |
| R5 | The one chat note per skip: not on Dungeons, combat at load, PGF missing, an older preset with no part, a damaged block | `modules/Presets.lua:79-85`, `:154-156`; `locales/enUS.lua:244-248` |
| R6 | Minimized on Dungeons: state written for PGF's next Init, no Init now | `core/PGFBridge.lua:216-222` |
| R7 | **Save and Load from the panel alone in test mode** (PGF's dialog closed): what the PGF part does, and which note prints | `modules/Presets.lua:79-85`; `core/PGFBridge.lua:100-103` |
| R8 | The part survives a reload | `modules/Presets.lua` (global store) |

### EllesmereUI checkbox accent (`modules/PanelAccent.lua`)

| # | Feature or state | Source |
|---|---|---|
| A1 | A checked box: a 1 px accent ring and a solid accent square, beside PGF's EllesmereUI skin | `modules/PanelAccent.lua:130-147` |
| A2 | An unchecked box: neither, only EllesmereUI's border | `modules/PanelAccent.lua:135` |
| A3 | A live EllesmereUI accent change recolors the ring and square | `modules/PanelAccent.lua:117-128`, `:139-147` |
| A4 | The gate is closed (PGF's EllesmereUI skin not loaded, EllesmereUI not painting, another source), so there is no ring | `modules/PanelAccent.lua:53-60` |
| A5 | The square snapped to whole pixels with the box's parity, at the scale the panel is drawn at, including the **panel alone at the dialog's effective scale** | `modules/PanelAccent.lua:71-78`, `:102-115` |
| A6 | The skin picker's preview of the EllesmereUI source | n/a: the `eui` source asks for a reload (skinning, the one-way reload rule), so the picker cannot preview it live |

### Event-driven features (focus)

In the player's words:

- **E7.** *I block a leader from the menu, the slash verb or the page, and their groups leave the list
  at once.* (`Blocklist.Add`, then `Bridge.Refilter`.)
- **E8.** *I hover a blocked leader's listing, and the tooltip ends with Blocked by PGFE.*
  (`LFGListUtil_SetSearchEntryTooltip` post-hook.)
- **E9.** *I right-click a listing, and the menu offers Block or Unblock.*
  (`Menu.ModifyMenu` on `MENU_LFG_FRAME_SEARCH_ENTRY`.)
- **E10.** *I change EllesmereUI's accent, and the panel's rings follow.* (The library's
  `OnLooksChanged` → `Panel.Refresh` → `Accent.Sync`.)

Loading a preset into PGF is a click, not an event, so it is not listed here.

## 1.2 Inventory of test and sim data (whole addon)

Discovery (tracked files outside `libs/`, `Libs/`, `tests/_kit/` and `docs/`):

- **The name pattern** lists `media/screenshots/showcase.json` and its renders (the showcase deck,
  `/dev-copilot:wow-screenshot-showcase`'s data, not drawn by the addon), `tests/test_sample_names.lua`,
  `tests/test_testmode.lua` and `tests/wow_mock.lua`.
- **The switch-and-builder grep**, outside `tests/`, hits only the test-mode wiring:
  - `core/LauncherSetup.lua:61`;
  - `core/SkinSetup.lua:252-307` (the picker's `PREVIEW` spec);
  - `core/WidgetsSetup.lua:27-51` (`NS.TestStrip`);
  - `modules/Panel.lua:153-186`, `:496-566`, `:670`;
  - `settings/Panel.lua:64-65`, `settings/Schema.lua:36-48` and `settings/Slash.lua:41`, `:233`.
- **Not found:** no `Mock*` data file, no builder, no `SAMPLE`, no `PLACEHOLDER` and no sample data
  set.
- **Not test or sim data:** none of the three focus commits added test or sim data, a preview or a
  state word.

### A. Test mode

Unchanged since `docs/test-sim/2026-12-09/` apart from its TS-1 strip (now present) and TEST-8's guard.

- **Switch.** The schema session row `state.testMode`, whose set is `Panel.SetTestMode`
  (`modules/Panel.lua:544`). It is reached by `/pgfe test [on|off]`, the Master controls box, the
  launcher pair and the skin picker's `spec.preview`.
- **What ends it.** Its own switch, combat start, *Reset all settings*, the stand-down, a reload, and
  the strip's right-click *End test mode* (`modules/Panel.lua:186`).
- **Surface.** The filter panel alone, centered, at the docked width and the dialog's effective
  scale, carrying the amber `TestStrip` under its title band, with the mode word in the collapsed
  title.
- **Data set.** **None.** The mode draws the player's **live** options, presets and readout through
  `Panel.Refresh`. Two things follow for the focus features:
  - **Presets row.** It is live on the panel alone. *Save as* and picking a preset run
    `Presets.Save` and `Presets.Load` as docked, so with PGFE-27 they now also read and write PGF's
    dialog state while that dialog is closed (R7).
  - **EllesmereUI accent.** `Panel.Refresh` ends in `Accent.Sync(f)` (`modules/Panel.lua:489-490`), so
    the panel alone wears the accent ring whenever the gate holds (A1-A5).
- **State words:** `on` and `off` only.
- **Not drawn on the panel:** the blocklist. Its surfaces are Blizzard's Group Finder menu and
  tooltip, and a settings page.

### B. Unlock preview

**None.** The panel is not movable (ratified row).

### C. Simulator

**None** (preview-mode's simulator is a MAY). There is no seam over `NS.Compat`, no descriptor, no
`sim` verb, no launcher *Sim mode* entry and no Master controls *Sim mode* box. `docs/testing.md` →
*Test mode and simulator* lists the event-driven features with no scenario step, and why. E7 to E10
are **not yet in that table** (02, *Event-driven features with no scenario step*).

### D. One-shot previews and showcases

- **The Region tags preview line** (`settings/Panel.lua:152-160`): every tag per portal, then the
  unknown realm's `?` (TS-2 of 2026-12-09). It is drawn in the settings canvas.
- **The skin picker's preview** is the test mode.
- **No preview** for the tooltip line (B5b), the menu entry, the Blocked leaders tab's empty or long
  states, or the preset notes.

### E. Sample people

**None in shipped code.** `tests/test_sample_names.lua:67` guards it. The blocklist page's add line
labels its box `Name-Realm` (a format hint, not a person).

**Test fixtures.** `tests/test_blocklist.lua` uses real-looking `Name-Realm` pairs on real realms:
`Bob-Frostmourne`, `Amy-Kazzak`, `zed-Kazzak` and `Bob-Azjol-Nerub`.

- **The normalization case** (`:27-43`) needs realms with punctuation and spaces (`Azjol-Nerub`, the
  realm map's own data).
- **The other cases** need no real realm.

preview-mode → *Sample characters* asks a fixture like these to move to the convention (a SHOULD).

### F. Suites (focus)

**`tests/test_blocklist.lua`, 15 cases:**

- `Key` normalization (`:27`); add, refuse and remove (`:45`); sort (`:70`);
- `pgfe_blocked` per result and the switch (`:79`); the managed clause (`:94`); the refilter, with
  combat (`:103`);
- the menu: Block then Unblock (`:115`), and no entry (`:134`);
- the tooltip line's **text** (`:153`);
- the slash verbs (`:169`, `:189`);
- the page's tabs (`:224`), its list tab (`:238`) and its Defaults (`:261`);
- the diagnostics line (`:275`).

**Gaps in these cases:**

- **No color assertion.** No case asserts the tooltip line's color (B5b).
- **No empty or long list on the tab.** No case draws the list tab empty or long (B10, B12).
- **No non-ASCII name** (B13).
- **The protected-name cases** (`:79`, `:134`) use a `SECRET` **table**. `leaderOf`'s and `Key`'s
  `type(...) ~= "string"` guard refuses a table before `NS.IsConcatSafe` runs, so the concat probe
  itself is never exercised (1.5).

**`tests/test_presets.lua`, 22 cases**, 12 of them for PGFE-27 (`:175-340`): round trip, expression
stripping, the damaged block, ticks by challenge-mode id, the Apply snapshot, the older preset, the
part kept off the options, PGF missing, off Dungeons, minimized, combat and reload. **None** runs
with the panel alone in test mode and PGF's dialog closed (R7).

**`tests/test_skin_eui.lua`, 23 cases**, six for PGFE-28 (`:264-324`): the ring and square, the ring
following the state, a live accent change, the gate closed, before the paint or on another source,
and the pixel snap. **All are docked.** None runs `Accent.Sync` on the panel alone, at the dialog's
effective scale (A5).

**`tests/test_testmode.lua`, 27 cases**, unchanged by the batch.

### G. Smoke rows (focus)

| ID | What | Result |
|---|---|---|
| BLOCK-1 | Block from the menu; the group leaves at once; Unblock | blank (owed) |
| BLOCK-2 | The tooltip line, in the skin's red | blank (owed) |
| BLOCK-3 | The slash verbs and `/pgfe blocklist` | blank (owed) |
| BLOCK-4 | The Blocked Leaders page, add, note, Remove, Defaults | blank (owed) |
| BLOCK-5 | Realm names with spaces, hyphens, apostrophes | blank (owed) |
| BLOCK-6 | Sign-up, combat, other categories | blank (owed) |
| BLOCK-7 | Diagnostics | blank (owed) |
| APPLY-33 | Presets carry PGF's Dungeons settings: save, load, minimized, Raids, combat, older preset, reload (all docked) | blank (owed) |
| SKIN-61 | The accent ring and square beside PGF's EllesmereUI skin (docked) | blank (owed) |
| TEST-1..8 | Test mode (none names a focus feature) | TEST-1, TEST-5 and TEST-7 pass (owner-marked 2026-12-10); TEST-2 to TEST-4 Passed (owner, 2026-11-04); TEST-6 and TEST-8 blank |

**Rows the focus features lack:**

- no row runs a preset or the accent on the panel alone in test mode;
- no row checks the Blocked leaders tab empty or long;
- no row checks a non-ASCII leader.

### H. Docs

- `README.md` covers the blocklist, presets and the skin paragraph.
- `docs/scope.md` and `docs/slash-dispatch.md` cover the `block`, `unblock` and `blocklist` rows.
- `docs/settings-panel.md` covers the Blocked Leaders page.
- `docs/ellesmereui-seams.md` covers the accent.
- `docs/testing.md` → *Test mode and simulator*:
  - it still says TEST-1 to TEST-7 (there are eight);
  - it has no row for E7 to E10.

## 1.4 The client split

Clients are `retail`, so there is one column.

- **Client hooks.** Both blocklist hooks are Retail 12.x seams, installed only when present
  (`modules/Blocklist.lua:233-242`).
- **Currency.** The focus features name no game content in any preview. The preset part stores
  challenge-mode ids **read from PGF's live rows**, never typed, and a stale id ticks nothing
  (`tests/test_presets.lua:231`). No id can go stale in test data, because there is none.

## 1.5 Secret values and combat

- **The test mode cannot show a combat state.** It is unchanged: refused in combat and ended at combat
  start.
- **Blocklist in Retail combat.**
  - **Protected names.** A leader name read from `C_LFGList.GetSearchResultInfo` may arrive
    protected. `leaderOf` and `Key` gate on `type(name) == "string"` and then on `NS.IsConcatSafe`
    before any `..`, `:match` or `:lower`.
  - **Today's cases are a weaker shape.** The cases feed a table (`SECRET`), which only the `type`
    guard meets. A client secret string answers `type() == "string"`, so the faithful headless shape
    is a plain string with `NS.IsConcatSafe` stubbed to answer false. That is the shape the 2026-12-09
    bundle ruled faithful for the region tags (`tests/test_regiontags.lua:97-104`, the kit header
    `tests/_kit/secrets.lua:31-41`).
  - **Marking.** The blocklist's protected-name paths are covered by `K` **on the table shape
    only**. They are marked `K`, with a P3 depth row (TS-3).
  - **Refilter.** It is skipped in combat (`K:test_blocklist:103`, `M:BLOCK-6`).
- **Presets in combat.** A load skips the PGF part with one note, and a save still reads it
  (`K:test_presets:328`, `M:APPLY-33`).
- **Accent in combat.** Nothing is secret. The ring follows `GetChecked` and a library color.
- **Restriction model.** None. Nothing in the focus features sends a message.

## 1.7 Baseline

Run on 2026-12-14 at `8988e9a` through `~/.claude/dev-copilot/bin/ka0s-bounded`, with output to the
session scratchpad:

| Gate | Result |
|---|---|
| `luacheck .` | **0 warnings / 0 errors** in 82 files |
| `lua tests/run.lua` (Retail) | **675 passed, 0 failed, 1 skipped** (676). The skip is the kit's diagnostics-contract opt-out case, as on 2026-12-09 |

The addon is Retail only, so there is no Forever run. The baseline is **green**.
