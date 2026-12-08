# In-client smoke tests (review 2026-12-08)

This checklist is for what only the client can verify, after the changes in `02_PROPOSED_CHANGES.md` land. The headless suites already ran in the review's measurement block.

**Pre-flight (shell, once):**
- `~/.claude/dev-copilot/bin/ka0s-bounded lua5.1 tests/run.lua`: expect 604 passed, 1 skipped (595 before these changes).
- `~/.claude/dev-copilot/bin/ka0s-bounded luacheck .`: expect 0 / 0.

**Pre-flight (client):**
- Retail 12.1.5, Interface `120105`. Installed: **Premade Groups Filter** (v7.6.2 or later) and this addon. **PremadeRegions** is not installed unless a step says so.
- A character at max level with season Mythic+ data (at least one timed key helps), on a US or EU realm.
- `/console scriptErrors 1`, plus BugSack if available. Open the debug console with `/pgfe debug on`.

## Per-change tests

### C-01: an inline comment refuses Apply (F-001)
- **Setup:** open the Group Finder → Dungeons, so PGF's dialog shows and the panel shows under it. In PGF's Advanced Filter Expression type `mprating >= 0 -- note`, then click elsewhere so PGF commits it.
- **Steps:** 1. Click **Apply** on the panel. 2. Type `/pgfe apply`. 3. Move the comment onto its own line (`-- note` on line 1, `mprating >= 0` on line 2) and press **Apply**.
- **Expected:** for steps 1 and 2, one chat line `[PGFE] Your Advanced Filter Expression has a -- comment after code…`, no `[pgfe] begin` block added, and no PGF syntax-error popup. For step 3, `Applied: …`, the block is written, results filter, and no popup.
- **Pass:** no PGF error popup in any step, and the expression text is unchanged after steps 1 and 2.

### C-02: visibility behaves exactly as before (F-002)
- **Steps:** 1. Open the Group Finder → Dungeons: the panel shows docked under PGF. 2. Minimize PGF's dialog: the panel hides. Maximize: it shows. 3. Switch PGF to another category (Raids): the panel hides. 4. `/pgfe test` with the Group Finder closed: the panel shows alone, centered. 5. Open the Group Finder → Dungeons: it docks. Close the finder: it shows alone again. 6. `/pgfe disable`: it hides. `/pgfe enable`: it is back where step 5 left it. 7. `/pgfe test off`.
- **Pass:** every step matches, and the debug console shows one `[Panel] shown` / `hidden` / `shown alone (test mode)` line per change, with no repeats.

### C-03: Reset all settings through the library (F-003)
- **Setup:** change three settings: untick *Show region tags*, set a region color, and turn test mode on.
- **Steps:** 1. Settings → Ka0s Premade Groups Filter Extension → General → **Defaults** → confirm. 2. Repeat via `/pgfe resetall`. 3. Repeat via the Master controls *Reset all settings* button.
- **Expected:** after each, every setting is back to default, test mode is off, and the minimap button keeps its shown/hidden state. The debug console shows **one** `[Set] reset profile '<name>' to defaults (N rows)` line per reset. Any open settings page shows the defaults without reopening.
- **Pass:** all three routes give the same result and a single log line each.

### C-04: the panel split changes nothing visible (F-004)
- **Steps:** open the panel docked. Hover every control: each tooltip appears beside the panel. Use every dropdown (regions, playstyle, composition, presets). Save as / Save / Delete a preset. Collapse and expand via the chevron and via the title strip. Switch skin (`/pgfe skin`) to WoW Default and back to Ka0s Default.
- **Pass:** no Lua error, every control works, and the panel repaints on the skin switch.

### C-05: season events with the panel hidden (F-005)
- **Steps:** build the panel once (open Dungeons), then close the Group Finder. Complete or deplete a key, or `/reload`, so season events fire. Reopen Dungeons.
- **Expected:** the readout shows the updated best levels on reopen, and Smart's level is current.
- **Pass:** the readout is correct on show, with no Lua error.

### C-06: README / data-flow wording (F-006)
- **Steps:** tick two dungeons by hand in PGF, press **Apply** (targeting on), then **Clear**.
- **Expected:** the expression returns to your text, and the dungeon ticks stay as Apply set them, as the README now says.

### C-07: comment-only change
- Nothing to do in the client.

### C-08: Clear in combat (F-008)
- **Steps:** enter combat (target dummy), press **Clear** and type `/pgfe clear`.
- **Expected:** `[PGFE] Cannot clear in combat.`, and nothing changes.

### C-09: brand constant (F-009)
- **Steps:** check the brand on the settings category, the launcher tooltip, the debug console title, and the line `/pgfe disable` then `/pgfe test` prints.
- **Pass:** every surface reads "Ka0s Premade Groups Filter Extension".

### C-10: `[Init]` version (F-010)
- **Steps:** `/pgfe debug on`, `/reload`, read the `[Init]` line, then `/pgfe version`.
- **Pass:** both show the TOC's `## Version`.

### C-11: region tags (F-011)
- **Steps:** search M+ groups: each row carries a colored region tag (or a `?` for an unknown realm). Open your own listing and check that applicants are tagged. Install PremadeRegions and `/reload`: only one tag per row (PremadeRegions'). Uninstall it again.
- **Pass:** the tags are unchanged from before the change.

### C-12: preset selection deleted elsewhere (F-012)
- **Steps:** on character A, save preset `X` and select it. On character B, delete `X`. Log back to A and open the panel.
- **Expected:** the dropdown reads *Presets* (no selection), and Save/Delete are disabled.

### C-13: skin notice held in combat (F-013)
- **Setup:** an account where the one-time skin notice is unclaimed. To reproduce, clear `db.global.skinNotice` in every Ka0s addon's SavedVariables offline.
- **Steps:** `/reload` while in combat with a dummy, stay in combat for 15 s, then leave combat.
- **Expected:** nothing shows during combat. The notice or picker shows once, right after combat ends. Repeat with `/pgfe disable` typed during combat: nothing shows after combat.

### C-14: degraded install (F-014)
- **Setup:** a test copy of the addon with `libs/LibKa0s` renamed away. This is a packaging-fault simulation only, never shipped.
- **Steps:** `/pgfe disable`, then `/pgfe apply`.
- **Expected:** the disabled line naming `/pgfe enable`, and nothing written to PGF.

## Cross-addon (in-client half, from the review's clean source-level pass)
- With several roster addons loaded, type each addon's root (`/pgfe`, `/premadegroupsfilterextension`, and each sibling's) and confirm each reaches its own addon.
- Open Settings → AddOns and confirm each Ka0s addon appears exactly once, and each multi-page addon's pages appear once each.

## Regression suite
- `/reload` cleanly, then log in on a fresh profile. The first-run skin picker shows once, defaults populate, and there is no Lua error.
- ADDON_LOADED → PLAYER_LOGIN → PLAYER_ENTERING_WORLD with no errors, and the debug console's `[Init]` line lists `PGF seams ok` and all four hooks `true`.
- Enter and leave combat with the Group Finder open: no `Interface action failed because of an AddOn`.
- Switch profile, copy profile and reset profile: the panel's collapsed state and the skin follow the profile.
- Settings panel: toggle every General-page option once, including the Region tags pickers and the Skin tab.
- `/pgfe diagnostics` writes the report to the console.

## Performance spot-checks
The addon holds the performance-§12 exemption and wires no `/pgfe perf`. The perf claims in C-05 and C-11 are verified offline by `tests/perf.lua`, compared within one run. Optionally, in the client, run `/run collectgarbage("count")` before and after ten Group Finder searches with the panel hidden vs. shown, as orientation only.

## Sign-off

| ID | Tested? | Pass/Fail | Notes |
|---|---|---|---|
| C-01 | | | |
| C-02 | | | |
| C-03 | | | |
| C-04 | | | |
| C-05 | | | |
| C-06 | | | |
| C-07 | n/a | | comment only |
| C-08 | | | |
| C-09 | | | |
| C-10 | | | |
| C-11 | | | |
| C-12 | | | |
| C-13 | | | |
| C-14 | | | |
