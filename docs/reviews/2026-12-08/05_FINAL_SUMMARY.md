# Final summary (review 2026-12-08), written assuming every check in `03_SMOKE_TESTS.md` passed

## Headline
This cycle fixes the one way Apply could break a working Premade Groups Filter setup: a player's own expression ending in a `-- comment`. Apply now refuses it with a message instead of writing an expression PGF cannot parse. The cycle also clears the release complexity gate, takes `modules/Panel.lua` out of the on-notice band by moving the row builders into their own file, and hands *Reset all settings* back to the library's single implementation. It then tidies ten smaller items: a Clear-specific combat line, honest Clear wording, one brand constant, the `[Init]` version, cheaper row tags, a pure preset getter, one combat-end deferral, a degraded-path guard, and two stale test comments.

## Counts
Critical fixed: 0, High fixed: 1, Medium fixed: 3, Low fixed: 10. Nothing is deferred.

## Changes by theme

### T1. Never hand PGF an expression it cannot parse
- **What changed:** Apply refuses when the player's expression, as PGF joins it, holds a `--` comment after code, and prints how to fix it.
- **Why it mattered:** PGF joins lines with spaces, so the comment swallowed the extension's closing `)`. PGF then showed a syntax error and stopped filtering.
- **Findings / changes:** F-001 / C-01.
- **Files:** `modules/Expression.lua`, `modules/Apply.lua`, `locales/enUS.lua`, `tests/test_expression.lua`, `tests/test_apply.lua`.

### T2. Release gate and panel split
- **What changed:** `Panel.UpdateVisibility`, the test loader's `build` and `test_skin`'s `extent` were peeled under CCN 16, the first of them behind a new characterization case. The panel's row builders moved to `modules/PanelRows.lua`.
- **Why it mattered:** the tag is gated on zero functions above CCN 15, and `modules/Panel.lua` had grown from 1192 to 1359 lines toward the 1500-line cap.
- **Findings / changes:** F-002, F-004 / C-02, C-04.
- **Files:** `modules/Panel.lua`, `modules/PanelRows.lua`, `PremadeGroupsFilterExtension.toc`, `tests/loader.lua`, `tests/test_skin.lua`, `tests/test_testmode.lua`, `docs/module-map.md`, `docs/ARCHITECTURE.md`.

### T3. One reset implementation
- **What changed:** *Reset all settings* runs LibKa0s-Options' `O.RestoreAllDefaults`. The host's counted profile reset is its `resetProfile` seam, and the helper copy can no longer shadow a library member.
- **Why it mattered:** a silently overridden library function means library fixes never arrive, and nothing goes red to say so.
- **Findings / changes:** F-003 / C-03.
- **Files:** `settings/Schema.lua`, `settings/OptionsSetup.lua`, `tests/test_reset.lua`.

### T4. Pay for the panel only when it is on screen
- **What changed:** season events read the season once and skip a hidden panel's readout. Row tags probe a name once and cache the player's realm.
- **Why it mattered:** this is cheaper work on rare events and on every Group Finder row paint.
- **Findings / changes:** F-005, F-011 / C-05, C-11.
- **Files:** `modules/Panel.lua` / `modules/PanelRows.lua`, `modules/Filters.lua`, `modules/Regions.lua`, `modules/RegionTags.lua`, `tests/perf.lua`.

### T5. Small correctness and hygiene
- **What changed:** README and data-flow describe Clear accurately. The two red-under comments are current. A refused Clear says "Cannot clear in combat." The brand is one `NS.BRAND`. `[Init]` reads `NS.Version()`. `Presets.GetSelected` writes nothing. The skin notice waits on `PLAYER_REGEN_ENABLED` and is dropped at stand-down. The degraded dispatcher refuses feature verbs while disabled.
- **Findings / changes:** F-006 to F-010, F-012 to F-014 / C-06 to C-10, C-12 to C-14.
- **Files:** `README.md`, `docs/data-flow.md`, `docs/performance.md`, `tests/test_disabled.lua`, `core/CoreSetup.lua`, `core/DebugLogSetup.lua`, `core/LauncherSetup.lua`, `core/SkinSetup.lua`, `core/PGFE.lua`, `settings/OptionsSetup.lua`, `settings/Panel.lua`, `settings/SchemaSetup.lua`, `settings/Slash.lua`, `modules/Presets.lua`, and their tests.

## API / behavior changes
- **New refusal:** Apply and `/pgfe apply` refuse with `MSG_COMMENT` when the player's expression holds a `--` comment after code.
- **New message:** `MSG_COMBAT_CLEAR` ("Cannot clear in combat.") for a refused Clear.
- **Reset all** sweeps the session rows (test mode, debug console) before the profile reset, then refreshes every settings panel structurally. The visible result is unchanged.
- **New locale keys:** `MSG_COMMENT`, `MSG_COMBAT_CLEAR`. No key was renamed or removed.
- No slash verb, setting path, default or SavedVariables shape changed.

## Saved-variable / migration notes
None. `NS.SCHEMA_VERSION` stays 3.

## Deprecated-API migrations
None.

## Performance impact
Fill this from the post-change `tests/perf.lua` run, compared within that one run against a pre-change run on the same machine. The review's baseline is `combatEvents` CHALLENGE_MODE_* at 34 API calls per event, and `searchRowPaint` / `applicantRowPaint` at 5.20 calls and about 161 B per row.

## Test and complexity movement
- **Pass count:** 595 → 604 (1 skip unchanged). `docs/test-cases.md` and the README `[tests]` badge moved in each commit that added cases.
- **Watch list (`docs/automated-tests/RESULTS.md`, regenerated at the next release, not here):** CCN warnings are expected to go 3 → 0, `modules/Panel.lua` to leave the 1000–1500 band, and `extent`'s "Peel next" disposition to be retired.

## Known follow-ups
- None deferred from this review.
- The collection's LibKa0s split (19 consumers at v1.124.1, TradeCraft at v1.127.0, LootHistory at v1.128.0) closes when this branch's re-vendor sweep reaches this addon. That is a `/dev-copilot:wow-revendor-libka0s` task, not a finding here.

## Verification evidence
- `docs/reviews/2026-12-08/03_SMOKE_TESTS.md`, with the sign-off table filled.
- The commit range on the owner-chosen branch (`04_EXECUTION_PLAN.md` commit list).

## Suggested commit message / PR description
```
Review 2026-12-08: expression safety, release gate, one reset path

- Apply refuses a PGF expression whose joined form holds a -- comment, instead of
  writing one PGF cannot parse (F-001).
- Peel Panel.UpdateVisibility, tests/loader build and test_skin extent under CCN 16;
  move the panel's row builders to modules/PanelRows.lua (F-002, F-004).
- Reset all settings runs LibKa0s-Options' O.RestoreAllDefaults; the helper copy no
  longer shadows library members (F-003).
- One season read per event and no hidden-panel readout; one concat probe per row tag
  (F-005, F-011).
- Hygiene: Clear wording, red-under citations, "Cannot clear in combat", NS.BRAND,
  [Init] version, pure preset getter, skin notice on PLAYER_REGEN_ENABLED, degraded
  dispatcher guard (F-006..F-010, F-012..F-014).

Tests: 595 -> 604 passing (1 skip). Review bundle: docs/reviews/2026-12-08/.
```
