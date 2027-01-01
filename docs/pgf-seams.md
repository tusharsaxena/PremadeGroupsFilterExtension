# PGF seams — Ka0s Premade Groups Filter Extension

Spilled from [`ARCHITECTURE.md`](ARCHITECTURE.md) under its ~400-line hub rule (documentation-§3, PGE-36);
registered there in `## Documentation map` -> `### Addon-specific`.

Every touch of PGF internals is in `core/PGFBridge.lua`, nil-guarded, and read at call time.
Citations are `<file>:<line>` in PGF **7.6.2**. `Bridge.Check()` tests the ten seams marked *checked*
in order and names the first missing one; the panel and Apply then show "PGF version not supported".

| Seam | PGF source | Used for | Checked |
|---|---|---|---|
| `PremadeGroupsFilter.Debug` (PGF's private namespace) | `Init.lua:27` | Every seam on the namespace | yes |
| `PGF.PutPremadeRegionInfo(env, leaderName)` | `Plugins/PremadeRegions.lua:24`, called per result at `Main.lua:363-364` | The env post-hook | yes |
| `C.SPECIALIZATIONS` (`Bridge.Specializations()`) | `Modules/Specializations.lua:25` | The player's spec keyword for `pgfe_samespec` (`modules/EnvInject.lua`) | yes |
| `C.MAP_ID_TO_KEYWORDS` (`Bridge.MapKeywords(mapID)`) | `Modules/ActivityKeywords.lua:59` | The dungeon short names | no (falls back to the name's initials) |
| `PremadeGroupsFilterDialog` | `UI/Dialog.lua:33`; `panels`, `activeId`, `activeState`, `activePanel` at `UI/Dialog.lua:39-42` | Visibility, category test, state table; read quietly by `Bridge.Peek` for the diagnostics' `pgf` section | yes |
| `Dialog.panels` | `UI/Dialog.lua:39` | Category test (`panels[activeId]`) | yes |
| `PremadeGroupsFilterDungeonPanel` | `UI/DungeonPanel.lua:105`; category `c2f4` at `:451`; `name = "dungeon"` at `:109` | Category test, rows, edit box | yes |
| `Dialog.RefreshButton` | `UI/Dialog.lua:77-78` → `LFGListSearchPanel_DoSearch` (`:147-154`) | The search, inside a hardware event | yes |
| `DungeonPanel:TriggerFilterExpressionChange()` | `UI/DungeonPanel.lua:314` (it runs `UpdateAdvancedFilters`, `:320`, `:408`) | Re-filter and sync the game's advanced filter | yes |
| `DungeonPanel.Dungeons` | `UI/DungeonPanel.xml:81` (`parentKey="Dungeons"`) | The dungeon row table | yes |
| Dungeon rows `panel.Dungeons["Dungeon"..i].cmId`, state key `"dungeon"..i` | `UI/DungeonPanel.lua:59` (8 rows), `:168`, `:210-211`, `:252` | cmID → positional checkbox | no (rows without a `cmId` are skipped) |
| `activeState.dungeon` (`PremadeGroupsFilterState[activeId]`) | `UI/Dialog.lua:183`, `:196`, `:216-224` | Where checkboxes and `expression` are written | no |
| `panel:Init(state)` | `UI/DungeonPanel.lua:217-255` | Push written state into the live panel | no (called only when the dungeon panel is the active one) |
| `panel.Advanced.Expression.EditBox` | `UI/Common.lua:144-156` (commit on `OnEditFocusLost`, `:153-156`) | Clear focus before reading, so typed text is committed | yes |
| Dungeon panel filter rows `difficulty mprating members tanks heals dps` (tables) and `partyfit blfit needsbl notdeclined` (booleans) in `activeState.dungeon` (`Bridge.GetDungeonFilters` / `SetDungeonFilters`, PGFE-27) | `UI/DungeonPanel.lua:220-225`, `:246-249` (read against **7.6.6**) | A preset's PGF part | no (a missing row reads as empty) |
| `PGF.FilterSearchResults()` (`Bridge.Refilter`, PGFE-3) | `Main.lua:477-491` (read against **7.6.6**; returns early when filtering is off or the Group Finder is restricted) | Re-filter the shown results after a blocklist change, so a blocked leader's group leaves the list at once | no (skipped when absent, and in combat; the next search applies the change) |
| `Dialog:SwitchToPanel` | `UI/Dialog.lua:116-128`, `:178-199` | Hooked: category switch, minimize, maximize | no (hook skipped if absent) |

When the dialog is minimized the dungeon panel is not the active panel (`SwitchToPanel` makes
`panels.mini` active, `UI/Dialog.lua:178-182`) and PGF filters with the mini panel's expression
(`UI/Dialog.lua:244-247`). `Bridge.IsDungeonPanelActive()` answers this; Apply and Clear refuse with
`MSG_MINIMIZED` and the attached panel is hidden. `Bridge.Commit` still skips `Init` /
`TriggerFilterExpressionChange` when the panel is not active, as a second guard.

## Injected variables

The env post-hook (`modules/EnvInject.lua`, installed at file load through
`Bridge.InstallEnvHook`) runs after PGF has counted the members into `env` (`Main.lua:316`;
`Modules/MemberInfo.lua:45-77`).

| Variable | Value | When |
|---|---|---|
| `pgfe_on` | `true` — the managed block's guard (`not pgfe_on or ( … )`); `false` while *Enable the extension's filters* (`filtersActive`) is off | Always (while not stood down) |
| `pgfe_samespec` | `env[<player spec keyword>]` or 0 — members with the player's spec | Always (while not stood down) |
| `pgfe_sameclassrole` | `env[<role prefix>_<class>s]` or 0 — members of the player's class in the player's role | Always (while not stood down) |
| `pgfe_blocked` | `true` when the leader (`Name-Realm`, normalized) is on the account's blocklist and *Hide blocked leaders* (`hideBlockedLeaders`) is on; `false` otherwise, and for a nil or protected leader name (PGFE-3, `modules/Blocklist.lua`) | Always (while not stood down) |
| `region` | The leader's region key, or nil | Only when `PremadeRegions` is not loaded |
| `oce la chi mex bzl eng ger fra ita spa por rus` | `false`, then `true` for the leader's region | Only when `PremadeRegions` is not loaded |

The keywords follow PGF's own formulas (`Modules/Specializations.lua:94`, `:97`):
`spec:lower().."_"..class:lower().."s"` (`beastmastery_hunters`) and
`ROLE_PREFIX[role].."_"..classFile:lower().."s"` (`dps_hunters`, prefixes from `Init.lua:134-138`).
Both are cached on enable, on the two spec events and on stand-up, so the per-result hook makes no
API call. With PremadeRegions loaded, PGF's own plugin fills the region variables
(`Plugins/PremadeRegions.lua:24-46`) and the hook leaves them alone.
