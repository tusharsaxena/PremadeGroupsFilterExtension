# PremadeGroupsFilterExtension: version proposal, 2026-12-31

Base: 2.2.0 (TOC `## Version:` at 2.2.0-release). Level: minor. Proposed: **2.3.0**. The owner confirms it.

b31f2b6 sets the level: it adds the Tool window scale setting (settings/Panel.lua:165, defaults/Profile.lua), which is new for
the player. The helper says that commit adds the keys `fade` and `toolScale`; the diff shows only `toolScale` is new, because
`fade` was already there on a line that was rewrapped. The level stays minor. Nothing breaking was found: no setting removed or
renamed, no slash verb changed (settings/Slash.lua is unchanged), no schema change. `proposal.flags` is empty.

The questions still open are not in this proposal. An accepted one that players can see may need a line in the notes.

| Commit | Level | Reason |
|---|---|---|
| 980a084 README check 2026-12-30: one question, README unchanged | none | touches only paths .pkgmeta ignores |
| 12c5182 Docs sync 2026-12-30: seven docs match the code, nine questions | none | touches only paths .pkgmeta ignores |
| 910a806 TS-1 + TS-2: test and sim re-look 2026-12-30, secret-name cases | patch | only README.md changed among the files that ship |
| 7fad002 Debug coverage 2026-12-30: thirteen questions, no code changed | none | touches only paths .pkgmeta ignores |
| aaec964 Settings review 2026-12-30: five questions, no code changed | none | touches only paths .pkgmeta ignores |
| 6666313 Audit against standard v2.153.1: six low findings | none | touches only paths .pkgmeta ignores |
| 122eb06 Re-vendor LibKa0s v1.150.0 | none | touches only paths .pkgmeta ignores |
| d928bff Docs: quirks catalog at standard v2.153.1, with the right AbbreviateNumbers call | none | touches only paths .pkgmeta ignores |
| 0a098aa R2-PG: re-vendor LibKa0s v1.149.0 and name this addon's own tool windows | patch | reads as a fix, re-vendor or wording change |
| c384428 Smoke: the owner passed the 2 checks of the 2026-12-28 issue batch | none | touches only paths .pkgmeta ignores |
| b31f2b6 RV-PG: re-vendor LibKa0s v1.148.0 and add Tool window scale | minor | adds the Tool window scale setting |
| 603b4a3 Link the README's License, Standard and Tests badges (LibKa0s#174) | patch | only README.md changed among the files that ship |
| 432f234 Re-vendor LibKa0s v1.145.0: no change in game | patch | reads as a fix, re-vendor or wording change |
| 9c18d41 Re-vendor LibKa0s v1.144.0: WebP is binary, no change in game | none | touches only paths .pkgmeta ignores |
| d94b1dc Showcase: publish to CurseForge | patch | only README.md changed among the files that ship |
| 8c41d82 Showcase: render the deck | none | touches only paths .pkgmeta ignores |
| 464bacc Re-vendor LibKa0s v1.143.0: no visible change | patch | reads as a fix, re-vendor or wording change |

## Release notes

Drafted by the version step on 2026-12-30 from these commits, and checked by it for AI-sounding wording. The owner has not
edited them. There are two highlights, not three to five, because only two changes reach players.

- Added a Tool window scale setting under Settings → General → Window, which resizes the debug console, its copy window and the skin picker, from half to double size. The filter panel keeps its own size<br>- Added each setting's default to its tooltip on the Master controls and Window tabs

No perf sentence: the addon ships tests/perf.lua, and the perf suite passed in the trial.
