# 02 — Deviations: Ka0s Premade Groups Filter Extension

Audited against **Ka0s WoW Addon Standard v2.127.0 (2026-12-07)** at commit `ec9ef44`. The prefix is
**`PGE`**, reused from `docs/audits/2026-10-09/` and `docs/audits/2026-10-10/`. Recurring deviations
keep their IDs, and new ones start at PGE-30. Evidence ids (`E<n>`) point into `03_EVIDENCE.md`.

## Tally, with its basis

Grades are **impact**, not rule strength (AUDIT.md step 5). The **headline** counts root deviations
only. Dependents (`derived from <ID>`) are left out of the headline and out of the root MUST count.

The seven recorded deviations (PGE-R01, R03–R08) are accepted and counted nowhere. The closed
deviations are listed at the end and are not counted either.

| | High | Medium | Low | Info | Total |
|---|---|---|---|---|---|
| **Headline (roots only)** | 0 | 1 | 10 | 0 | **11** |
| Total including dependents | 0 | 1 | 10 | 1 | **12** |

| MUST failures | High | Medium | Low | Info | Total |
|---|---|---|---|---|---|
| **Headline (roots only)** | 0 | 1 | 8 | 0 | **9** |
| Including dependents | 0 | 1 | 8 | 1 | **10** |

- **Root MUST failures (9):** PGE-05, -12, -30, -32, -33, -34, -35, -38 and -39.
- **Root SHOULDs (2):** PGE-36 and -37.
- **Dependent (1):** PGE-31, derived from PGE-30. It fails a MUST and is graded Info.

**Verdict: minor deviations.** No user can hit an error or lose a setting today. The one Medium is
the skin notice's combat retry, a `C_Timer.After` that the stand-down cannot cancel. The known
instance is named in slash-commands-§7 since v2.127.0. The rest is structure, docs, the test
suite's last two gaps and the stale release record.

**Since 2026-10-10:**

- **Fourteen roots closed.** PGE-04, -06, -10, -11, -13, -15, -16, -18, -20, -21, -23, -24, -25
  and -27. Four dependents closed with them: PGE-07, -08 and -28 under PGE-06, and PGE-26, now
  inside PGE-R06.
- **Four roots ratified** as register rows: PGE-02 → R03, PGE-03 → R04, PGE-09 → R05 and
  PGE-17/-19 → R06.
- **Retired:** PGE-29, because v2.127.0 widened slash-commands-§7's carve-out to name
  `EllesmereUI.RegisterSkin`. PGE-R02 retired with the EllesmereUI bridge.
- **Carried:** PGE-05, narrowed to two gaps, and PGE-12, which graduates to a root now that PGE-11
  is closed.
- **New:** PGE-30 to -39.

**Every issue is closed**: #4–#19 and #25 are `state:done`. No open issue tracks any finding
below.

## Recorded deviations (accepted, not counted)

Each row was checked for three things: the rule it cites is unchanged, its re-check trigger has
not fired, and its evidence ids resolve (E1).

| ID | Rule | What | Register row | Status |
|---|---|---|---|---|
| PGE-R01 | `library-stack-§6`, `toc-file-§1` | Hard `## Dependencies: PremadeGroupsFilter`; the addon reads and writes PGF state and hooks PGF's env builder | `docs/ARCHITECTURE.md:572`, Decided 2026-10-09 | **Accepted.** The trigger ("PGF ships a public API, or the standard gains an extension-addon rule") has not fired. The spec it cites resolves. |
| PGE-R03 | `architecture-§5` | `char.filters` and `profile.panelCollapsed` are written by the panel's controls outside the seam; every writer is named | `docs/ARCHITECTURE.md:573`, Decided 2026-10-10 (owner) | **Accepted.** Issue #10 (closed `state:done`) and the 2026-10-10 PGE-02 resolve. The trigger has not fired: no row and no CLI path addresses them, and LibKa0s-Schema has no char root. |
| PGE-R04 | `architecture-§4`, anti-patterns #19 | No message bus across seven feature modules; ordered direct calls | `docs/ARCHITECTURE.md:574`, Decided 2026-10-10 (owner) | **Accepted.** Issue #10 and PGE-03 resolve. The trigger has not fired. |
| PGE-R05 | `performance-§12` | No perf harness wired; offline `tests/perf.lua` ships | `docs/ARCHITECTURE.md:577`, Decided 2026-10-10 (owner) | **Accepted**, with one caveat filed as **PGE-38**: the row's own Why says "no timer of any kind", and the tree has two `C_Timer.After` sites. The skin notice retry re-arms every 5 s while combat lasts. Whether that is the "repeating ticker" in the trigger is the owner's call, and PGE-30's fix (a cancelable one-shot, or a combat-end edge) makes the question moot. |
| PGE-R06 | `standalone-windows`; `library-stack-§8`; `options-ui-§15` | The attached panel is built on PGF's dialog template and painted by the skin; it carries no General visibility row | `docs/ARCHITECTURE.md:575`, Decided 2026-10-10, with clauses of 2026-10-30 and 2026-11-04 | **Accepted.** Issue #18 and PGE-17, -19 and -26 resolve. The trigger has not fired: the panel is not movable, stores no geometry, and is shown alone only in the session-only test mode. |
| PGE-R07 | `frame-layering-§1` | The panel takes PGF's FULLSCREEN dialog strata and draws over the Settings panel and the console | `docs/ARCHITECTURE.md:576`, Decided 2026-10-24 (owner, item 030) | **Accepted.** The trigger "the DebugLog descriptor gains a `strata` field" has not fired: `grep -n strata libs/LibKa0s/DebugLog*.lua` is empty. Its evidence "item 030 analysis PRE-S05" resolves to `Ka0sAddonsCommonTasks/docs/2026-10-24-KEYBINDS_LAYOUT_STRATA/inputs/strata/PremadeGroupsFilterExtension.md`. That file is outside this repo, and the row should name the path (an observation, no entry). |
| PGE-R08 | `standalone-windows` (*Which marks a window owes*) | The docked panel carries no close mark | `docs/ARCHITECTURE.md:578`, owner waiver 2026-11-19 | **Accepted.** `Ka0sAddonsCommonTasks/docs/2026-11-19-ADOPTION_FEEDBACK/` exists. The trigger has not fired. The row's `modules/Panel.lua:954-956` citation has drifted (PGE-37). |

## Deviations

| ID | Section | Grade | MUST/SHOULD | Description | Fix direction |
|---|---|---|---|---|---|
| **PGE-30** | `slash-commands-§7` (*What MUST stand down*, the one-shot `C_Timer.After` bullet) | **Medium** | MUST | **New (v2.127.0 rule).** The skin notice's combat retry is armed with `C_Timer.After(NOTICE_RETRY, …)` (`core/SkinSetup.lua:382-387`). That call returns no handle, so the stand-down cannot cancel it. A retry armed in combat wakes after `/pgfe disable` and runs `NS.MaybeShowSkinNotice`. Its stood-down branch calls `O.SkinNotice(nil, noticeStore, true)` (`:377`), whose store can write `db.global.skinNotice` (`:369`; `docs/schema.md:60`: "including while stood down"). The callback also re-arms itself every 5 s while combat lasts. This is the measured case the standard names (E6). It is reachable only while a notice version is pending and the player is in combat, so it is Medium and not High. | Arm the retry on a cancelable `C_Timer.NewTimer`, or replace it with a `PLAYER_REGEN_ENABLED` edge on the AceEvent object (which also closes PGE-32's second site). Cancel or unregister it in `NS.STAND_DOWN`. Add a `test_disabled` case: notice refused for combat, then disable, advance the kit clock, and assert no timer, no write and no print. |
| PGE-31 | `slash-commands-§7` (same bullet) | Info | MUST | **derived from PGE-30.** The Options descriptor's color-drag throttle `scheduleTimer` is `C_Timer.After(delay, fn)` (`settings/OptionsSetup.lua:128-131`). Its 50 ms callback commits the player's own drag, so the write is a player write. It can outlive a stand-down only if the player disables within 50 ms of a drag step. Same remedy family as PGE-30. | Return a cancelable `C_Timer.NewTimer` from `scheduleTimer` and cancel any pending one in `NS.STAND_DOWN`. Or record why a 50 ms player-act throttle is out of the bullet's reach. |
| **PGE-32** | `events-frames-taint-§1` (*An addon that embeds AceEvent-3.0 gets no such carve-out*) | Low | MUST | **New.** The addon embeds AceEvent (`core/PGFE.lua:9`) but carries two private event frames. One is the test mode's combat watch: `combatWatch = CreateFrame("Frame")` registers `PLAYER_REGEN_DISABLED` (`modules/Panel.lua:1226`, `:1229`). The other is the skin picker's combat retry: `pickerTarget = _G.CreateFrame("Frame")` registers `PLAYER_REGEN_ENABLED` (`core/SkinSetup.lua:342`, `:348`). Both are fully unregistered at stand-down, and `## Event Subscriptions` lists both. But the boundary-watcher carve-out is only for an addon that embeds no AceEvent, so each is "the per-module event frame the first bullet forbids". No register row exists (E7). | Move both registrations onto the AceEvent object (`NS.addon:RegisterEvent("PLAYER_REGEN_DISABLED", …)` through `NS.SafeRegisterEvent`, and the same for `_ENABLED`) with named methods, and unregister them on the same paths. Keep the two in separate methods so neither clobbers a future feature row for the same event. Update `## Event Subscriptions` and `docs/performance.md`'s sweep rows. |
| **PGE-05** | `slash-commands-§7` (*The conformance test every addon ships*), `testing-§12` | Low | MUST | **Carried, narrowed.** `tests/test_disabled.lua` now walks all ten steps, with `red under:` comments on steps 3, 6 and 10. Two gaps remain. **(a) Step 6's reach:** every `m.__fireUnconditional` return is discarded (`:173`, `:176`). The feature events are also reached by calling their handlers directly (`:174`), which is the sanctioned alternative. But the combat-entry fire, `PLAYER_REGEN_DISABLED` at `NS.addon` (`:176`), reaches no handler and nothing else reaches it. Its zero-writes result proves nothing. The registrations that do carry that event, the test-mode combat watch (PGE-32), are never in `R_on`, because step 1 runs with test mode off. **(b) Step 7's perf half:** the addon implements the feature-verb SHOULD (`apply`, `clear`, `test` and `skin` refuse, `:270-289`), so the suite owes the perf-hold-alone dispatch asserting `Not available during a performance capture.`. It has none, which is PGE-12's untested half (E8). | (a) Assert `>= 1` per fire, or drop the bare `PLAYER_REGEN_DISABLED` fire. Add a case that turns test mode on, disables, then fires `PLAYER_REGEN_DISABLED` at the combat watch (or at its AceEvent method once PGE-32 lands), asserting reach plus three zeros. (b) Add the step-7 perf-alone dispatch after PGE-12. |
| **PGE-12** | `slash-commands-§7` (*Which refusal, by hold*) | Low | MUST | **Carried, graduated to a root** (its root PGE-11 closed). The Slash descriptor picks the refusal from a bare stood-down check: `isEnabled = function() return not NS.IsStoodDown() end` (`settings/Slash.lua:136`). Under the `perf` hold alone the dispatcher would print the disabled line naming `/pgfe enable`, which the rule forbids "once it refuses at all". No production path takes the `perf` hold (performance-§12 exemption), so no user reaches it today (E8). | Read the hold: `isEnabled = function() return not (NS.Lifecycle and NS.Lifecycle:IsHeld(NS.HOLD_DISABLED)) end`, plus the perf line from one helper. Or record in the register that, with no perf harness, the refusal reads the latch until the harness is wired. Pin it in step 7 (PGE-05 b). |
| **PGE-33** | `automated-tests-§3` (*The release gate*), `automated-tests-§4`, anti-pattern #51 | Low | MUST | **New.** The record is stale and the tree would not pass the release gate. The newest bundle, `20261104-042256`, measured `ba5a536`, 73 commits behind HEAD: 1 warning, max CCN 18, `modules/Panel.lua` at 1192 lines. Today's sighted run reads **3 warnings, max CCN 21**. `Panel.UpdateVisibility` is CCN 21 (`modules/Panel.lua:1273`), dense guarding from `and`/`or` chains plus one branch on `alone`/`f.alone`, not tangled flow. The others are `build` at CCN 16 (`tests/loader.lua:163`) and `extent` at CCN 18 (`tests/test_skin.lua:214`, dispositioned "Peel next" and not peeled). `modules/Panel.lua` is now 1359 lines, on notice. A tag cut today would fail `suites.complexity.warnings == 0` (E10). | Refactor `Panel.UpdateVisibility` (split the docked/alone decision and the dock-width bookkeeping into named locals), peel `extent` as its disposition says, and split `tests/loader.lua`'s `build`. Then cut a fresh automated-test record. Plan the row-builder split of `modules/Panel.lua` before it nears 1500. |
| **PGE-34** | `clients-§2`, `documentation-§1` (item 2, supported-clients line) | Low | MUST | **New.** A single-client addon MUST record why it is single-client in the README's supported-clients sentence and in `docs/ARCHITECTURE.md`, in the per-client feature table's place. `README.md:9` says "Retail only." and goes straight to the description. `docs/ARCHITECTURE.md:36` says "Retail only (`## Interface: 120105`)". Neither gives a reason, such as Premade Groups Filter and the Mythic+ Group Finder not existing on WoW Forever (E11). | Add the one-sentence reason after "Retail only." in the README, through the de-AI pass, and a short Retail-only paragraph in `## Module Map` (or `module-map.md`) in place of the per-client table. |
| **PGE-35** | `documentation-§3` (Tier 2, *Not applicable is a valid state, and it MUST be stated*) | Low | MUST | **New.** `### Conditional` (`docs/ARCHITECTURE.md:535-546`) has no row for three Tier 2 docs whose triggers have not fired. `known-limitations.md` is not owed: Known Limitations is about 32 lines. `taint.md` is not owed: Taint Notes is about 33 lines. `forever-probes.md` is not owed: Clients is `Retail`, a v2.127.0 doc. All three are silently absent rather than recorded *Not applicable*. Also, the `midnight-quirks.md` row's trigger still reads "Always (documentation-§3)" (`:543`). Since v2.117.0 the trigger is "Clients includes Retail" (E12). | Add three *Not applicable* rows, each carrying its trigger, and re-word the midnight-quirks trigger to "Clients value `Retail` (client-quirks-§1)". |
| **PGE-36** | `documentation-§3` (*`ARCHITECTURE.md` is a hub*, the ~400-line SHOULD) | Low | SHOULD | **New.** The hub is **585 lines**. Every mandated section is under ~60 lines, so no spill MUST fires. The bulk is non-mandated topic detail held in the hub: *Contracts later tasks build on* (`:48-66`), *PGF seams* (`:270-298`), *EllesmereUI seams* (`:300-338`), *The title-bar marks* (`:340-373`), *Tooltip placement* (`:375-401`), *Frame layering* (`:403-429`), *Injected variables* (`:431-450`) and *Expression block format* (`:452-482`) (E12). | Move the eight sections into Tier 3 docs (for example `pgf-seams.md`, `panel-chrome.md`, `expression-block.md`), or into `data-flow.md` where they are pipeline. Leave a one-line summary and a link, and register each in `### Addon-specific`. |
| **PGE-37** | `documentation-§6` (*Citing the repo's own code, and counting its own tree*) | Low | SHOULD | **New.** There is one present-tense in-repo `path:line` citation in a live doc: `docs/ARCHITECTURE.md:578` cites `modules/Panel.lua:954-956` for the hidden close. Those lines are now `guardTip`, and the code it means is `:969-971`. Some own-tree counts carry no date or member list: `docs/ARCHITECTURE.md:540` "17 commands in `NS.COMMANDS`", `:545` "6 shims" and `:577` "six `NS.FEATURE_EVENTS` rows"; `docs/performance.md:44` "three registration sites" and `:49` "6 `NS.FEATURE_EVENTS` rows"; `docs/testing.md:34` "six feature events". The sweep's command and its 16 hits, a superset that includes member-naming counts, are in E13. | Cite `buildMarks` (`modules/Panel.lua`) by symbol. Date or list the counts ("as measured on 2026-12-08", or name the verbs). `/dev-copilot:sync-docs` does both once. |
| **PGE-38** | `documentation-§5`, `audit-review-history` (register evidence) | Low | MUST | **New.** The performance-§12 register row's Why (`docs/ARCHITECTURE.md:577`) still says "no timer of any kind (AceTimer removed, C-35)" over a "sweep at `2c86d49`". The tree has two `C_Timer.After` sites (`core/SkinSetup.lua:384`, `settings/OptionsSetup.lua:129`), and `docs/performance.md:39-45`, the exemption's own committed sweep, names both. The register and its evidence page disagree (E14). | Re-word the Why to match `docs/performance.md`'s sweep and re-stamp its commit. After PGE-30, re-read the trigger against the fixed retry. |
| **PGE-39** | `options-ui-§21` (*Offsets, positions, limits*: "'Maximum ...' in full, never 'Max ...'") | Low | MUST | **New (owed from the addon's next release after v2.88.0; none has shipped since 1.0.0).** The attached panel's row label reads `L.MAX_AGE = "Max group age"` (`locales/enUS.lua:163`), drawn at `modules/Panel.lua:606`. AUDIT.md's §21 sweep covers `modules/` and `locales/` as well as `settings/` (E15). | Rename the label to "Maximum group age" (and the key, if desired) before the next release, and update `docs/settings-panel.md` and the smoke text that quote it. |

## Closed since 2026-10-10 (not counted)

| ID | Rule | Evidence it is closed |
|---|---|---|
| PGE-02 | `architecture-§5` | Ratified: register row `docs/ARCHITECTURE.md:573` (PGE-R03). |
| PGE-03 | `architecture-§4` | Ratified: register row `:574` (PGE-R04). |
| PGE-04 | `debug-logging-§8` | Issue #11 `state:done`. `NS.Debug*` lines now in `modules/Apply.lua` (7), `modules/Presets.lua` (6), `modules/EnvInject.lua` (2) and `modules/Panel.lua` (2) (E5 count). |
| PGE-06, -07, -08, -28 | `toc-file-§5` | Every addon line annotated (`PremadeGroupsFilterExtension.toc:38-128`). `test_toc_paths` green. |
| PGE-09 | `performance-§9` | Ratified exemption (PGE-R05). |
| PGE-10 | `options-ui-§12`, `launcher-§3` | `tests/test_reset.lua` (issue #13 `state:done`). |
| PGE-11 | `launcher-§1/§2` | `isEnabled` reads `NS.SchemaRuntime.Get("enabled")` (`core/LauncherSetup.lua:58`), pinned by `tests/test_disabled.lua:424-431`. |
| PGE-13 | `layout-§4` | The logos are `premadegroupsfilterextension.logo.*` (TOC `:8`). |
| PGE-15 | `documentation-§7` | `DEPENDENCIES.md` names Python 3 for `tools/realm_map_diff.py`. |
| PGE-16 | `localization-§1` | Issue #17 `state:done`. The literal sweep finds only brand and skin proper nouns (E5). |
| PGE-17, -19, -26 | `standalone-windows`, `options-ui-§15`, `library-stack-§8` | Ratified (PGE-R06). |
| PGE-18 | `audit-review-history` | The labels match the palette (E16). |
| PGE-20 | `library-stack-§3` | AceTimer removed (C-35). The TOC has no AceTimer line. |
| PGE-21 | roster | The row is present in `standards/ADDONS.md`. |
| PGE-23 | `options-ui-§15` | `filtersActive` and `showRegionTags` moved to their own Filters and Region tags tabs (`settings/Panel.lua:92-120`). |
| PGE-24 | `automated-tests-§3` | Kit 68. The runner reports `crashedFiles`, and today's run measured with no crash (E10). The new staleness is PGE-33. |
| PGE-25 | `debug-logging-§9` | `modules/EUISkin.lua` retired. There is no hand-rolled memo (E5). |
| PGE-27 | `options-ui-§19` | The `SetScript` swap is restored in the box's release (`settings/Panel.lua:261-287`). |
| PGE-29 | `slash-commands-§7` (Info) | v2.127.0 names `EllesmereUI.RegisterSkin` in the one-way carve-out. |
| PGE-R02 | `library-stack-§6` | The bridge was retired (PG-06). The row is gone from the register, and no `EllesmereUIDB` read remains. |

## Checked and compliant (not entries)

- **Vendoring.** Both `diff -r` checks against tag v1.124.1 are clean (icons only). The provenance
  and icons lines are in `CLAUDE.md` only. The sound subset is none. The re-vendor store has 0
  unrecorded tags.
- **Line endings.** The body is identical to the canonical client-bound one, with 0 strays.
  `test_eol` is wired.
- **Packaging.** Checks (a), (b) and (c) print nothing.
- **README cheap checks.** All pass, with one exception (PGE-34).
- **Docs map.** Four tables, no orphan, no dangling row. Tier 1 is complete. The quirks block is
  identical at v2.127.0. The superpowers pair is correctly shaped.
- **Disabled state.** One latch and real unregistration. The one-way registrations gate their
  bodies. Every verb answers while disabled. The launcher grays *Test mode* and keeps *Enabled*.
  Steps 1–4 and 8–10 of the suite are covered.
- **Diagnostics.** One row and no alias. It is live while disabled through `LIVE_VERBS`, both forms
  are dispatched by the suite, and it opts into logging.
- **LibKa0s descriptors.** Every one is given `debug`, and the Launcher descriptor also passes
  `debugAtEnable`.
- **Event registration.** Through `SafeRegisterEvent`, with a rejected list.
- **Hooks.** Both Blizzard hooks are present in wow-ui-source `live`. events-frames-taint-§10:
  the addon drives no Blizzard handler. Its clicks call PGF's `RefreshButton:Click()`, `SetFocus`
  on the search box, and `StaticPopup_Show` for its own `StaticPopupDialogs` entries, which is the
  client's API for an addon's own dialog.
- **Chat sends.** There are no chat senders (§11).
- **Bus literals.** None.
- **Frame layering.** No literal strata and no absolute frame level. `NS.Constants.LAYERS` is used.
- **Close buttons.** The wrapper only (`core/CoreSetup.lua:93`).
- **Settings window.** No host `OpenToCategory` and no page lock.
- **Panel tabs and settings content.**
  - Master controls is frameless, composed, and has no label rewrite.
  - Region colors are palette swatches.
  - No reorder arrows, no media picker and no keybinding code.
- **Skinning.** Adopted. The registration is at file load. The defaults are `ignorePanel` true,
  `ignoreFonts` false and `outline` `hud`. The Skin tab is last, and `skin` comes after `config`.
  There is no `EllesmereUIDB` read and no `stockDefault`.
- **Tooltips.** Only `ANCHOR_NONE` owners, placed through `LibKa0s-Tooltip-1.0`.
- **Sample names.** None typed.
- **Lint.** The scope is correct and there is no top-level `ignore`.
- **Tests.** Green, and the badge equals the inventory.
- **Logo.** The TGA header checks out (128×128, type 2, 32-bit).
- **`X-Curse-Project-ID`.** A real published id.
- **Clients.** The Retail TOC shape. No `WOW_PROJECT_`, `GetBuildInfo` or Forever token.
