# 02 Coverage: PremadeGroupsFilterExtension test mode and sim data, 2026-12-14

Focus: the 2026-12-13 batch features (01, *Focus area*). Rows come from `01_INVENTORY.md` 1.1.

**Columns.** Each row is marked against these sources:

- **T**: the test mode, meaning the panel alone, drawing live data.
- **P**: a one-shot preview, meaning a preview line in the settings canvas.
- **K**: the suites.
- **M**: the smoke rows.

There is no unlock preview (U) and no simulator (S), so those columns are omitted. The addon is
Retail only, so there is one client column.

**Marks.** As the command defines them:

| Mark | Meaning |
|---|---|
| `T` | The test mode draws the row. |
| `P` | A one-shot preview draws it. |
| `K` | Only a headless case covers it. |
| `M` | A smoke row covers it. |
| `—` | Not covered. |
| `n/a` | The source cannot apply, with the reason in the notes. |

**`T (live)`.** A row marked `T (live)` is drawn by the test mode only because the mode draws live
data: the player sees it if their own state already holds it. A `T (live)` row with no `K` in test
mode and no `M` in test mode is **unpinned**. No case or row would notice if the test mode stopped
drawing it, so it is listed with its fix.

## Leader blocklist

| # | Row | T | P | K | M |
|---|---|---|---|---|---|
| B1 | Menu: *Block leader (PGFE)* | n/a¹ | — | `K:test_blocklist:115` | `M:BLOCK-1` |
| B2 | Menu: *Unblock leader (PGFE)* | n/a¹ | — | `K:test_blocklist:115` | `M:BLOCK-1` |
| B3 | No entry (no leader, no resultID, stood down) | n/a¹ | — | `K:test_blocklist:134` | — |
| B4 | The group leaves at once; skipped in combat | n/a¹ | — | `K:test_blocklist:103` | `M:BLOCK-1`, `M:BLOCK-6` |
| B5 | Tooltip line, its text | n/a¹ | — | `K:test_blocklist:153` | `M:BLOCK-2` |
| B5b | Tooltip line, its look (`sem.bad`, or plain) | n/a¹ | **—** | **—** (text only) | `M:BLOCK-2` (live listing only) |
| B6 | Line with *Hide* off, group still listed | n/a¹ | — | `K:test_blocklist:153` | `M:BLOCK-2` |
| B7 | Protected leader name (menu, tooltip, env, `Key`) | n/a¹ | — | `K:test_blocklist:79`, `:134` (table shape only³) | — |
| B8 | *Hide blocked leaders* switch | n/a² | — | `K:test_blocklist:79` | `M:BLOCK-1`, `M:BLOCK-7` |
| B9 | Page: General tab, switch, note, Defaults | n/a² | — | `K:test_blocklist:224`, `:261` | `M:BLOCK-4` |
| B10 | List tab **empty**: count 0, the empty-state line | n/a² | — | **—** | **—** |
| B11 | List tab typical | n/a² | — | `K:test_blocklist:238` | `M:BLOCK-4` |
| B12 | List tab **long** (scrolls, sorted, the count) | n/a² | — | **—** (sort only, `:70`) | **—** |
| B13 | **Non-ASCII** or long leader name | n/a¹ | — | **—** | **—** |
| B14 | `/pgfe block`, `unblock`, the usage line | n/a | — | `K:test_blocklist:169` | `M:BLOCK-3` |
| B15 | `/pgfe blocklist`, empty and listed | n/a | — | `K:test_blocklist:189` | `M:BLOCK-3` |
| B16 | Diagnostics line | n/a | — | `K:test_blocklist:275` | `M:BLOCK-7` |
| B17 | Stood down: no entry, no line, verbs refused | n/a | — | `K:test_blocklist:134`; `K:test_disabled` | `M:BLOCK-3` |
| B18 | Reset all and Defaults keep the list | n/a² | — | `K:test_blocklist:261` | `M:BLOCK-4` |
| B19 | Another category with `not pgfe_blocked` typed | n/a¹ | — | — | `M:BLOCK-6` |

Notes:

1. **Blizzard's frames.** The menu, the tooltip and the result list are Blizzard's Group Finder
   frames over `C_LFGList` results. A test mode or simulator would have to fabricate search results
   or a `resultID` for them:
   - feeding `C_LFGList`-owned frames taints (events-frames-taint);
   - a made-up `resultID` handed to `C_LFGList.GetSearchResultInfo` is an invented id reaching a
     client read (preview-mode, the invented-id bullet).

   The panel the test mode shows draws nothing of the blocklist. So `T` cannot apply. A static stand-in
   can: the Region tags tab's preview line is the precedent (TS-2 of 2026-12-09).
2. **The settings canvas.** The Blocked Leaders page is a settings page, the player's own list drawn
   live, outside the test mode. A preview drawn there is not a display (preview-mode, the marker
   bullet's *Two cases are outside the rule*), so it owes no marker.
3. **The table shape.** The `SECRET` stand-in is a table, and the `type(...) ~= "string"` guard
   refuses it before `NS.IsConcatSafe` runs (01, 1.5). A client secret string passes the `type` guard.

## Presets with PGF's own Dungeons settings

| # | Row | T | P | K | M |
|---|---|---|---|---|---|
| R1 | Save on Dungeons stores the PGF part | n/a⁴ | — | `K:test_presets:175` | `M:APPLY-33` |
| R2 | Load restores PGF's rows, ticks, expression | n/a⁴ | — | `K:test_presets:175` | `M:APPLY-33` |
| R3 | The user's expression only, no doubled block | n/a⁴ | — | `K:test_presets:205`, `:217` | `M:APPLY-33` |
| R4 | The player's picks, not Apply's; the snapshot dropped | n/a⁴ | — | `K:test_presets:245` | `M:APPLY-33` |
| R5 | One note per skip: off Dungeons / combat / missing / older / damaged | n/a⁴ | — | `K:test_presets:301`, `:328`, `:283`, `:257`, `:217` | `M:APPLY-33` (off Dungeons, combat, older) |
| R6 | Minimized on Dungeons | n/a⁴ | — | `K:test_presets:315` | `M:APPLY-33` |
| R7 | **Save and Load on the panel alone in test mode**, PGF's dialog closed | `T (live)`, **unpinned** | — | **—** | **—** |
| R8 | The part survives a reload | n/a⁴ | — | `K:test_presets:340` | `M:APPLY-33` |

4. **PGF's rows draw only in PGF's dialog.** Opening that dialog on Dungeons docks the panel and ends
   the alone view. So the PGF half of a preset is seen docked, and the test mode can show only the
   extension half and the chat note (R7).

## EllesmereUI checkbox accent

| # | Row | T | P | K | M |
|---|---|---|---|---|---|
| A1 | Checked box: ring and square | `T (live)`⁵, **unpinned alone** | — | `K:test_skin_eui:264` (docked) | `M:SKIN-61` (docked) |
| A2 | Unchecked box: neither | `T (live)`⁵ | — | `K:test_skin_eui:283` | `M:SKIN-61` |
| A3 | Live accent change | `T (live)`⁵ | — | `K:test_skin_eui:294` | `M:SKIN-61` |
| A4 | Gate closed: no ring | `T (live)`⁵ | — | `K:test_skin_eui:302`, `:312` | `M:SKIN-61` |
| A5 | Square snapped at the drawn scale, **alone at the dialog's effective scale** included | `T (live)`⁵, **unpinned** | — | `K:test_skin_eui:324` (docked scale) | **—** |
| A6 | Skin picker preview of the `eui` source | n/a⁶ | n/a⁶ | — | — |

5. **Only with the gate open.** The test mode draws these only for a player whose EllesmereUI and
   PGF's EllesmereUI skin are loaded, which is the feature's own gate. The panel alone runs
   `Panel.Refresh` and therefore `Accent.Sync` (`modules/Panel.lua:489-490`). No case or row checks
   the alone path.
6. **No live preview of `eui`.** The `eui` source takes effect only after a reload (skinning, the
   one-way reload rule), so neither the picker nor a preview can show it live.

## Totals (Retail, the one client)

| | Rows |
|---|---|
| All focus rows | **34** |
| Covered by `T` or `P` (player-visible before meeting it live) | **6** (R7, A1-A5, all `T (live)`; R7, A1 alone and A5 unpinned) |
| `K` and/or `M` only, no `T`/`P` | **23** |
| `—` gap (no `T`, `P`, `K` or `M` that shows the state) | **4** (B5b, B10, B12, B13) |
| `K` on a weaker shape (protected name, table only) | 1 (B7, counted in the 23) |
| `n/a` for every source | 1 (A6) |

Before the batch none of these rows existed. The test mode itself is unchanged and stays fully covered
for its own surface (`docs/test-sim/2026-12-09/`).

## Event-driven features with no scenario step

There is no simulator. Each new event-driven feature, and why no step drives it:

| Feature | Why no scenario step | Proposed stand-in |
|---|---|---|
| **E7.** A block takes the leader's groups off the list at once | The group list is Blizzard's `C_LFGList` results. A seam over `NS.Compat` cannot fabricate them without tainting Blizzard's frames or handing an invented `resultID` to the client (preview-mode, the invented-id bullet). | `K:test_blocklist:103`, `M:BLOCK-1` |
| **E8.** Hovering a blocked leader's listing adds *Blocked by PGFE* | The tooltip is Blizzard's, filled by `LFGListUtil_SetSearchEntryTooltip` over a real `resultID` | **TS-1**: a preview line on the Blocked Leaders page, drawn by the hook's own function |
| **E9.** The right-click menu offers Block or Unblock | Blizzard's `Menu` over a real search entry | `K:test_blocklist:115`, `M:BLOCK-1` |
| **E10.** An EllesmereUI accent change recolors the rings | It needs EllesmereUI's own options. The test mode already shows it live where the gate holds | `K:test_skin_eui:294`, `M:SKIN-61`, and **TS-6** for the panel alone |

These four rows belong in `docs/testing.md` → *Test mode and simulator* (TS-8). preview-mode's
*Kept current at every release*, *Coverage*, asks the list to say why.

## Standards check (v2.132.0)

| Rule | Finding |
|---|---|
| preview-mode, the marker bullet and *Where the strip sits* | **Compliant.** None of the three features adds a surface the test mode shows. The panel alone keeps its strip (TS-1 of 2026-12-09) and the mode word when collapsed. The accent ring is drawn inside the panel's check buttons and does not touch the strip (`LEVEL.ACCENT_RING` over the button). The Blocked Leaders page and the proposed preview line (TS-1) are in the settings canvas, outside the rule. No #97, no #118. |
| preview-mode, the invented-id bullet | **Compliant.** No test data, preview or proposed fix names a game-content id. TS-1's preview line is text alone. The rejected alternative (a sample search entry) would break this rule; see the note on Blizzard's frames above. |
| preview-mode, *Sample characters* rules 1-6 | **Compliant for shipped code.** No sample person is drawn, and TS-1 draws none. `tests/test_sample_names.lua` guards it. **SHOULD, not met:** `tests/test_blocklist.lua` pairs real-looking names with real realms (`Bob-Frostmourne`, `Amy-Kazzak`). The rule's fixture SHOULD asks them to move to the convention (TS-7). #128 n/a (no list). |
| preview-mode, the simulator | **n/a** (a MAY; none ships). #112 and #126 n/a. |
| preview-mode, *Kept current at every release*, *Coverage* | **Owed at the next release.** The batch added three features since the 2.0.0 answer. E7-E10 have no step and are not yet in the scenario list's "why not" table (TS-8). This bundle and its Phase 2b commits are the evidence for that release's *Refreshed* answer. |
| preview-mode, *Kept current*, *Currency* and *Fidelity* | **Current.** No test data names content. The test mode's render path is unchanged and still reads every field (`Panel.Refresh`). |
| preview-mode, the test mode's lifetime, and options-ui-§15 | **Compliant**, unchanged: session-only, ended by combat and refused in it, ended by Reset all. The Master controls box is unchanged. |
| savedvariables | **Recorded, not a finding.** On the panel alone, *Save as* and picking a preset write `global.presets` and, with PGFE-27, PGF's dialog state. The test mode draws **live** data by ruling (R7-PG), so these are the player's own acts, not a sample written to SavedVariables. TS-5 pins what they do. |
| slash-commands | **Compliant.** `block`, `unblock` and `blocklist` are feature verbs, refused while stood down (`K:test_blocklist:134`, `M:BLOCK-3`). The `test` verb is unchanged. |
| events-frames-taint | **Compliant.** `Menu.ModifyMenu` and the `hooksecurefunc` tooltip post-hook are installed at file load. Nothing is sent. The test mode sends nothing. |
| localization | **Compliant.** TS-1's lead-in goes through `L`, and the line is the existing `L.TOOLTIP_BLOCKED`. |
| testing | **Depth owed.** The protected-name cases use the table shape (TS-3). The empty, long and non-ASCII states have no case (TS-2, TS-4). The test-mode paths of presets and the accent have no case (TS-5, TS-6). New cases regenerate `docs/test-cases.md` and the README badge. |
| documentation | `docs/testing.md`'s *Test mode and simulator* paragraph needs these changes (TS-8): TEST-1 to TEST-7 becomes TEST-1 to TEST-8, and then TEST-9 once TS-5 adds it, plus the E7-E10 rows. `docs/test-sim/` is already registered. |
