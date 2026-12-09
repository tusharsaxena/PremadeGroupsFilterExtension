# Settings rework 2026-12-09 — 01 Inventory and diagnosis

Phase 1 of `/dev-copilot:wow-settings-rework`, read-only on addon code. Whole panel (no focus
argument). Tree at `33b1b94` on `feat/2026-12-09-addon-polish`.

- **Standard:** v2.128.0 (2026-12-08), read from the sibling `WowAddonStandards` checkout, which was
  clean with HEAD `913f5eb` equal to `git ls-remote origin master`. Sections read: `options-ui`,
  `skinning`, `preview-mode`, `launcher`, `savedvariables`, `localization`, `testing`,
  `documentation`, `anti-patterns`.
- **Library:** LibKa0s v1.129.0, vendored (`CLAUDE.md` provenance line).
- **Earlier bundles:** none. This is the addon's first settings-rework bundle. Earlier layout work
  was item 020 (`ae5630b`, PG-LY, 2026-10-24) and the skinning rollout's PG-06 (Ka0sAddonsCommonTasks
  `docs/2026-10-29-SKINNING_ROLLOUT/DECISIONS.md` D2).
- **Fresh audit:** `docs/audits/2026-12-08/` (standard v2.127.0). Its settings findings: PGE-39
  ("Max group age", already fixed: `locales/enUS.lua:168` reads "Maximum group age") and PGE-23
  (resolved, the two feature switches on their own tabs). Nothing open on the settings panel.
- **Documented deviations** (`docs/ARCHITECTURE.md`) that touch the panel: the standalone-windows /
  library-stack-§8 / options-ui-§15 row (no General visibility row, frameless Master controls), and
  the architecture-§5 row (the attached panel's `char.filters` and `panelCollapsed` are outside the
  schema, so no settings row addresses them).

## Pages

| Page key | Title | Rendered by | Registered | Tabs |
|---|---|---|---|---|
| (parent) | Ka0s Premade Groups Filter Extension | `BuildLandingPage` via `buildMain` (`settings/Panel.lua:34-46`) | the library's `CreateOptionsPanel` | none (options-ui-§13 exemption) |
| `general` | General | `RenderTabbedSchema(c, "general", AFTER_GROUP, nil, GENERAL_OPTS)` (`settings/Panel.lua:386-404`) | `RegisterOptionsPage` at file load, unconditional | Master controls, Filters, Region tags, Skin |
| `profiles` | Profiles | AceConfigDialog over AceDBOptions (`settings/Profiles.lua`) | `RegisterOptionsPage`, last in the TOC; builder answers nil without AceDBOptions/AceConfig/AceGUI | none (options-ui-§13 exemption) |

Sub-page count: two (General, Profiles), far under options-ui-§4's five.

## 1.1 Row inventory

Every row is on page `general`, `section = "general"`. No row on this page carries a `subgroup`,
`solo`, `disabledIf` or `shownWhen`.

| Path | Page | Tab (`group`) | Subsection | Type | Flags | Read by | Surface it changes |
|---|---|---|---|---|---|---|---|
| `enabled` | general | Master controls | — | bool | composed (`MasterControls`) | `core/PGFE.lua:69,178,193`, `core/LauncherSetup.lua:58`, `settings/Slash.lua:40` | the whole addon (the `disabled` hold, `MASTER_HOOKS.enabled`) |
| `state.debugConsole` | general | Master controls | — | bool | composed, session-only (`SESSION`, `settings/Schema.lua:42-50`) | `NS.DebugLog` | the debug console window |
| `global.minimap.shown` | general | Master controls | — | bool | composed, closure over `global.minimap.hide`, reset-exempt (`settings/Schema.lua:54-71,103`) | `core/LauncherSetup.lua` | the minimap button |
| `state.testMode` | general | Master controls | — | bool | composed, session-only, own line (frameless packing), `notes.testMode` | `modules/Panel.lua` (`SetTestMode`/`IsTestMode`), `settings/Slash.lua:41` | the attached filter panel, shown alone |
| `filtersActive` | general | Filters | — | bool | `onChange` `NS.Apply.OnFiltersToggled` | `modules/Filters.lua:14-24`, `modules/Apply.lua:119`, `modules/EnvInject.lua:65`, `modules/PanelRows.lua:332` | a decision: whether the managed block is in PGF's expression |
| (note, no path) | general | Filters | — | note | text only; `/pgfe list` and resets skip it | — | none: points at the attached panel |
| `showRegionTags` | general | Region tags | — | bool | host tab draws it first, unheaded (`settings/Panel.lua:164-173`) | `modules/RegionTags.lua:57-61` | the Group Finder rows (leader and applicant tags); inert while PremadeRegions is loaded |
| `regionColors.oce` … `.bzl` (US: oce, la, chi, mex, bzl) | general | Region tags | host heading *Americas and Oceania (US realms)* | color, no alpha | host tab, three to a line; `regionKey` | `modules/RegionTags.lua:16-47` | the Group Finder tags' color; nothing while `showRegionTags` is off |
| `regionColors.eng` … `.rus` (EU: eng, ger, fra, ita, spa, por, rus) | general | Region tags | host heading *Europe (EU realms)* | color, no alpha | as above | as above | as above |
| `skin.source` | general | Appearance (tab label *Skin*) | — | string | skipRender; drawn by `O.AppearanceTab` | `core/SkinSetup.lua` | the look of every window, and of the settings pages unless `skin.ignorePanel` |
| `skin.skin` | general | Appearance | — | string | skipRender | `core/SkinSetup.lua` | as above |
| `skin.ignorePanel` | general | Appearance | — | bool | skipRender | `core/SkinSetup.lua` | the settings pages' look |
| `skin.ignoreFonts` | general | Appearance | — | bool | skipRender | `core/SkinSetup.lua` | every font the library paints for the owner |
| `skin.font` | general | Appearance | — | string | skipRender | `core/SkinSetup.lua` | text face |
| `skin.texture` | general | Appearance | — | string | skipRender | `core/SkinSetup.lua` | bar texture |
| `skin.outline` | general | Appearance | — | string | skipRender | `core/SkinSetup.lua` | text outline |
| `skin.pickerSeen` | general | Appearance | — | bool | skipRender, drawn by nothing | `core/SkinSetup.lua` (`MaybeShowSkinPicker`) | whether the first-run picker shows |

Twenty-seven schema entries: four composed Master controls rows, `filtersActive`, the note, the
`showRegionTags` switch, twelve region colors and eight `skin.*` rows. Twenty-six hold a value; the
note holds none. The composer also emits the *Reset all settings* button through `MASTER_TAIL`, and
the Region tags tab draws *Reset region tag colors*; neither is a row.

**Library drop-ins.**
- *Master controls*: `Helpers.MasterControls{ frameless = true, omit = { visibility = true },
  testModePath, notes.testMode }` (`settings/Panel.lua:53-67`). Group name `O.MASTER_GROUP`
  (`libs/LibKa0s/OptionsCompose.lua:105`), words the composer's.
- *Skin*: `Helpers.AppearanceTab{ owner, get, set, strings = { COND_own, COND_own_HINT } }`
  (`settings/Panel.lua:368-374`), key `Appearance`, label *Skin*, `before = "Keybindings"`
  (`libs/LibKa0s/OptionsAppearance.lua:851-861`), which places it last because the page has no
  Keybindings tab. Its words are the library's; the two strings name the folder (DECISIONS D8).

**Host tabs and hooks.**
- `GENERAL_OPTS.tabs`: the Region tags host tab, keyed by its own group so it takes that group's
  place (`settings/Panel.lua:376-379`), and the Skin tab when the library answers one.
- `AFTER_GROUP[O.MASTER_GROUP] = MASTER_TAIL` (the reset button) and
  `AFTER_GROUP[FILTER_GROUP] = renderPGFSkinAdvice` (`settings/Panel.lua:381-384`).
- No `afterSubgroup`, no `beforeClear`.
- The Defaults button: `defaultsTooltip = Helpers.ResetAllTooltip()`, click = the reset popup
  (options-ui-§12's global reset; no Keybindings tail, the addon ships no `Bindings.xml`).
- The General page registers unconditionally; only Profiles opts out without its libraries.

**Duplicates.** No control is drawn on two settings pages. `filtersActive` has a second face on the
attached filter panel (`modules/PanelRows.lua:332`), a feature surface, not a settings page; item 020
(`ae5630b`, PRE-L04 to PRE-L06) kept both on purpose and made the tooltip say so.

**Location strings.** One: `L.FILTERS_ACTIVE_TOOLTIP` names "(General > Filters)"
(`locales/enUS.lua:94`). Correct shape (options-ui-§21); the addon has no General tab, so the plain
form applies. No dependent-row tail exists anywhere.

## 1.2 The renderer's rules (LibKa0s v1.129.0, read from `libs/`)

- **Tab order.** `partition` walks the page's rows in declaration order and opens a tab per new
  `group`; a host tab keyed by a group takes that group's place, any other is placed before its
  `before` key or last (`libs/LibKa0s/OptionsTabbed.lua:44-115`). Declaration order here is
  `settings/Panel.lua`'s `AddRows` order: Master controls (spliced at index 1), Filters, Region tags
  (the switch, then the colors), Appearance.
- **Subsection headings.** One `Section` whenever a row's `subgroup` differs from the last drawn
  (`libs/LibKa0s/OptionsFlow.lua:94-111`): per contiguous run, so a returning subgroup draws twice.
- **Rows with no `subgroup`** draw no heading on a tabbed page (`noHeadings = true`,
  `OptionsTabbed.lua:255-256`).
- **Hooks.** `afterGroup` fires once per render after a group's last row is flushed
  (`OptionsFlow.lua:160-171`); `afterSubgroup` after a subgroup's last row. Neither reaches a host
  tab: `renderBody` calls only the host tab's `render` (`OptionsTabbed.lua:157-168`).
- **Host tabs** land in the strip at their group's place, or before `before`, or last.
- **The Skin tab's seams.** `O.AppearanceTab` answers `{ key, label, tooltip, before, render }`
  whose `render` calls `O.AppearanceRows(ctx, spec)`; `spec` takes `get`, `set`, `owner`,
  `strings`, `key`, `before` and nothing else (`OptionsAppearance.lua:851-886`). There is no field
  for host content under the tab's rows.

## 1.3 Diagnosis

The panel is small and mostly in good order: two settings pages, four General tabs, every tab over
the two-line floor, no duplicate control, no dependent row split from its parent. Two places a player
can get lost:

1. **A Filters tab holding a skin question.** While EllesmereUI is loaded, the *Filters* tab ends with
   a line on Premade Groups Filter - EllesmereUI Skin (loaded / installed but disabled / not
   installed, with a CurseForge link box), `AFTER_GROUP[FILTER_GROUP] = renderPGFSkinAdvice`
   (`settings/Panel.lua:292-300,384`). Its surface is the **look** of Premade Groups Filter's own
   window under the EllesmereUI skin source, which the *Skin* tab chooses and whose four EllesmereUI
   conditions it lists. A player asking "why does PGF's window not match my EllesmereUI skin?" opens
   *Skin*, picks *EllesmereUI*, sees four green checks, and never finds the line on *Filters*. The
   placement came from the skinning rollout's DECISIONS D2 ("if declined, a host advisory line on the
   Filters tab"), a fallback chosen when the library's Skin tab offered no host seam (and still offers
   none, 1.2), not a ruling on where the player looks.
2. **Twelve color rows that do nothing while the switch is off, and do not say so.** The region color
   pickers' tooltip (`L.REGION_COLOR_TOOLTIP`, `locales/enUS.lua:151`, appended at
   `settings/Panel.lua:143`) never names *Show region tags in the Group Finder*, though every color is
   unread while it is off (`modules/RegionTags.lua:57-61`). options-ui-§21 (*Dependent rows*, SHOULD)
   wants "Needs <exact row label>." in the dependent row's own tooltip. The parent is on the same
   tab, so no location tail.

Patterns checked and **not** present: a page named for a code module (General, Profiles are the
standard's names); a name collision (*Filters* tab vs the attached panel's filters: the note row
says where those are); an overloaded tab (the longest, Region tags, is one switch, two headed
portals of pickers and one button); one decision's inputs split across pages (the filter decision's
inputs are on the attached panel by the architecture-§5 deviation; the settings page holds only its
on/off).
