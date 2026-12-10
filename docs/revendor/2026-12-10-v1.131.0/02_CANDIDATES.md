# 02 Candidates: PremadeGroupsFilterExtension, LibKa0s v1.130.1 -> v1.131.0

Sources, in the spec's order: `git -C ../LibKa0s log --oneline v1.130.1..v1.131.0` (8 commits, `01_DELTA.md` 3a);
the one CHANGELOG block in range, `## v1.131.0 — 2026-12-10` at the tag; and the `Since` markers and changed prose of
every major whose minor moved: Options (`docs/api/Options/version-41.5.48.4.7.2.9.18.3.2.4.22.2.13.7.5.8.8.13.3.1.2.5.2-docs.md`
against its `...12.2.1.2.5.2` predecessor), Perf (`docs/api/Perf/version-18.1.1.14-docs.md` against
`version-17.1.1.14-docs.md`) and TooltipBlock (`docs/api/TooltipBlock/version-3-docs.md` against
`version-2-docs.md`).

## A. Reached the addon on the re-vendor alone (delivered, not offered)

| # | Item | Evidence | Effect here |
|---|---|---|---|
| A1 | OptionsSkinPicker 13 / Queue 3 (`PF-LK-04`): a picker closed with no choice settles a store that holds no skin on `Skin:DefaultSkin()` | CHANGELOG v1.131.0, *A skin picker closed with no choice leaves the client's default skin*; Options document, *What changed at this version*, lines 24-31 | None. `spec.get` is `NS.SkinChoice` (`core/SkinSetup.lua:302-304`), which answers `NS.DEFAULT_SKIN` = `Skin:DefaultSkin()` for an empty store (`core/SkinSetup.lua:105`, `:182-186`). The document's line 31: such a host "sees no change". The preset half of the ruling is each host's; this addon's picker offers skins only, no presets |
| A2 | Perf 18 (`PF-LK-01`): `P.FormatReport` prints `(no bucket fired)` under an empty bucket table | CHANGELOG v1.131.0, *An empty bucket table says so*, which cites this addon's in-game report 20261210-121508 as one witness | Text only, in the library's own report. "What a consumer owes: nothing in code." This addon wires no perf harness (`core/LifecycleSetup.lua:5-6`) and no suite reads `FormatReport` or pins a report line count (`grep -rn 'FormatReport' tests --include='*.lua' | grep -v /_kit/` is empty) |
| A3 | TooltipBlock 3 (`PF-LK-02`): `block:Guard` passes `perf.Note` a parent, the new optional `NewBlock` field `perfParent` | CHANGELOG v1.131.0, *The tooltip block's bracket states where it ran* | None. No `LibKa0s-TooltipBlock-1.0` lookup here (`01_DELTA.md` 3e); the CHANGELOG names Item Search, Loot History and Trade Craft as the blocks with `perf` |

## B. Host change required

None that this addon could take. The only new field in range, TooltipBlock's `perfParent`, belongs to a module this
addon does not consume (A3). No other descriptor field, public member or row type is added ("No member moves" in
all three CHANGELOG entries).

## C. Whole-module adoption

None new. The payload's majors are those of v1.130.1; the unconsumed ones (Callout, WaypointArrow, Sim, Perf,
TooltipBlock and the rest) were ruled on in `docs/revendor/2026-12-09-v1.130.0/03_DECISIONS.md`. Perf's premise
(the performance-§12 no-combat-path exemption) is unchanged by Perf 18, so that ruling stands as settled.

## Obligations checked (the lead's adoption rule)

| Obligation | Check | Result |
|---|---|---|
| Re-pin `MODULES.TooltipBlock` 2 -> 3, `OptionsSkinPicker` 12 -> 13, `OptionsSkinPickerQueue` 2 -> 3 | `grep -rn 'KIT_VERSION\|Kit.VERSION\|MODULES' tests --include='*.lua' \| grep -v '/_kit/'` | Empty: no pin to move |
| A suite asserting a picker close writes nothing for an empty store | the suite, green after the copy (639 passed) | None such |
| A suite pinning an empty capture's report line count | `grep -rn 'FormatReport' tests --include='*.lua' \| grep -v /_kit/` | Empty |
| OptionsFlow minor 4's stray-row report (a no-`subgroup` row after a subsection) | a scratch probe outside the repo: enable the addon headless with `geterrorhandler` recording, open the landing page and the General page, select each of its four tabs (Master controls, Filters, Region tags, Appearance) | 0 reports. Profiles is AceConfigDialog-drawn (`settings/Profiles.lua:2`), not OptionsFlow, so it cannot raise one. `grep -rn 'subgroup' core modules settings` is also empty |

## Candidates

Zero.
