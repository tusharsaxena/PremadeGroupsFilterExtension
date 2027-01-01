# PremadeGroupsFilterExtension: version proposal, 2027-01-01

Base: 2.2.0 (TOC `## Version:` at 2.2.0-release). Level: minor. Proposed: **2.3.0**. The owner confirms it.

b31f2b6 sets the level: it adds the Tool window scale setting, which is new for the player. The helper says that commit adds
the keys `fade` and `toolScale`; the diff shows only `toolScale` is new (defaults/Profile.lua). Nothing breaking was found: no
saved setting and no slash command was removed or renamed, and the schema is still 3. The filters switch has a new label, and
its key, `filtersActive`, is the same. `proposal.flags` is empty. No level was raised or lowered.

| Commit | Level | Reason |
|---|---|---|
| 3ae217f Record release checklist 2027-01-01 | none | touches only paths .pkgmeta ignores |
| b1e3b4a Smoke tests: the open release checks passed, the owner's word 2027-01-01 | none | touches only paths .pkgmeta ignores |
| 12788ee Docs sync 2027-01-01: the tooltip line and what Clear and the filters switch put back | none | touches only paths .pkgmeta ignores |
| 9690188 Record release checklist 2027-01-01 | none | touches only paths .pkgmeta ignores |
| 6113eb3 Record automated tests 20270101-025814 for 2.3.0 | none | touches only paths .pkgmeta ignores |
| a8d2c2e Docs sync 2026-12-31, last pass: Enter blocks from either box, as the comment now says | patch | player files changed, nothing new named |
| 12d60d7 PGE-61: the docs count the panel's two number boxes, not three | none | touches only paths .pkgmeta ignores |
| 15f0af5 PGE-60: register the panel's two number boxes as an accepted deviation | none | touches only paths .pkgmeta ignores |
| 362dd19 Pre-release: the owner's answers to the last list, 2026-12-31 | none | touches only paths .pkgmeta ignores |
| 16297b9 Docs sync 2026-12-31, second pass: the two retired smoke rows named, one question | none | touches only paths .pkgmeta ignores |
| 5883fee Test and sim data 2026-12-31, second look: nothing to fix | none | touches only paths .pkgmeta ignores |
| 1102763 Debug coverage 2026-12-31, second check: nothing to fix | none | touches only paths .pkgmeta ignores |
| fc6b77a DC-1: the diagnostics report gives the versions of PGF and PremadeRegions | patch | player files changed, nothing new named |
| 4836f86 Settings review 2026-12-31, second bundle: nothing to change | none | touches only paths .pkgmeta ignores |
| c5e99a5 PGE-59: name the measured figures beside the blocklist ceilings | none | touches only paths .pkgmeta ignores |
| 0e20052 DEAD:modules/Blocklist.lua:Blocklist.Store: remove the unused export | patch | player files changed, nothing new named |
| 8aa84c9 Audit against standard v2.154.0: three low findings, two new | none | touches only paths .pkgmeta ignores |
| 860011b Docs: quirks catalog at standard v2.154.0 | none | touches only paths .pkgmeta ignores |
| 327555f Pre-release: the owner's answers to the second list, 2026-12-31 | none | touches only paths .pkgmeta ignores |
| 405d214 SB-SET: a blocked leader's note is a plain settings box again; LibKa0s v1.152.0 | patch | player files changed, nothing new named |
| a06db8b Pre-release: the Tool window scale answer is applied | none | touches only paths .pkgmeta ignores |
| fe88c38 README: name Tool window scale, and credit the dropdown arrows | patch | player files changed, nothing new named |
| ff33100 Docs sync 2026-12-31: five approved comments corrected, three docs match the code | patch | player files changed, nothing new named |
| 3aef80e Test and sim data 2026-12-31: the debug log and report are checked with the panel alone | patch | player files changed, nothing new named |
| 58da18d Debug coverage 2026-12-31: every main flow explains itself, one small question | none | touches only paths .pkgmeta ignores |
| c60fdf8 Close the debug coverage plan of 2026-12-30: every ruled row is built | none | touches only paths .pkgmeta ignores |
| 0bd5d58 DC-12 of 2026-12-30: list what is not traced, and the smoke rows for the debug changes | none | touches only paths .pkgmeta ignores |
| f62dd2e DC-11: log the refusals the addon decides itself | patch | player files changed, nothing new named |
| 88e22db DC-10: show the window, the filter and the season in the report | patch | player files changed, nothing new named |
| c3d50d0 DC-9: say when the skin picker is held, shown or queued | patch | player files changed, nothing new named |
| e98444a DC-8: hold two login lines until logging is on | patch | player files changed, nothing new named |
| c05fbbd DC-7: say when a block did not reach the shown groups | patch | player files changed, nothing new named |
| 6f399b0 DC-6: write a color and a refused test mode as they are | patch | player files changed, nothing new named |
| 1cc09ed DC-5: say a switch once, and say why when it did nothing | patch | player files changed, nothing new named |
| b58e949 DC-4: name the filters an Apply wrote, in one line | patch | player files changed, nothing new named |
| 3cd617a DC-3: follow the season's dungeon data in the log | patch | player files changed, nothing new named |
| 4db9831 DC-2: say why the filter panel is hidden | patch | player files changed, nothing new named |
| 28c1abb DC-1: prepare no log text while logging is off | patch | player files changed, nothing new named |
| 590f0dc Settings review 2026-12-31: nothing left to change | none | touches only paths .pkgmeta ignores |
| 75f24d8 D-5: complete the Blocked Leaders page's two tooltips | patch | player files changed, nothing new named |
| 61fffe2 D-4: say the default in the region tag switch's tooltip | patch | player files changed, nothing new named |
| a5cd52d D-3: name the filters switch Enable the extension's filters and correct its tooltip | patch | player files changed, nothing new named |
| 74f3362 D-2: drop Ka0s from the Enable row's label | patch | player files changed, nothing new named |
| 79744c3 D-1: write down the fifteen things that stay fixed | none | touches only paths .pkgmeta ignores |
| 607575f Hand back the removal of Blocklist.Store as a question | none | touches only paths .pkgmeta ignores |
| c8d8f1b DEAD:core/SkinSetup.lua:NS.SkinPaintAce: remove the unused export | patch | player files changed, nothing new named |
| b3863da DEAD:modules/Presets.lua:Presets.PGF_PART_VERSION: remove the unused export | patch | player files changed, nothing new named |
| 9fd8631 DEAD:modules/Blocklist.lua:Blocklist.ForgetEntries: remove the unused export | patch | player files changed, nothing new named |
| 407e074 PGE-56: draw the library's chevron-down on the panel's dropdowns | patch | player files changed, nothing new named |
| c84d32b PGE-57: write a debug line for filter changes, note edits and refusals | patch | player files changed, nothing new named |
| 5cdcefd PGE-55: mark the Blocklist and Compat lines as load-bearing | patch | player files changed, nothing new named |
| 9301670 PGE-58: name the preset load as the second writer of the dungeon ticks | none | touches only paths .pkgmeta ignores |
| 836ae1c PGE-54: name the record folders the repo has | none | touches only paths .pkgmeta ignores |
| 3c2ca37 PGE-53: point the docs at the version line and the record folders | none | touches only paths .pkgmeta ignores |
| ae12616 Audit against standard v2.153.1: seven low findings, one new | none | touches only paths .pkgmeta ignores |
| 134636c Re-vendor LibKa0s v1.151.1 | patch | reads as a fix, re-vendor or wording change |
| d716b61 SB-PGFE-03: the profile handler drops unsaved text through a function of its own | patch | player files changed, nothing new named |
| b193fd1 SB-PGFE-02: a blocked leader's note is stored on Enter or Save, and the box shows whether it is | patch | player files changed, nothing new named |
| 92ddc21 SB-PGFE-01: re-vendor LibKa0s v1.151.0 | patch | reads as a fix, re-vendor or wording change |
| fcffacf Pre-release: LibKa0s findings filed upstream | none | touches only paths .pkgmeta ignores |
| d408ab7 Pre-release: the owner's answers of 2026-12-31 | none | touches only paths .pkgmeta ignores |
| 2cd88e6 Record release checklist 2026-12-31 | none | touches only paths .pkgmeta ignores |
| 980a084 README check 2026-12-30: one question, README unchanged | none | touches only paths .pkgmeta ignores |
| 12c5182 Docs sync 2026-12-30: seven docs match the code, nine questions | none | touches only paths .pkgmeta ignores |
| 910a806 TS-1 + TS-2: test and sim re-look 2026-12-30, secret-name cases | patch | player files changed, nothing new named |
| 7fad002 Debug coverage 2026-12-30: thirteen questions, no code changed | none | touches only paths .pkgmeta ignores |
| aaec964 Settings review 2026-12-30: five questions, no code changed | none | touches only paths .pkgmeta ignores |
| 6666313 Audit against standard v2.153.1: six low findings | none | touches only paths .pkgmeta ignores |
| 122eb06 Re-vendor LibKa0s v1.150.0 | none | touches only paths .pkgmeta ignores |
| d928bff Docs: quirks catalog at standard v2.153.1, with the right AbbreviateNumbers call | none | touches only paths .pkgmeta ignores |
| 0a098aa R2-PG: re-vendor LibKa0s v1.149.0 and name this addon's own tool windows | patch | reads as a fix, re-vendor or wording change |
| c384428 Smoke: the owner passed the 2 checks of the 2026-12-28 issue batch | none | touches only paths .pkgmeta ignores |
| b31f2b6 RV-PG: re-vendor LibKa0s v1.148.0 and add Tool window scale | minor | adds the Tool window scale setting |
| 603b4a3 Link the README's License, Standard and Tests badges (LibKa0s#174) | patch | player files changed, nothing new named |
| 432f234 Re-vendor LibKa0s v1.145.0: no change in game | patch | reads as a fix, re-vendor or wording change |
| 9c18d41 Re-vendor LibKa0s v1.144.0: WebP is binary, no change in game | none | touches only paths .pkgmeta ignores |
| d94b1dc Showcase: publish to CurseForge | patch | player files changed, nothing new named |
| 8c41d82 Showcase: render the deck | none | touches only paths .pkgmeta ignores |
| 464bacc Re-vendor LibKa0s v1.143.0: no visible change | patch | reads as a fix, re-vendor or wording change |

## Release notes

Drafted by the version step earlier today and checked then for AI-sounding wording; the four commits since touch only docs/,
so the draft stands. The owner has not edited them.

- Added a Tool window scale setting under Settings → General → Window, which resizes the debug console, its copy window and the skin picker, from half to double size. The filter panel keeps its own size<br>- Renamed Use the extension's filters to Enable the extension's filters, and corrected its tooltip: with the Dungeons filters open, switching it off also puts your dungeon checkboxes back as they were before Apply<br>- Added the default to more settings tooltips, including Hide blocked leaders and Show region tags in the Group Finder<br>- Added your Premade Groups Filter version, its window's state and whether this addon's filter is in place to `/pgfe diagnostics`<br>- Made the debug console say why the filter panel is hidden and which of this addon's filters Apply used

No perf sentence: the addon ships tests/perf.lua, and the perf suite passed in the 2.3.0 battery (28 of 28 budgets).
