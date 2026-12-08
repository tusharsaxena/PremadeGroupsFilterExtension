# Proposed changes: Ka0s Premade Groups Filter Extension (2026-12-08)

The standard resolved for this review is **v2.127.0** (2026-12-07). I read it from the sibling checkout `../WowAddonStandards` at `969d90b`. The tree was clean, and HEAD equals `origin/master` per `git ls-remote`. No network fetch was needed.

Finding IDs refer to `01_FINDINGS.md`. **No change below targets `libs/` or `tests/_kit/`.**

## HLD: themes

### T1. Never hand PGF an expression it cannot parse (F-001)
The managed block's whole contract is that the player's text is kept intact and still decides. PGF joins lines with spaces before `loadstring`, so a `--` anywhere in the joined player text comments out everything after it, including the extension's closing `)`.

- **Chosen:** detect a comment outside a string literal in the joined (normalized) player text, and refuse Apply with a message that names the cause. This uses the same refusal-before-write path as `damaged` / `toolong`.
- **Rejected:** stripping or rewriting the player's comment. README:87 promises "Does it change anything I typed…? No", and the strip/restore round trip would no longer be exact.
- **Rejected:** reordering to `( user ) and ( ours )`. The `)` still has to follow the player's text, so the same failure moves one token over.
- **Rejected:** leaving the wrapper's `)` off. That makes the expression unbalanced in every case.

### T2. Clear the release gate and stop the panel file's growth (F-002, F-004)
`modules/Panel.lua` is the one shipped file on notice, and it holds the one shipped function above CCN 15.

- **Peel `Panel.UpdateVisibility`** by removing decisions, not relocating them (anti-pattern #52). Its CCN is mostly `and`/`or` defaulting.
- **Split the row builders** into `modules/PanelRows.lua`. That is the split the watch list's own disposition named (layout-§1).
- **Rejected:** a complexity gate on commits (automated-tests-§3). The gate stays at the tag.
- **Rejected:** a split along "small helpers" lines. Rows vs. frame/layout/paint/test-mode is the cohesion boundary already visible in the file's section banners.

### T3. One reset implementation: the library's (F-003)
Hand the reset back to `O.RestoreAllDefaults`, and keep the host's row counting through the descriptor's `resetProfile`, which the library calls at exactly the moment the host's own copy does today. Then make the helper copy in `settings/OptionsSetup.lua` refuse to overwrite a library member.

- **Rejected:** keeping the host copy and "syncing" it. That is anti-pattern #47.
- If the library ever lacks a hook the host needs, the direction is an additive descriptor field upstream (library-stack-§7). None is needed today: `resetProfile`, `skipRestoreAll`, `bulkBegin` and `bulkEnd` already exist.

### T4. Pay for the panel only when it is on screen (F-005, F-011)
- Read the season once per event, and skip the hidden panel's readout (Refresh on show rebuilds it).
- Resolve a row's region with one concat probe, and cache the player's realm name for the session.

### T5. Small correctness and hygiene (F-006 to F-010, F-012 to F-014)
Honest README wording for Clear, current red-under citations, a Clear-specific combat line, one brand constant, `NS.Version()` in the `[Init]` line, a pure preset getter, one combat-end deferral in SkinSetup, and a stand-down guard on the degraded dispatcher's feature verbs.

## Upstream change-set

None. No `[upstream]` finding was raised.

## LLD: change-set

### C-01: refuse an expression whose joined form carries a comment (F-001)
- **Files:** `modules/Expression.lua` (Merge), `modules/Apply.lua` (`EXPR_MSG`), `locales/enUS.lua` (one new key), `tests/test_expression.lua`, `tests/test_apply.lua`.
- **Sketch:**
  ```lua
  -- modules/Expression.lua
  -- True when `joined` (Normalize's output, PGF's own join) holds `--` outside a quoted string:
  -- PGF loadstrings the joined line, so such a comment swallows everything after it.
  function Expression.HasInlineComment(joined)
      local i, n, quote = 1, #joined, nil
      while i <= n do
          local c = joined:sub(i, i)
          if quote then
              if c == "\\" then i = i + 1 elseif c == quote then quote = nil end
          elseif c == '"' or c == "'" then quote = c
          elseif c == "-" and joined:sub(i + 1, i + 1) == "-" then return true end
          i = i + 1
      end
      return false
  end
  -- in Merge, after Strip succeeds and before building `out`:
  --   if #clauses > 0 and Expression.HasInlineComment(Expression.Normalize(user)) then
  --       return nil, "comment" end
  ```
  `modules/Apply.lua`: `EXPR_MSG = { damaged = "MSG_DAMAGED", toolong = "MSG_TOOLONG", comment = "MSG_COMMENT" }`.
  `locales/enUS.lua`: `L.MSG_COMMENT = "Your Advanced Filter Expression has a -- comment after code on a line; move it onto a line of its own, then Apply again. Nothing was applied."` (US English, localization-§5).
- **Clear is unaffected.** With `#clauses == 0`, Merge returns the stripped user text, which was already the player's own.
- **Risk:** a `--` inside a long-bracket string (`[[…]]`) would refuse falsely. PGF expressions are boolean conditions with no string literals in practice, so the false positive is a refusal with a clear message, never a corrupt write.
- **Tests (+2 cases):** `expression: user text with a trailing -- comment refuses ("comment"), text untouched` and `apply: an inline comment in the user's text refuses Apply with MSG_COMMENT, nothing written`, each with `-- red under: drop the HasInlineComment check in Merge`. `docs/test-cases.md` and the README `[tests]` badge move in the **same commit** (testing-§7).
- **Standards:** this is the existing refusal-before-write shape (no new seam), and the new string goes through `NS.L`.

### C-02: peel the three functions above CCN 15 (F-002)
- **Files:** `modules/Panel.lua` (`Panel.UpdateVisibility`), `tests/loader.lua` (`build`), `tests/test_skin.lua` (`extent`), and a new characterization case in `tests/test_testmode.lua`.
- **First, before touching the function (testing-§13):** add a characterization case pinning `UpdateVisibility`'s four outcomes: docked shown, alone shown, hidden while stood down, and re-docked when the dialog takes over from test mode.
- **Sketch** (decisions removed, not relocated, with no table built per call):
  ```lua
  local VIS_WORD = { docked = "shown", alone = "shown alone (test mode)", none = "hidden" } -- file scope
  local function placement()          -- "docked" | "alone" | "none"
      if dialogShowsPanel() then return "docked" end
      if testMode and not stoodDown() then return "alone" end
      return "none"
  end
  function Panel.UpdateVisibility()
      local where = placement()
      if where ~= "none" and not Panel.frame then Panel.Create() end
      local f = Panel.frame
      if not f then return end
      local dialog = NS.Bridge.GetDialog()
      if where == "alone" then
          if not f.alone then standAlone(f, dialog) end
      elseif f.alone then
          dock(f, dialog)
      end
      if where == "docked" then rememberDockedWidth(f, dialog) end
      f:SetShown(where ~= "none")
      NS.DebugChanged("panel.vis", "Panel", VIS_WORD[where])
      if where ~= "none" then Panel.Refresh() end
  end
  ```
  `tests/loader.lua` `build`: hoist the skin-default injection and the per-source load into two named locals (`applyDefaultSkin(mock, key)` and `loadSource(src, env, NS, opts)`). `tests/test_skin.lua` `extent`: carry out the watch list's own disposition (hoist the TOP/BOTTOM/middle classification and the height completion).
- **Expected movement:** watch list warnings 3 → 0. Max CCN should drop below 16. The next release run confirms this; nothing is regenerated here.
- **Tests:** +1 case (the characterization). Inventory and badge move in the same commit.

### C-03: route Reset all through the library (F-003)
- **Files:** `settings/Schema.lua`, `settings/OptionsSetup.lua`, `tests/test_reset.lua` (assertions only, no case removed).
- **Sketch:**
  ```lua
  -- settings/Schema.lua: the counted profile reset, named for what it is; no RestoreAllDefaults here.
  function Settings.ResetProfileCounted()
      local db = PGFE.db
      if not (db and db.ResetProfile) then return end
      local ok, err = pcall(S.ResetCounted, function() db:ResetProfile() end, notGlobal)
      if not ok then
          NS.Debug("Set", "reset profile '%s' to defaults (stopped by an error)", db:GetCurrentProfile())
          error(err, 0)
      end
  end
  -- settings/OptionsSetup.lua descriptor:
  --   resetProfile = Settings.ResetProfileCounted,
  --   skipRestoreAll = Settings.VetoedFromResetAll,   -- kept: belt and braces, per the library
  --   bulkBegin / bulkEnd unchanged
  -- copy loop: never shadow a library member
  for k, v in pairs(host) do
      if O[k] == nil then O[k] = v else NS.Debug("Init", "host helper %s left to the library", k) end
  end
  -- degraded arm (OptionsSetup.lua:91): H.RestoreAllDefaults = function()
  --     Settings.ResetProfileCounted(); <session rows' ApplyDefault, as today> end
  ```
  `/pgfe resetall` and the popups keep calling `Helpers.RestoreAllDefaults`, which now resolves to the library's.
- **Behavior delta:** the library sweeps the session rows (`state.testMode`, `state.debugConsole`) **before** the profile reset rather than after, then runs `O.RefreshAllPanels()`. `OnProfileReset`'s single `[Set] reset profile … (N rows)` line is unchanged (`ConsumeResetCount`), and debug-logging-§10's one line stays one line.
- **Risk:** `tests/test_reset.lua` may pin the old order. If so, update the assertion to the library's documented order, cite this change, and never delete the case.
- **Standards:** options-ui-§12 (a global reset is a profile reset), anti-pattern #47, library-stack-§7.

### C-04: split the row builders out of `modules/Panel.lua` (F-004)
- **Files:** a new `modules/PanelRows.lua` and the TOC (one line, directly above `modules\Panel.lua`, with a `LOAD-BEARING` comment saying it publishes `NS.PanelRows`, which Panel.lua takes at file scope). Move these from Panel.lua: the small builders, the readout, the row builders, the dropdowns, the multi-selects, the presets, and the apply/clear/copy box (today's banners "small builders" through "apply / clear / copy box", roughly lines 192–828). `docs/module-map.md` and `docs/ARCHITECTURE.md` module table get the new row.
- **Shape:** `NS.PanelRows.BUILDERS` (the ordered list) plus the few hooks the frame needs back (`updateReadout`, `updateRange`, `setCopyEnabled`, `dimText`). Panel.lua keeps the frame, layout/collapse, paint, test mode and events. It moves under 1000 lines and leaves the on-notice band.
- **Risk:** this is a mechanical move only, with no behavior change smuggled in. The whole suite (595 cases) must stay green with no test edits. `test_toc_paths` checks the new TOC comment path.
- **Expected movement:** the watch list's band table loses its only row at the next release run.

### C-05: one season read per event, and no hidden-panel readout (F-005)
- **Files:** `modules/Panel.lua` (`OnPanelSeasonData`), `modules/Filters.lua` (`ApplySmartLevel(dungeons)` takes an optional pre-read list), `tests/perf.lua` (a hidden-panel arm on `combatEvents`).
- **Sketch:** `local dungeons = NS.Season.GetDungeons(); NS.Filters.ApplySmartLevel(dungeons); if f and f:IsShown() then … updateReadout(f, dungeons) end`. `Panel.Refresh`, which runs on every show, already rebuilds the readout.
- **Measurement that shows it worked:** `combatEvents`' per-event API count for the three season events (34 today) should fall to the season read alone with the panel hidden. Compare within one run.
- **Tests:** +1 case (`panel: a season event with the panel hidden writes the smart level and leaves the readout alone`).

### C-06: say what Clear does (F-006)
- **Files:** `README.md` (lines 48-49), `docs/data-flow.md` (the Clear step). Text: "**Clear** takes the extension's block back out of the advanced filter and leaves your own text alone; the dungeon checkboxes stay as Apply left them."
- **Rejected:** snapshotting and restoring the player's checkboxes. That adds a third state store with unclear ownership when the player edits ticks between Apply and Clear.

### C-07: correct the two red-under citations (F-007)
- **File:** `tests/test_disabled.lua:193` → `modules/RegionTags.lua:58`, and `:423` → `core/LauncherSetup.lua:58`. Comment-only, so the count does not move.

### C-08: a Clear-specific combat line (F-008)
- **Files:** `modules/Apply.lua` (`precheck(combatKey)`: Run passes `"MSG_COMBAT"`, Clear passes `"MSG_COMBAT_CLEAR"`), `locales/enUS.lua` (`L.MSG_COMBAT_CLEAR = "Cannot clear in combat."`), and a +1 case in `tests/test_apply.lua`.

### C-09: one brand constant (F-009)
- **Files:** `core/CoreSetup.lua` publishes `NS.BRAND = "Ka0s Premade Groups Filter Extension"` (first core file, after locales). The other eight sites read it: `core/DebugLogSetup.lua`, `core/LauncherSetup.lua`, `core/SkinSetup.lua`, `settings/OptionsSetup.lua`, `settings/Panel.lua`, `settings/SchemaSetup.lua`, `settings/Slash.lua` ×2. `locales/enUS.lua:75` `L.PANEL_TITLE` stays a locale key, because it is a displayed, localizable title. Count: unchanged.

### C-10: the `[Init]` line reads the TOC version (F-010)
- **File:** `core/PGFE.lua:190`: `tostring(NS.Version())`. **+1 case** in `tests/test_setup.lua`: a TOC version that differs from the literal shows in the `[Init]` line.

### C-11: one probe per row paint (F-011)
- **Files:** `modules/Regions.lua` (`Regions.Resolve(name)` → `portal, key`, one `IsConcatSafe`; the player's realm read once with `GetRealmName()` and cached), `modules/RegionTags.lua` (`Tag` uses `Resolve`). `GetRegion` stays as a thin wrapper for `EnvInject`.
- **Measurement:** `searchRowPaint` / `applicantRowPaint` api/iter (5.20 today) should drop by one. Compare within one run. Count: unchanged (existing regiontags cases cover it).

### C-12: a pure preset getter (F-012)
- **File:** `modules/Presets.lua`: `GetSelected` returns nil for a missing name **without writing**. The stale key is cleared by the next `Save`, `Load` or `Delete`. **+1 case:** `presets: a selection deleted elsewhere reads nil and writes nothing`.

### C-13: one combat-end deferral in SkinSetup (F-013)
- **File:** `core/SkinSetup.lua`: replace the `C_Timer.After(NOTICE_RETRY, …)` poll with the existing one-shot `PLAYER_REGEN_ENABLED` frame (`pickerTarget`), whose handler already re-enters `NS.MaybeShowSkinPicker()` (now the notice-first wrapper at `:393`). The stand-down's `dropPickerDeferral()` then cancels it too. `docs/performance.md`'s table row for the retry is updated in the same commit.
- **Tests:** +1 case: the notice held in combat registers `PLAYER_REGEN_ENABLED` and schedules no timer, and a stand-down unregisters it (`-- red under: restore the C_Timer retry`).

### C-14: the degraded dispatcher refuses feature verbs while stood down (F-014)
- **File:** `settings/Slash.lua` stub `OnSlash`: for `apply`, `clear`, `test` and `skin`, when `NS.IsStoodDown()`, print `Sl:DisabledLine()` and return. Live verbs keep answering (slash-commands-§7: the reserved verbs, `config` and the bare command answer while disabled). **+1 case**, loaded with LibKa0s-Slash genuinely skipped (`opts.skip`, testing-§8).

## Test-count movement

C-01 +2, C-02 +1, C-05 +1, C-08 +1, C-10 +1, C-12 +1, C-13 +1, C-14 +1, for an expected **595 → 604** passing (1 skip unchanged). Each commit moves `docs/test-cases.md` (regenerated by `--list`, never hand-edited) and the README badge with its own cases.

## Standards conformance (per change)

| Change | New deviation? | Rule that shaped it |
|---|---|---|
| C-01 | No | localization-§5 (US English string); refusal-before-write is the module's existing contract |
| C-02 | No | automated-tests-§3 (tag gate, not commit gate); testing-§13 (characterization first); anti-pattern #52 |
| C-03 | No | options-ui-§12; anti-pattern #47; library-stack-§7 (additive upstream if ever needed) |
| C-04 | No | layout-§1 (on-notice band, cap 1500); toc-file-§5 (TOC comment paths checked by `test_toc_paths`) |
| C-05, C-11 | No | performance-§9 (offline scenarios as evidence, compared within a run) |
| C-06, C-07 | No | none (documentation and comment accuracy) |
| C-08, C-10, C-12 | No | none beyond the existing seams |
| C-09 | No | none (maintainability; the localizable panel title stays an `NS.L` key) |
| C-13 | No | slash-commands-§7 (every timer canceled on stand-down) |
| C-14 | No | slash-commands-§7 (live verbs keep answering; feature verbs may refuse) |
