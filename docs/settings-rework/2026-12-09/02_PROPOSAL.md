# Settings rework 2026-12-09 — 02 Proposal

Phase 2a of `/dev-copilot:wow-settings-rework`. Checked against the Ka0s WoW Addon Standard v2.128.0
and LibKa0s v1.129.0 (see `01_INVENTORY.md` for the inventory and the renderer's rules). No addon code
is changed by this bundle; Phase 2b runs only on the owner's approval.

## 1. What is confusing now

1. **The PGF EllesmereUI skin line is on the wrong tab.** Row: the after-group advice
   `renderPGFSkinAdvice` (`settings/Panel.lua:292-300`, hooked at `:384`). Tab: *Filters*. Surface it
   changes: none directly. It reports on Premade Groups Filter - EllesmereUI Skin, which decides
   whether **PGF's own window** matches this addon's EllesmereUI look, the look the *Skin* tab's
   *EllesmereUI* source chooses. A player troubleshooting the skin is on *Skin*; the line is two tabs
   away under a filter switch.
2. **The region colors do not say they need the switch.** Rows: the twelve `regionColors.<key>`
   pickers. Tab: *Region tags*. Surface: the Group Finder tags, unread while *Show region tags in the
   Group Finder* is off (`modules/RegionTags.lua:57-61`). Their tooltip (`L.REGION_COLOR_TOOLTIP`,
   `locales/enUS.lua:151`) does not say so (options-ui-§21, *Dependent rows*).

## 2. The proposed layout

Page by page. Nothing changes on the landing page or Profiles. No schema path, default, type,
page key or group name changes, so nothing migrates (savedvariables).

### Landing page — unchanged

Logo, notes, *Slash Commands* (options-ui-§5).

### General — four tabs, same names, same order

| # | Tab | Rows, in order | Change |
|---|---|---|---|
| 1 | Master controls | Enable, Debug console, Minimap button / Test mode (own line) / Reset all settings | **Stays.** Composed; frameless packing (options-ui-§15). |
| 2 | Filters | *Use the extension's filters* (`filtersActive`), then the note row pointing at the attached panel | **Loses the PGF EllesmereUI skin line** (moves to Skin). Still two lines, the floor (options-ui-§13). |
| 3 | Region tags | *Show region tags in the Group Finder*, unheaded; *Americas and Oceania (US realms)*: preview, five pickers; *Europe (EU realms)*: preview, seven pickers; *Reset region tag colors* | **Rows stay.** Each picker's tooltip gains the tail "Needs Show region tags in the Group Finder." (options-ui-§21). |
| 4 | Skin | The library's tab (source and the four EllesmereUI conditions, the nine skins, font and texture, font outline, scope, *Other Ka0s addons*), **then, while EllesmereUI is loaded, the PGF EllesmereUI skin line** (and its link box while that addon is missing) | **Gains the line** from Filters. The library's own rows and words are untouched. |

**How the move is drawn (Phase 2b).** `AFTER_GROUP[FILTER_GROUP] = renderPGFSkinAdvice` goes. The
Skin entry in `GENERAL_OPTS.tabs` becomes a host entry with the library tab's own `key`, `label`,
`tooltip` and `before`, whose `render` calls the library tab's `render` and then
`renderPGFSkinAdvice`. Without the library `AppearanceTab` answers nil and no tab is listed, as now.
The advice keeps its words, its states, the link box, its 12 px gap above and the row gap above the
link box. Its words drop nothing: "under the EllesmereUI skin source" reads better on the tab that
holds that source.

**Words (Phase 2b).** `L.REGION_COLOR_TOOLTIP` becomes "The color of this region's tag in the Group
Finder. Click the swatch to change it. Needs Show region tags in the Group Finder." The key is
`L.REGION_COLOR_TOOLTIP` (a symbol key), so the key stays and only the value changes. No key is added
or removed, and no tab or heading name changes, so nothing is left for an unused-key case.

### Profiles — unchanged

AceDBOptions under AceConfigDialog (options-ui-§3).

## 3. Why it stays inside the standard

- **Landing page** (options-ui-§5): not touched.
- **General page and Master controls** (options-ui-§15, anti-pattern #68): the first tab stays
  *Master controls*, composed, canonical set in the frameless packing; nothing added to it.
- **Keybindings** (options-ui-§20, anti-pattern #98): not owed; the addon ships no `Bindings.xml`.
  The Skin tab is therefore last (skinning-§3).
- **Profiles** (options-ui-§3): not touched; still vetoed out of the global reset.
- **Tab strip** (options-ui-§13, anti-pattern #69): four tabs, under the eight-label ceiling; every
  row keeps its `group`; every tab keeps two lines or more; the active tab stays session state. The
  page's Defaults is the global reset (options-ui-§12) and its blast radius does not change: the
  advice is no row, and no row moves page.
- **Subsection headings** (options-ui-§7, anti-pattern #71): Region tags keeps its unheaded leading
  switch and its two `Section` headings, one per portal; no new heading. The advice draws no heading
  on the Skin tab, so it puts no host heading inside the library's tab.
- **Sub-page count** (options-ui-§4): two, unchanged.
- **Labels** (options-ui-§21): the new tail is the *Dependent rows* form, quoting the exact label;
  same tab, so no location tail. The one location string, "(General > Filters)", still names a real
  tab, since `filtersActive` stays on *Filters*.
- **Hidden sections** (options-ui-§22): no selector picks a group of rows here; the advice is
  already shown only while EllesmereUI is loaded, a client fact read at render time, not a setting.
- **Color swatches** (options-ui-§17): the region colors are palette-definition swatches (one color
  per region), the exemption; no companion owed, unchanged.
- **Reorder lists** (options-ui-§18, anti-pattern #75): none.
- **Skin tab** (skinning-§3): still `O.AppearanceTab`'s entry and body; label *Skin*, key
  `Appearance`, last. A host line appended under the library's rows is **not addressed** by
  skinning-§3 either way (see the trade-offs and open decision D1). It is no skin picker beside the
  tab (anti-pattern #47) and rewrites none of the library's words.
- **Test mode** (preview-mode): unchanged, composed, session-only.
- **Default keys** (launcher): unchanged.
- **Defaults** (savedvariables): no path, default or type moves; no migration.
- **Case inventory and badge** (testing): the Phase 2b test edits retarget existing cases and add
  one strip-order pin, so the count moves by one; `docs/test-cases.md` and the README badge are
  regenerated in that change.
- **Doc homes** (documentation): `docs/settings-panel.md` carries the page table and the per-tab
  detail; `docs/scope.md:30` and the smoke rows follow.

## 4. Trade-offs

- **The Skin tab is library-drawn; the line is the host's.** Appending host content under a library
  tab is the one unusual move here. Choice: append it, through the library tab's own `render`
  followed by the host's, with no library member shadowed and no library word changed, because the
  line answers a skin question and a player looks for it on the Skin tab. The cleaner home is a host
  seam in the library (`AppearanceTab{ after = fn }`) and a sentence in skinning-§3 permitting it;
  both are filed as gaps for the pre-authorized LibKa0s v1.130.0 and standard v2.129.0. If the owner
  prefers to wait for that seam, the line stays on Filters (D1).
- **Cross-addon consistency.** No sibling addon draws this line; it exists only because this addon
  attaches to PGF. The Skin tab elsewhere stays exactly the library's.
- **Dim the color pickers while the switch is off?** options-ui-§17 (v2.122.0) MAY dim a color row
  wholly unread under a condition, and these are. Choice: **no**. The preview line already shows the
  colors, the page stays one look, and the tooltip tail says the dependency in words. Recorded as
  Claude's call; not asked.
- **Tabs against subsections.** No new tab. Folding *Filters* into another tab was considered and
  dropped: it is the feature switch for the filters and options-ui-§15 forbids it on Master
  controls.
- **Test churn.** `tests/test_settings_layout.lua` cases at `:193`, `:200`, `:215`, `:286` and `:333`
  open the *Filters* tab to find the advice; they retarget to the *Skin* tab (a tab other than the
  first, so each selects it first). `:215` ("the Filters pointer draws once, above the skin advice")
  splits: the note-row half stays on Filters, the advice half moves to Skin. One new case pins that
  Filters ends at its note row and the advice follows the library's rows on Skin, with `-- red under:`
  the hook left on `AFTER_GROUP[FILTER_GROUP]`.
- **Smoke records.** SKIN-28 and PANEL-7's EllesmereUI half name *General → Filters* for the line;
  their step paths become *General → Skin* and they owe a new sign-off for the new place. PANEL-5's
  "With EllesmereUI loaded the skin advice still follows it" is rewritten. No Result is filled.

## 5. Side findings (reported, not changed)

- **SF-1. Stale smoke text naming the retired *EllesmereUI skin* tab.** `docs/smoke-tests.md` PANEL-2
  and PANEL-4 describe an `EllesmereUI skin` tab and "the skin's switch and status lines"; the tab
  was retired by PG-06 (schema step 2) and its conditions live on *Skin*. Both rows are signed off
  for their dates; the expectations are history, but a re-run today would fail them. Owner's call
  whether to annotate them (sync-docs territory).
- **SF-2. `docs/settings-panel.md` page table** says the General page's *Filters* tab carries the
  EllesmereUI pointer in a separate bullet after Region tags, out of tab order. Moot if D1 is
  approved (the bullet moves to Skin); worth tidying if not.

## 6. Open decisions

Asked together; each with a recommendation. Everything else above is decided.

- **D1. Move the PGF EllesmereUI skin line from Filters to Skin?** Recommendation: **yes, now**,
  through the wrapped render described in section 2, and file the library seam and the standard
  sentence (both filed as gaps) so a later re-vendor can swap the wrap for `AppearanceTab{ after }`.
  Alternatives: (b) move it only once LibKa0s v1.130.0 ships the seam; (c) keep it on Filters,
  where DECISIONS D2 put it.
- **D2. Add the dependent-row tail to the twelve region color tooltips?** Recommendation: **yes**
  (options-ui-§21 SHOULD, words only, no key change).
