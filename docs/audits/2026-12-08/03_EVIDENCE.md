# 03 — Evidence: Ka0s Premade Groups Filter Extension

Measured at commit `ec9ef44` (clean tree, branch `feat/2026-12-08-collection-sweep`) against standard
v2.127.0, read from the sibling checkout `../WowAddonStandards` at `969d90b`. Every command was run
in this session from the repo root, and the output shown is the real output, trimmed only where
marked. Every `file:line` below was re-read before it was written, and the cited text is quoted.

Census scopes used (the census rule):

- **Default:** `git ls-files '*.lua' | grep -vE '^(libs/|tests/_kit/)'`. Authored Lua, `tests/`
  included.
- **TOC load list:** the `loadlist` function below. These are the 34 authored `.lua` files the TOC
  loads, with `libs/` and `tests/` excluded. It is used for every runtime claim.
- **Whole tracked set:** `git ls-files -z`, used only for the line-ending check.
- **Live docs:** `git ls-files` on `*.md` with the frozen stores excluded (`docs/audits/`,
  `docs/reviews/`, `docs/automated-tests/<run>/`, `docs/revendor/`, `docs/superpowers/`). `libs/`
  and `tests/_kit/` are excluded too.

---

## E1 — The register, its triggers and the issue store

`docs/ARCHITECTURE.md:565-578` (seven rows; the cell text is summarized in `02_DEVIATIONS.md`):

- `:572`: `| library-stack-§6, toc-file-§1 | Hard \`## Dependencies: PremadeGroupsFilter\`; …| 2026-10-09 | PGF ships a public API, or the standard gains an extension-addon rule |`
- `:573`: `| architecture-§5 | The attached panel's per-character filter options (\`char.filters\`) and \`profile.panelCollapsed\` … | 2026-10-10 (owner) | A filter option or \`panelCollapsed\` gains a settings-page row or a get/set CLI path, or LibKa0s-Schema gains a char root |`
- `:574`: `| architecture-§4, anti-patterns #19 | No AceEvent message bus, …| 2026-10-10 (owner) | …|`
- `:575`: `| standalone-windows; library-stack-§8; options-ui-§15 | The attached panel …| 2026-10-10 (owner); …| The panel becomes movable or stores geometry, …|`
- `:576`: `| frame-layering-§1 | The attached panel takes PGF's dialog strata …| 2026-10-24 (owner, item 030) | …or the LibKa0s DebugLog descriptor gains a \`strata\` field |`
- `:577`: `| \`performance-§12\` | No performance harness is wired: …| **Criterion (a) plus (b).** (a): the committed whole-repo sweep … sweep at \`2c86d49\`: no \`OnUpdate\` handler, no timer of any kind (AceTimer removed, C-35), …`
- `:578`: `| standalone-windows (*Which marks a window owes*, v2.115.0) | The filter panel, … carries no close mark in its header: \`modules/Panel.lua:954-956\` hides the template's close …`

Trigger and evidence checks:

```
$ grep -n 'strata' libs/LibKa0s/DebugLog*.lua          # R07's trigger
(no output)
$ grep -rl 'PRE-S05' ../Ka0sAddonsCommonTasks/docs
../Ka0sAddonsCommonTasks/docs/2026-10-24-KEYBINDS_LAYOUT_STRATA/inputs/strata/PremadeGroupsFilterExtension.md
$ ls -d ../Ka0sAddonsCommonTasks/docs/2026-11-19-ADOPTION_FEEDBACK      # R08's evidence
../Ka0sAddonsCommonTasks/docs/2026-11-19-ADOPTION_FEEDBACK
$ grep -rn 'SetMovable' --include='*.lua' core modules settings          # R06's trigger
(no output)
```

The issue store:

```
$ gh issue list --state all --limit 200 --json number,title,state,labels
27 OPEN   enhancement,state:untriaged,severity:low     Presets also save Premade Groups Filter's own settings
25 CLOSED enhancement,state:done,severity:low          Re-vendor LibKa0s after the complexity-runner fix
19…4 CLOSED state:done,severity:high (sixteen issues; titles as in 02's Closed table)
3  OPEN   enhancement,state:untriaged,severity:low     Leader blocklist
2  OPEN   enhancement,state:untriaged,severity:medium  PvP support: brainstorm and design
1  OPEN   enhancement,state:untriaged,severity:medium  Raid support: brainstorm and design
```

There is no `state:will-not-do` issue, no `[status]` title prefix, and no `docs/pending/`.

## E2 — Headless suite and lint

```
$ ~/.claude/dev-copilot/bin/ka0s-bounded lua tests/run.lua        (tail)
  PASS  toc paths: the check is falsifiable, a planted stale path fails and a live one passes
595 passed, 0 failed, 1 skipped, 596 total
exit=0
  SKIP  diagnostics contract: an addon that opts out lands the report and leaves logging off — this addon keeps the default …
$ ~/.claude/dev-copilot/bin/ka0s-bounded luacheck .                (tail)
Total: 0 warnings / 0 errors in 77 files
exit=0
$ lua5.1 tests/run.lua --list > /tmp/list.md; diff docs/test-cases.md /tmp/list.md
(no output; rc 0)
```

- `.luacheckrc:11`: `exclude_files = { "libs/", "docs/audits/", "docs/reviews/", "docs/revendor/", "_dev/", "tests/_kit/" }`
- `.luacheckrc:13`: `-- No top-level \`ignore\`: a blanket suppression reaches every file (lint).`
- `.luacheckrc:39-44`: the `files["tests/"]` stanza carrying `"_G.PGFE_TEST"`.
- `tests/_kit/framework.lua:20`: `Kit.VERSION = 68`
- `README.md:7`: `![Tests](https://img.shields.io/badge/Tests-595%2F595_passing-green)`

## E3 — Vendored LibKa0s, both payloads, at the provenance tag

- `CLAUDE.md:52`: `Bundles [LibKa0s](https://github.com/tusharsaxena/LibKa0s) v1.124.1 (MIT).`
- `CLAUDE.md:53`: `LibKa0s icons: chevron-down, chevron-up, clear, close, confirm, copy, eye, info, move, reset, settings, volume-high.`

```
$ git -C ../LibKa0s archive v1.124.1 LibKa0s testkit | tar -x -C <tag>
$ diff -r <tag>/LibKa0s libs/LibKa0s | grep -v 'media/icons'
Only in <tag>/LibKa0s/media/sounds: callout
$ diff -r <tag>/LibKa0s libs/LibKa0s | grep -v '^Only in <tag>'
(no output)            # no "differ", no "Only in libs/…"
$ diff -r <tag>/testkit tests/_kit
(no output; rc 0)
$ find libs/LibKa0s/media/icons libs/LibKa0s/media/sounds -type f | sort
libs/LibKa0s/media/icons/CREDITS.txt
libs/LibKa0s/media/icons/LICENSE-open-iconic.txt
libs/LibKa0s/media/icons/{chevron-down,chevron-up,clear,close,confirm,copy,eye,info,move,reset,settings,volume-high}.tga
$ grep -n 'Bundles \[LibKa0s\]' README.md; grep -nE '^## (Libraries|Bundled libraries|…)' README.md; grep -inE 'font|OFL' README.md
(no output ×3)
$ grep -n 'WoW_Addon_Standard' README.md
6:![Standard](https://img.shields.io/badge/Ka0s-WoW_Addon_Standard-yellow)
```

`media/sounds/callout` is absent with no sounds line, which is correct for `none`. The re-vendor
store check is in E15.

## E4 — Root docs

- `README.md:1`: `# Premade Groups Filter Extension`. Brand dropped. The TOC (`PremadeGroupsFilterExtension.toc:4`) and the launcher label (`core/LauncherSetup.lua:51`) both read `Ka0s Premade Groups Filter Extension`.
- `README.md:3`: `![WoW](https://img.shields.io/badge/WoW-Midnight_12.1.5-purple)`. Matches `## Interface: 120105`.
- `README.md:60`: `` Settings → General → **Skin**. `/pgfe skin` opens the skin picker at any time: hover or select a skin ``
- `README.md:105-111`: `## Reporting a bug` with the three bullets and the closing note, verbatim for `/pgfe`.
- `README.md:130-131`: `The addon's own icons come from [Open Iconic](https://github.com/iconic/open-iconic) by Waybury` / `(MIT): …`

```
$ grep -nE '^[[:space:]]*[0-9]+[.)][[:space:]]' README.md
(no output)
```

## E5 — Censuses (default scope, and the load list)

```
$ git ls-files '*.lua' | grep -vE '^(libs/|tests/_kit/)' | xargs wc -l | sort -n | tail -3
   676 tests/test_panel_layout.lua
  1359 modules/Panel.lua
 15541 total
$ git ls-files '*.lua' | grep -vE '^(libs/|tests/_kit/)' | wc -l
77
$ loadlist() { find . -maxdepth 1 -name '*.toc' -exec cat {} + | tr -d '\r' | grep -v '^#' | grep -iE '\.lua[[:space:]]*$' \
    | sed 's|\\|/|g; s/[[:space:]]*$//' | grep -v '^libs/' | sort -u; }; loadlist | wc -l
34
$ for f in modules/*.lua core/PGFBridge.lua; do grep -cE 'NS\.Debug(Changed|Once|AtEnable)?\(' $f; done
modules/Apply.lua 7 · Diagnostics 0 · EnvInject 2 · Expression 0 · Filters 0 · Panel 2 · Presets 6 · RegionTags 0 · Regions 0 · Season 0 · Targeting 0 · core/PGFBridge.lua 0
$ grep -rnE '(Print|SetText|AddLine|label *=|tooltip *=|text *=)\(? *"[A-Za-z][^"]{6,}' --include='*.lua' core modules settings | grep -v 'L\['
core/LauncherSetup.lua:51:    label = "Ka0s Premade Groups Filter Extension",
core/SkinSetup.lua:170:if #NS.SKIN_OPTIONS == 0 then NS.SKIN_OPTIONS[1] = { value = DEFAULT, text = "Ka0s Default" } end
$ grep -rnE 'lastSkip|DebugSteady|DebugQuiet' --include='*.lua' core modules settings
(no output)
```

Scope: the first three commands use the default scope. The `NS.Debug` and literal sweeps cover
`core modules settings`, which are the shipped authored files, so `tests/` is out.

## E6 — PGE-30 / PGE-31: timers the stand-down cannot cancel (load list)

```
$ loadlist | xargs grep -nE 'C_Timer|NewTicker|NewTimer|OnUpdate'
core/SkinSetup.lua:382:    if why == "combat" and not noticeWaiting and type(_G.C_Timer) == "table" and _G.C_Timer.After then
core/SkinSetup.lua:384:        _G.C_Timer.After(NOTICE_RETRY, function()
settings/OptionsSetup.lua:127:    -- AceTimer, so the client's C_Timer.After; without it the drag commits every frame.
settings/OptionsSetup.lua:129:        if C_Timer and C_Timer.After then return C_Timer.After(delay, fn) end
```

- `core/SkinSetup.lua:359`: `local NOTICE_RETRY = 5   -- seconds between asks while the player is in combat`
- `core/SkinSetup.lua:369`: `set = function(v) local g = noticeGlobal(); if g then g.skinNotice = v end end,`
- `core/SkinSetup.lua:375-379`: `if NS.IsStoodDown and NS.IsStoodDown() then` / `-- A stood-down addon shows nothing, but a seen record still silences the rest (SG-L3).` / `O.SkinNotice(nil, noticeStore, true)` / `return nil, "standdown"`
- `core/SkinSetup.lua:384-387`: `_G.C_Timer.After(NOTICE_RETRY, function()` / `noticeWaiting = false` / `NS.MaybeShowSkinNotice()` / `end)`. The callback re-enters the function that armed it, so it re-arms every 5 s while the notice answers `combat`.
- `docs/schema.md:60`: `| \`skinNotice\` | none | The one-time skin notice's record … written by the library through \`core/SkinSetup.lua\`'s \`noticeStore\`, including while stood down. …`
- `settings/OptionsSetup.lua:128-131`: `scheduleTimer = function(fn, delay)` / `if C_Timer and C_Timer.After then return C_Timer.After(delay, fn) end` / `fn()` / `end,`

The standard, `slash-commands.md:216`: "**The one-shot `C_Timer.After` retry is the shape that breaks this most often** (v2.127.0): … The skin notice's combat retry in the per-addon `core/SkinSetup.lua` (`C_Timer.After(NOTICE_RETRY, …)` inside `NS.MaybeShowSkinNotice`, whose stood-down branch can still write `db.global.skinNotice`) is the measured case".

The stand-down list holds no timer cancel:

```
$ loadlist | xargs grep -nE 'Unregister(All)?Events?|UnregisterMessage|UnregisterBucket|CancelTimer|CancelAllTimers|:Cancel\(|SetScript\("OnUpdate", *nil\)'
core/PGFE.lua:130:    for _, row in ipairs(NS.FEATURE_EVENTS) do PGFE:UnregisterEvent(row[1]) end
core/SkinSetup.lua:305:    if pickerTarget then pickerTarget:UnregisterAllEvents(); pickerTarget = nil end
modules/Panel.lua:1231:        combatWatch:UnregisterAllEvents()
```

## E7 — PGE-32: private event frames in an AceEvent-embedding addon (load list)

```
$ loadlist | xargs grep -nE 'Register(Unit)?Event|RegisterMessage|RegisterBucketEvent'   (call sites, helper definitions omitted)
core/PGFE.lua:41:        NS.SafeRegisterEvent(self, row[1], row[2], NS.rejectedEvents)
core/SkinSetup.lua:348:        NS.SafeRegisterEvent(pickerTarget, "PLAYER_REGEN_ENABLED", nil, NS.rejectedEvents)
modules/Panel.lua:1229:        NS.SafeRegisterEvent(combatWatch, "PLAYER_REGEN_DISABLED", nil, NS.rejectedEvents)
```

- `core/PGFE.lua:9`: `local PGFE = LibStub("AceAddon-3.0"):NewAddon(NS, addonName, "AceConsole-3.0", "AceEvent-3.0")`
- `modules/Panel.lua:1226`: `combatWatch = CreateFrame("Frame")`
- `core/SkinSetup.lua:342`: `pickerTarget = _G.CreateFrame("Frame")`
- `events-frames-taint.md`, *The boundary watcher*: "**An addon that embeds AceEvent-3.0 gets no such carve-out.** … a watcher frame beside it is the per-module event frame the first bullet forbids".

## E8 — PGE-05 / PGE-12: the conformance suite and the refusal by hold

- `tests/test_disabled.lua:172-176`: `for _, row in ipairs(NS.FEATURE_EVENTS) do` / `m.__fireUnconditional(NS.addon, row[1], "player")` / `NS.addon[row[2]](NS.addon, row[1], "player")` / `end` / `m.__fireUnconditional(NS.addon, "PLAYER_REGEN_DISABLED")`. Both returns are discarded. Line 174 calls the feature handler directly, but nothing reaches a `PLAYER_REGEN_DISABLED` handler.
- `tests/test_disabled.lua:144`, `:181`, `:193`, `:459`: the `-- red under:` comments for steps 3, 6 (two) and 10.
- `tests/test_disabled.lua:126`, `:128`: `test("disabled 1: enabled, the addon registers exactly the six events it declares", …` / `assertEqual(on.R, declared(NS), "R_on is NS.FEATURE_EVENTS")`. The baseline is taken with test mode off, so the combat watch is not in `R_on`.
- `tests/test_disabled.lua:270`, `:272`, `:288`, `:289`: `skin`, `test`, `apply` and `clear` each assert `onlyLine(m, disabledLine(NS))`, so the feature-verb SHOULD is implemented.

```
$ grep -n 'Not available during a performance capture' tests/test_disabled.lua locales/enUS.lua
(no output)
```

- `settings/Slash.lua:136`: `isEnabled    = function() return not NS.IsStoodDown() end,`
- `slash-commands.md:299`: "What it **MUST NOT** do, once it refuses at all, is print the disabled line under the `perf` hold alone."

## E9 — Hooks, against wow-ui-source

```
$ grep -rnE 'hooksecurefunc|HookScript' --include='*.lua' . | grep -v -e /libs/ -e /tests/_kit/ | grep -v '^./tests/'   (calls only)
./core/PGFBridge.lua:185:    hooksecurefunc(ns, "PutPremadeRegionInfo", fn)
./core/PGFBridge.lua:196:    hooksecurefunc(d, "SwitchToPanel", onChange)
./core/PGFBridge.lua:197:    d:HookScript("OnShow", onChange)
./core/PGFBridge.lua:198:    d:HookScript("OnHide", onChange)
./modules/Panel.lua:148:    widget:HookScript("OnEnter", function(self)
./modules/Panel.lua:155:    widget:HookScript("OnLeave", function(self)
./modules/Panel.lua:1146:    f:HookScript("OnHide", function() NS.CloseMenu() end)
./modules/RegionTags.lua:107:        hooksecurefunc(name, fn)
./settings/Panel.lua:398:    ctx.panel:HookScript("OnShow", function() Helpers.RefreshPanel(ctx, false) end)
$ gh api repos/Gethe/wow-ui-source/commits/live --jq .sha
440c243e015489ff216f2f57a92530ee10643c2d
$ curl … wow-ui-source/440c243e…/Interface/AddOns/Blizzard_GroupFinder/Mainline/LFGList.lua | grep -nE '^function (LFGListSearchEntry_Update|LFGListApplicationViewer_UpdateApplicantMember)\('
2068:function LFGListApplicationViewer_UpdateApplicantMember(member, appID, memberIdx, status, pendingStatus)
3300:function LFGListSearchEntry_Update(self)
```

These are cited as `wow-ui-source@440c243e:Interface/AddOns/Blizzard_GroupFinder/Mainline/LFGList.lua:2068`
and `:3300`. The other hooks target PGF's own namespace and dialog (PGF 7.6.2, `docs/ARCHITECTURE.md`
*PGF seams*) or the addon's own frames.

## E10 — PGE-33: complexity, measured

```
$ ~/.claude/dev-copilot/bin/ka0s-bounded bash tests/_kit/run-automated-tests.sh --suite complexity --no-bundle
PremadeGroupsFilterExtension 1.0.0 — automated tests — 20261208-012931
  complexity  pass  — 3 warnings (fun rate 0.00), 11624 NLOC / 1676 funcs, avg NLOC 6.1, avg CCN 2.1 (max 21), avg tokens 54.7 (recorded, non-gating)
  verdict: green
  record:  newest bundle 20261104-042256 measured ba5a536, 73 commit(s) behind HEAD — its figures describe a tree this one is no longer
exit=0
```

To name the three warnings, the runner's own two steps were re-run verbatim from
`tests/_kit/run-automated-tests.sh:516-522`: the `lizard_sighted.lua shadow` copy, then
`lizard -l lua -L 1500 -x "./libs/*" -x "./tests/_kit/*" .` inside the shadow. That is the runner's
fixed command, not a hand-rolled run over the tree.

```
  NLOC    CCN   token  PARAM  length  location
      17     21    163      0      19 Panel.UpdateVisibility@1273-1291@./modules/Panel.lua
      35     16    240      1      41 build@163-203@./tests/loader.lua
      21     18    195      1      21 extent@214-234@./tests/test_skin.lua
```

- `modules/Panel.lua:1273`: `function Panel.UpdateVisibility()`. Lines `:1274-1276` are `local docked = dialogShowsPanel()` / `local alone = not docked and testMode and not stoodDown()` / `local want = docked or alone`, which is guarding.
- `docs/automated-tests/20261104-042256/manifest.json:16`: `"complexity": { "status": "pass", … "warnings": 1, "maxCcn": 18, … "blindFiles": 0, "crashedFiles": 0, …`
- `docs/automated-tests/RESULTS.md`, watch list: `| \`extent\` | 18 | \`tests/test_skin.lua\` | **Peel next.** …` and `| 1000–1500 (on notice) | \`modules/Panel.lua\` | 1192 | on notice: …`

```
$ git rev-list --count ba5a536..HEAD
73
$ for d in docs/automated-tests/2*/; do grep -o '"release": *[^,]*' $d/manifest.json; done   (non-null only)
20261009-082905 "release": "0.1.0"
20261010-195814 "release": "1.0.0"
```

No watch-list entry reads **Accepted**, so anti-pattern #53 does not apply.

## E11 — PGE-34: the single-client reason

- `README.md:9`: `Retail only. A small companion to [Premade Groups Filter](https://www.curseforge.com/wow/addons/premade-groups-filter)`
- `docs/ARCHITECTURE.md:36`: `luacheck. Retail only (\`## Interface: 120105\`). The design is`
- `clients.md`, §2: "A single-client addon **MUST** record that reason in two places: its README, in the supported-clients sentence of the description (documentation-§1), and its `docs/ARCHITECTURE.md`, in the per-client feature table's place (clients-§4)."
- `PremadeGroupsFilterExtension.toc:1-3`: `## Interface: 120105` / `## AllowLoadGameType: standard` / `## ExcludeLoadGameType: camelot`. The TOC shape itself is correct.

## E12 — PGE-35 / PGE-36: the hub

```
$ wc -l docs/ARCHITECTURE.md
585 docs/ARCHITECTURE.md
```

- `docs/ARCHITECTURE.md:535-546`, `### Conditional`, has rows for `perf-analysis/README.md`, `slash-dispatch.md`, `profiles.md`, `debug.md`, `midnight-quirks.md`, `forever-quirks.md`, `compat-layer.md` and `message-bus.md`. There is no row for `known-limitations.md`, `taint.md` or `forever-probes.md`.
- `docs/ARCHITECTURE.md:543`: `| \`midnight-quirks.md\` | Present | Always (documentation-§3): the vendored client-quirks catalog (client-quirks-§1); the addon's own section is empty |`
- Section spans, from the headings:
  - Known Limitations `:484-515` (about 32 lines)
  - Taint Notes `:236-268` (about 33)
  - Event Subscriptions `:191-234` (44)
  - Settings Schema `:102-137`
  - Module Map `:68-100`
- Non-mandated sections and their spans:
  - Contracts `:48-66`
  - PGF seams `:270-298`
  - EllesmereUI seams `:300-338`
  - The title-bar marks `:340-373`
  - Tooltip placement `:375-401`
  - Frame layering `:403-429`
  - Injected variables `:431-450`
  - Expression block format `:452-482`

## E13 — PGE-37: own-tree citations and counts (live docs)

```
$ git ls-files -z -- '*.md' ':!:docs/audits/**' ':!:docs/reviews/**' ':!:docs/automated-tests/*/**' ':!:docs/revendor/**' \
    ':!:docs/superpowers/**' ':!:libs/**' ':!:tests/_kit/**' \
  | xargs -0 grep -noE '(core|modules|settings|tests|defaults|locales|tools)/[A-Za-z_]+\.(lua|py):[0-9]+'
docs/ARCHITECTURE.md:578:modules/Panel.lua:954
$ sed -n 954,956p modules/Panel.lua
    b:SetScript("OnEnter", function(self, ...)
        self.__tip = (not stoodDown()) and self.__words or nil
        if enter then return enter(self, ...) end
$ sed -n 969,971p modules/Panel.lua
    if f.CloseButton then f.CloseButton:Hide() end
    local hb = NS.HeaderButtons(f, {
        frame = f, place = false, close = false, hideOnSettings = dialog,
```

Retired `§N.M` notation over the same scope (the documentation-§6 command) gives `0`.

The count sweep covers root `*.md`, `docs/*.md` and `docs/automated-tests/README.md`. It excludes
`RESULTS.md` (generated) and the frozen stores. It returns 16 hits, a superset: some name their
members right after, and those are compliant.

```
docs/ARCHITECTURE.md:146:three reaction sites      docs/ARCHITECTURE.md:226:four `hooksecurefunc` hooks
docs/ARCHITECTURE.md:273:ten seams                 docs/ARCHITECTURE.md:540:17 commands
docs/ARCHITECTURE.md:545:6 shims                   docs/ARCHITECTURE.md:577:six `NS.FEATURE_EVENTS` rows
docs/automated-tests/README.md:11:four suites       docs/data-flow.md:90:Three events
docs/module-map.md:74:four tabs                    docs/performance.md:44:three registration sites
docs/performance.md:49:6 `NS.FEATURE_EVENTS` rows  docs/smoke-tests.md:73:four tabs
docs/smoke-tests.md:77:three tabs                  docs/test-cases.md:76:six events
docs/testing.md:34:six feature events              docs/testing.md:64:four suites
```

The ones filed are those that carry no date and no member list: `ARCHITECTURE.md:540`, `:545`
and `:577`, `performance.md:44` and `:49`, and `testing.md:34`.

Checks on the counts themselves: `NS.COMMANDS` has 17 entries (`settings/Slash.lua:23-60`). The
compat shim grep `cat core/Compat*.lua | grep -cE '^\s*function\s+[A-Za-z_][A-Za-z0-9_]*\.'` gives
`0` addon-specific shims, and `core/Compat.lua:14-37` assigns six library-backed members.

## E14 — PGE-38: the register row against its own sweep

- `docs/ARCHITECTURE.md:577` (Why): `… sweep at \`2c86d49\`: no \`OnUpdate\` handler, no timer of any kind (AceTimer removed, C-35), …`
- `docs/performance.md:41-44`: `repeating timer or AceTimer (removed, C-35). There are two one-shot \`C_Timer.After\` sites. One is` / `` `settings/OptionsSetup.lua`'s `scheduleTimer`, … The other is the skin notice's combat retry in `` / `` `core/SkinSetup.lua`'s `NS.MaybeShowSkinNotice` (see the table). …``
- The timer sites themselves are in E6.

## E15 — PGE-39, plus the re-vendor store

- `locales/enUS.lua:163`: `L.MAX_AGE               = "Max group age"`
- `modules/Panel.lua:606`: `local _, text = checkRow(f, body, "maxAgeEnabled", L.MAX_AGE, y, L.MAX_AGE_TOOLTIP)`

```
$ grep -rnE '"[^"]*\bMax [a-z]' --include='*.lua' settings core modules locales
locales/enUS.lua:66:L.MSG_BAD_AGE      = "Max age must be a whole number of minutes from 1 to 240."
locales/enUS.lua:163:L.MAX_AGE               = "Max group age"
```

Only the label (`:163`) is filed. `:66` is an error message, not a label.

Re-vendor store (`AUDIT.md`'s command, `horizon=2026-10-22`):

```
vendored: v1.75.0 v1.75.1 v1.75.2 v1.76.0 v1.77.0 v1.80.0 … v1.113.0 v1.124.0 v1.124.1   (25 tags)
recorded: (the same 25 tags)
unrecorded: (none)
```

## E16 — Hygiene checks that passed

`.gitattributes` (whole tracked set):

```
$ tr -d '\r' < .gitattributes | grep -n '^\* text=auto eol=\(crlf\|lf\)$'      → 26:* text=auto eol=crlf
$ tr -d '\r' < .gitattributes | grep -nE '^\*\.(sh|py) text eol=lf$'           → 36:*.sh text eol=lf / 37:*.py text eol=lf
$ tr -d '\r' < .gitattributes | grep -c ' binary$'                             → 20
$ tr -d '\r' < .gitattributes | diff - <line-endings.md:164-247, the client-bound body>   → (no output)
$ git ls-files -z | xargs -0 sh -c '<the agent's byte-count check (e)>' sh | tr -cd "\0" | wc -c
0
```

Packaging checks (a), (b) and (c) print nothing. The relevant `.pkgmeta` lines are
`.pkgmeta:15` (`- tools`), `:16-17` (`- CLAUDE.md`, `- DEPENDENCIES.md`) and `:20`
(`- media/screenshots`).

Labels:

```
$ gh label list --json name,color
state:untriaged ff0000 · state:done 00ff00 · state:triaged ffff00 · state:will-not-do 0000ff
severity:critical 110000 · severity:high 110800 · severity:medium 111100 · severity:low 001100
```

Logo headers:

```
$ od -An -tu1 -N18 media/logos/premadegroupsfilterextension.logo.128.tga
   0   0   2   0   0   0   0   0   0   0   0   0 128   0 128   0  32  40
```

Type 2, 128×128, 32-bit. The 512 landing render has the same type and bit depth, with `0 2 0 2`
for the size.

Quirks block:

```
$ sed -n '4,322p' docs/midnight-quirks.md | diff - ../WowAddonStandards/standards/standards/client-quirks.md
(no output)
```

`docs/midnight-quirks.md:3` reads `<!-- BEGIN VENDORED: quirks catalog v2.127.0 (source: WowAddonStandards) -->`.

Code-level sweeps over `core modules settings`, each with no output:

```
grep -rnE '(Send|Register)Message\("Ka0s_'
grep -rnE 'SendChatMessage|macrotext'
grep -rnE 'WOW_PROJECT_|GetBuildInfo'
grep -rn 'SetFrameStrata("'
grep -rnE 'SetFrameLevel\([0-9]'
grep -rn 'LSM30_'
grep -rn 'EllesmereUIDB'
grep -rn 'stockDefault'
grep -rnE 'Create\("Keybinding"\)|SetBinding\(|SaveBindings|KeybindListener'
grep -rn 'ScrollUp-Up|ScrollDown-Up'
grep -rn 'DevTools_Dump'
grep -rnE '"(Sample|Mock)[a-z]+'
grep -rnE 'SettingsPanel|HideUIPanel|ToggleGameMenu|OpenToCategory'   (one comment hit, core/Constants.lua:9)
```

Close button:

```
grep -rn 'MakeCloseButton(' → ./core/CoreSetup.lua:93:    return lib.MakeCloseButton(parent, onClick, addonName)
```

That is the wrapper only. The `ANCHOR_` sweep finds only `ANCHOR_NONE` (`core/WidgetsSetup.lua:51`,
`modules/Panel.lua:150`, `:186`).

One-way registration (not filed). `libs/LibKa0s/Skin.lua:709-717` reads `--- Call \`fn(source, skin)\`
after each change of the owner's skin. …` / `function lib:OnLooksChanged(owner, fn)`, and the
library has no `Off`/unregister counterpart. The host body
`modules/Panel.lua:1157-1159` reads `local function onLooksChanged()` /
`if not Panel.frame or stoodDown() then return end` / `Panel.Refresh()`.
