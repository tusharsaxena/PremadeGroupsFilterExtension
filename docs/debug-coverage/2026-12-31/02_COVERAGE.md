# Premade Groups Filter Extension: debug coverage, coverage and counts, 2026-12-31

## Each flow against the output

| Flow | Trace | Report | Not covered |
|---|---|---|---|
| F1 login | `[Init]`, `[Migrate]`, `[Launcher]`, `[Preset]`, `[Env]` | `identity`, `dependencies` | the versions of PGF and PremadeRegions (DC-1) |
| F2 off and on | `[Set]`, `[Lifecycle]` | `identity` | |
| F3 panel shown | `[Panel]` | `pgf` | |
| F4 season data | `[Season]`, `[Set]` for the level Smart picks | `pgf` | |
| F5 apply | `[Apply]` | `filters`, `pgf` | |
| F6 clear | `[Clear]` | `pgf` | |
| F7 filter options | `[Set]` | `filters` | |
| F8 filters switch | `[Set]`, `[Apply]` or `[Clear]` | `settings` | |
| F9 settings | `[Set]` | `settings` | |
| F10 profile | `[Profile]`, `[Set]` | `identity` | |
| F11 presets | `[Preset]` | `pgf` | |
| F12 blocklist | `[Blocklist]` | `dependencies` | |
| F13 each result | the hook, the spec, a name that cannot be read | `dependencies`, `pgf` | ruled out on purpose, `docs/debug.md` |
| F14 spec | `[Env]` | `pgf` | |
| F15 tags, tooltip, menu | none | `dependencies` | ruled out on purpose, `docs/debug.md` |
| F16 test mode | `[Set]`, `[Panel]` | `identity` | |
| F17 skin picker | `[Skin]`, `[Set]` when closed | `settings` | |
| F18 pages | `[Cfg]`, `[TIMING]` | `timing` | |
| F19 refused input | `[Cmd]`, `[Panel]` | none needed | |
| F20 errors | `[Panel]` for the focus change | none needed | the other two fall back to an answer, and nothing is lost |

Every main flow has a line for each way it can end, or a ruling in `docs/debug.md`.

## Bug reports tried

The same five as in `docs/debug-coverage/2026-12-30/02_COVERAGE.md`. The CurseForge journal still holds no comments for this addon.

| Report | From the log and the report now |
|---|---|
| "My best levels never load" (#6) | Yes. `[Season] data requested`, then `waiting for data` with no arrival after it. The report says `season no data`. |
| "Apply refuses, I picked no region" (#8) | Yes. A success lists the conditions that were written, so a missing region shows. |
| "Clear changed my own filter text" (#9) | Partly, on purpose. The log counts characters. The text is the player's and is not logged. |
| "The panel does not show" | Yes. `[Panel] hidden:` gives the reason, and the report says what PGF's window is on. |
| "I blocked a leader and the group is still there" | Yes. The line says when the shown groups were not filtered again, and the report shows the switch. |

One more was tried, since this addon reads PGF's insides: "it broke after Premade Groups Filter updated". The log names the first missing
part. Neither output says which version of PGF is installed (DC-1).

## The counts

Made headless, with the suite's fakes, by the script below. They are not counts from the game. "Before" is the bundle of
2026-12-30, which played the same session.

| | Before | Now |
|---|---|---|
| Lines in a normal session (steps 1 to 3) | 85 | 102 |
| Lines in a steady state of 100 passes (step 4) | 0 | 0 |
| Lines in the report, running | 49 | 55, of 1200 allowed (19 are the library's) |
| Lines in the report, stood down | 49 | 55 |
| Trace lines written with logging off | 0 | 0 |
| Calls made on the way to a debug call with logging off | 662 | 12 |

The steps marked `+` are new in this script. They play what the session leaves out, and are counted apart: 29 lines, and 5 more calls
with logging off. The three lines in the buffer with logging off are the `/pgfe blocklist` report, which a player asked for.

The 17 calls left are not work done for the log:

- `core/PGFE.lua:167` to `:171` run once at login, for a line the console holds on purpose until logging is on.
- `core/PGFE.lua:93`, `:101` and `modules/PanelRows.lua:312` hand over a value that is already there, once per profile copy, profile
  reset or refused number. `modules/PanelRows.lua` had read the same text one line earlier.
- `modules/Presets.lua:127` passes a message name through `tostring` when a preset is saved without PGF's part. The name is always text
  there (`capturePGF` returns one with every empty part), and `tostring` hands text back as it is, so nothing is built.

```text
cap: 1200
-- + the other filter options, one by one: 6
   09:42:02 | [Set] filters.noSameSpec = true
   09:42:02 | [Set] filters.composition = Any
   09:42:02 | [Set] filters.playstyles = Any
   09:42:02 | [Set] filters.regions = Any
   09:42:02 | [Set] filters.maxAge = 20
   09:42:02 | [Set] filters.experiencedLeader = true
-- + an age refused, and a level the panel accepts: 2
   09:42:02 | [Panel] max age '0' refused: 20 kept
   09:42:02 | [Set] filters.keyLevel = 15
-- + Smart moves the level at Apply: 3
   09:42:02 | [Set] filters.smartKeyLevel = true
   09:42:02 | [Set] filters.keyLevel = 14
   09:42:02 | [Apply] ok: 4 dungeon rows, range 14-14, filters: ( mpmapintime and mpmapmaxkey >= 14 ) and not pgfe_blocked, 174 expr chars, searched
-- + apply with key targeting off: 3
   09:42:02 | [Set] filters.keyTargeting = false
   09:42:02 | [Apply] ok: dungeon rows untouched, filters: ( mpmapintime and mpmapmaxkey >= 14 ) and not pgfe_blocked, 174 expr chars, searched
   09:42:02 | [Set] filters.keyTargeting = true
-- + a preset saved and loaded on another category: 3
   09:42:02 | [Preset] saved 'Raid' (pgf MSG_PRESET_PGF_NOT_DUNGEONS)
   09:42:02 | [Preset] loaded 'Raid' (pgf MSG_PRESET_PGF_NONE)
   09:42:02 | [Preset] deleted 'Raid'
-- + a leader name the client protects, x100: 1
   09:42:02 | [Env] a leader's name could not be read: no region, never blocked
-- + the same note stored again: 5
   09:42:02 | [Blocklist] blocked Mockamy-Testrealm (2 listed)
   09:42:02 | [TIMING] blocklist redraw (first): 0.0 ms heap +0.1 MB
   09:42:02 | [Blocklist] note changed for Mockamy-Testrealm
   09:42:02 | [Blocklist] unblocked Mockamy-Testrealm (1 listed)
   09:42:02 | [TIMING] blocklist redraw: 0.0 ms heap +0.1 MB
-- + a profile copied: 3
   09:42:02 | [Profile] switched to 'Alt'
   09:42:02 | [Profile] switched to 'Default'
   09:42:02 | [Set] copied profile 'Alt' → 'Default'
-- + the one-time skin notice, then not again: 0
-- + the empty blocklist asked for: 3
   09:42:02 | [Blocklist] unblocked Leader-Testrealm (0 listed)
   09:42:02 | [TIMING] blocklist redraw: 0.0 ms heap +0.1 MB
   09:42:02 | [Cmd] refused blocklist: the list is empty
Lines per step, logging on:
   5  1 login, first loading screen, then debug on
   1  2 panel: PGF opens on another category
   1  2 panel: PGF minimized on Dungeons
   4  2 panel: first shown, no season data yet
   1  2 apply: refused, season data still loading
   2  2 season: the data arrives
   3  2 panel: closed, opened
   2  2 panel: folded, unfolded
   3  2 filters: four options changed on the panel
   1  2 filters: a key level refused
   1  2 apply: with the button
   1  2 clear: with the button
   1  2 apply: refused, in combat
   1  2 apply: refused, another category
   1  2 apply: refused, minimized
   3  2 apply: refused, all timed
   3  2 apply: refused, bad level
   1  2 apply: refused, a part of PGF missing
   1  2 apply: refused, damaged block
   4  2 filters switched off, and on, dialog open
   4  2 filters switched off, and on, dialog closed
   3  2 preset: saved, loaded, deleted
   3  2 preset: no name, unknown name
   2  2 preset: loaded in combat
   2  2 blocklist: blocked and unblocked from the menu
   1  2 blocklist: blocked in combat, no refilter
   3  2 blocklist: twice, a bad name, not listed
   1  2 blocklist: a note changed
   3  2 blocklist: the report
   5  2 commands with no argument, or a wrong one
   6  2 test mode: on, off
   2  2 test mode: refused in combat
   6  2 test mode: ended by combat
   1  2 spec changed
   3  2 profile: switched, and back
   3  2 profile: reset all
   2  2 skin picker: due in combat, then shown
   0  2 skin picker: closed
   2  3 settings: both pages opened
   1  3 a setting
   1  3 a color
   1  3 a setting refused
   0  3 combat in and out
   0  3 a loading screen
   7  3 off, a verb refused, on
   0  (first) PGF's dialog reports a change
   0  4 PGF's dialog reports a change x100
   0  (first) season data again
   0  4 season data again x100
   0  (first) a loading screen
   0  4 a loading screen x100
   0  (first) the spec event, same spec
   0  4 the spec event, same spec x100
   0  (first) combat in and out
   0  4 combat in and out x100
   0  (first) a search result through PGF's filter
   0  4 a search result through PGF's filter x100
   0  (first) a search row drawn, a tooltip shown
   0  4 a search row drawn, a tooltip shown x100
   0  (first) a panel refresh
   0  4 a panel refresh x100
   6  + the other filter options, one by one
   2  + an age refused, and a level the panel accepts
   3  + Smart moves the level at Apply
   3  + apply with key targeting off
   3  + a preset saved and loaded on another category
   1  + a leader name the client protects, x100
   5  + the same note stored again
   3  + a profile copied
   0  + the one-time skin notice, then not again
   3  + the empty blocklist asked for
normal session (steps 1 to 3): 102 lines
played apart (+): 29 lines
steady state (step 4, 100 passes): 0 lines
report, running: 55 lines, capped=false
      identity       5 lines
      settings       4 lines
      filters        4 lines
      dependencies   5 lines
      pgf            4 lines
      skin           4 lines
      registration   4 lines
      launcher       1 lines
      timing         5 lines
      (library)      19 lines
report, stood down: 55 lines, capped=false
      identity       5 lines
      settings       4 lines
      filters        4 lines
      dependencies   5 lines
      pgf            4 lines
      skin           4 lines
      registration   4 lines
      launcher       1 lines
      timing         5 lines
      (library)      19 lines
logging off: 3 lines in the buffer, 17 calls made on the way to a debug call
     1  core/PGFE.lua:101 GetCurrentProfile
     1  core/PGFE.lua:167 ?
     1  core/PGFE.lua:168 ?
     1  core/PGFE.lua:168 tostring
     1  core/PGFE.lua:169 ?
     1  core/PGFE.lua:169 tostring
     1  core/PGFE.lua:170 ?
     1  core/PGFE.lua:170 tostring
     1  core/PGFE.lua:171 ?
     1  core/PGFE.lua:171 tostring
     1  core/PGFE.lua:93 GetCurrentProfile
     1  modules/Presets.lua:127 ?
     1  modules/Presets.lua:127 tostring
     2  modules/PanelRows.lua:312 Get
     2  modules/PanelRows.lua:312 GetText
```

Not measured: real loading times, the skin picker's queue behind another addon, and the one-time skin notice, which the library
had already claimed in this session. `tests/test_skin_picker.lua` plays the last two. The protected leader name is the kit's stand-in
for one, not the client's.

The commit gate before the bundle: 754 passed, 0 failed, 1 skipped, serial and with four jobs; luacheck 0 warnings, 0 errors in 86
files; no function above CCN 15; every performance budget kept.

## The measuring script

```lua
-- measure.lua: one normal session of the addon, headless, with its console lines counted.
-- From the addon's root: ka0s-bounded lua <this file> [lines]
local VERBOSE = arg and arg[1] == "lines"
local Loader = dofile("tests/_kit/loader.lua")
local Kit = {}
dofile("tests/_kit/secrets.lua")(Kit)
local load = dofile("tests/loader.lua")(".", dofile("tests/wow_mock.lua"))
local TAG = "MENU_LFG_FRAME_SEARCH_ENTRY"

-- The lines of the addon's own files that belong to a debug call: [file][line] = true.
local spans = {}
for _, file in ipairs(Loader.tocFiles("PremadeGroupsFilterExtension.toc")) do
  if not file:find("^libs/") then
    local fh = assert(io.open(file, "rb"))
    local src, at = fh:read("*a"), 1
    fh:close()
    while true do
      local s, e = src:find("NS%.Debug[A-Z]?%a*%s*%b()", at)
      if not s then break end
      local _, first = src:sub(1, s):gsub("\n", "")
      local _, more = src:sub(s, e):gsub("\n", "")
      spans[file] = spans[file] or {}
      for l = first + 1, first + 1 + more do spans[file][l] = true end
      at = e + 1
    end
  end
end

local function seasonData(m)
  m.mapTable = { 586, 587, 250, 585, 588, 399, 584, 249 }
  for i, id in ipairs(m.mapTable) do
    m.mapUIInfo[id] = { name = "D" .. id, mapID = id }
    m.seasonBest[id] = { intime = { level = i <= 4 and 14 or 13 } }
  end
end

local function session(logging)
  local NS, _, m = load{ realmName = "Testrealm", mapTable = {} }
  local changed   -- PGF's dialog telling its hooks that it changed
  local d = m.pgf.dialog
  function d:HookScript(_, fn) changed = fn end
  d.shown = false
  -- the hook is installed at file load, so install it again on the recorder
  NS.Bridge.HookDialog(function() if not NS.IsStoodDown() then NS.Panel.UpdateVisibility() end end)
  NS.addon:OnInitialize()
  NS.addon.db.profile.skin.pickerSeen = true
  NS.addon.db.global.skinNotice = 99
  NS.addon:OnEnable()
  local D, P, B, F, Pr = NS.DebugLog, NS.Panel, NS.Blocklist, NS.Filters, NS.Presets
  local buffer, rows = D.buffer, {}
  local function slash(s) NS.addon:OnSlashCommand(s) end
  local function step(name, fn, quiet)
    local before = #buffer
    local ok, err = pcall(fn)
    if not ok then io.stderr:write("STEP FAILED ", name, ": ", tostring(err), "\n") end
    rows[#rows + 1] = { name = name, n = #buffer - before, quiet = quiet }
    if VERBOSE and logging then
      print(("-- %s: %d"):format(name, #buffer - before))
      for i = before + 1, #buffer do print("   " .. (buffer[i]:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""))) end
    end
  end
  local function combat(on)
    m.inCombat = on
    m.fireEvent(on and "PLAYER_REGEN_DISABLED" or "PLAYER_REGEN_ENABLED")
  end
  local function click(b) b:__fire("OnClick") end
  local function menu(leader)
    m.C_LFGList.GetSearchResultInfo = function() return { leaderName = leader } end
    local pick
    B.OnSearchEntryMenu({ resultID = 1 }, { CreateDivider = function() end,
      CreateButton = function(_, _, fn) pick = fn end })
    if pick then pick() end
  end

  step("1 login, first loading screen, then debug on", function()
    m.fireEvent("PLAYER_ENTERING_WORLD")
    if logging then D:SetEnabled(true) end
  end)

  -- the panel
  step("2 panel: PGF opens on another category", function()
    d.shown, d.activeId = true, "c3f0" changed()
  end)
  step("2 panel: PGF minimized on Dungeons", function()
    d.activeId, d.activePanel = "c2f4", { name = "mini" } changed()
  end)
  step("2 panel: first shown, no season data yet", function() d.activePanel = m.pgf.panel changed() end)
  step("2 apply: refused, season data still loading", function() slash("apply") end)
  step("2 season: the data arrives", function() seasonData(m) m.fireEvent("CHALLENGE_MODE_MAPS_UPDATE") end)
  step("2 panel: closed, opened", function() d.shown = false changed() d.shown = true changed() end)
  step("2 panel: folded, unfolded", function() click(P.frame.headerClick) click(P.frame.headerClick) end)

  -- the filters
  step("2 filters: four options changed on the panel", function()
    F.Set("smartKeyLevel", false) F.Set("keyLevel", 14) F.TogglePlaystyle("learning")
    F.ToggleRegion("oce", NS.Regions.GetPortal()) P.Refresh()
  end)
  step("2 filters: a key level refused", function()
    local b = P.frame.levelBox
    b:SetText("99") b:__fire("OnEnterPressed") b:SetText("14") b:__fire("OnEnterPressed")
  end)

  -- apply, clear
  step("2 apply: with the button", function() click(P.frame.applyButton) end)
  step("2 clear: with the button", function() click(P.frame.clearButton) end)
  local function refused(name, before, after)
    step("2 apply: refused, " .. name, function() before() slash("apply") after() end)
  end
  refused("in combat", function() m.inCombat = true end, function() m.inCombat = false end)
  refused("another category", function() d.activeId = "c3f0" end, function() d.activeId = "c2f4" end)
  refused("minimized", function() d.activePanel = {} end, function() d.activePanel = m.pgf.panel end)
  refused("all timed", function() F.Set("keyLevel", 2) end, function() F.Set("keyLevel", 14) end)
  refused("bad level", function() F.Set("keyLevel", 99) end, function() F.Set("keyLevel", 14) end)
  refused("a part of PGF missing", function() d.kept, d.RefreshButton = d.RefreshButton, nil end,
    function() d.RefreshButton = d.kept end)
  refused("damaged block", function() m.pgf.panel.state.expression = NS.Expression.MARK_BEGIN .. "\n( age <= 5 )" end,
    function() m.pgf.panel.state.expression = "" end)
  step("2 filters switched off, and on, dialog open", function() F.SetActive(false) F.SetActive(true) end)
  step("2 filters switched off, and on, dialog closed", function()
    local keep = d.activePanel
    d.activePanel = nil F.SetActive(false) F.SetActive(true) d.activePanel = keep
  end)

  -- presets
  step("2 preset: saved, loaded, deleted", function() Pr.Save("Keys") P.SelectPreset("Keys") Pr.Delete("Keys") end)
  step("2 preset: no name, unknown name", function() Pr.Save(" ") Pr.Load("Gone") Pr.Delete("Gone") end)
  step("2 preset: loaded in combat", function()
    Pr.Save("Keys") m.inCombat = true P.SelectPreset("Keys") m.inCombat = false
  end)

  -- the blocklist
  step("2 blocklist: blocked and unblocked from the menu", function()
    menu("Leader-Testrealm") menu("Leader-Testrealm")
  end)
  step("2 blocklist: blocked in combat, no refilter", function()
    m.inCombat = true slash("block Leader-Testrealm left the key") m.inCombat = false
  end)
  step("2 blocklist: twice, a bad name, not listed", function()
    slash("block Leader-Testrealm") slash("block -x") slash("unblock Other-Testrealm")
  end)
  step("2 blocklist: a note changed", function() B.SetNote("leader-testrealm", "late") end)
  step("2 blocklist: the report", function() slash("blocklist") end)
  step("2 commands with no argument, or a wrong one", function()
    slash("block") slash("unblock") slash("reset") slash("test maybe") slash("nonsense")
  end)

  -- test mode
  step("2 test mode: on, off", function() d.shown = false changed() slash("test on") slash("test off") end)
  step("2 test mode: refused in combat", function() m.inCombat = true slash("test on") m.inCombat = false end)
  step("2 test mode: ended by combat", function() slash("test on") combat(true) combat(false) end)
  d.shown = true changed()

  -- spec, profile, skin picker
  step("2 spec changed", function() m.specID, m.classFile = 262, "SHAMAN" m.fireEvent("ACTIVE_PLAYER_SPECIALIZATION_CHANGED") end)
  step("2 profile: switched, and back", function()
    local db = NS.addon.db
    db:SetProfile("Alt") NS.HideSkinPicker() db.profile.skin.pickerSeen = true db:SetProfile("Default")
  end)
  step("2 profile: reset all", function()
    NS.SchemaRuntime.Set("showRegionTags", false)
    NS.addon.Settings.Helpers.RestoreAllDefaults()
    NS.HideSkinPicker()
  end)
  step("2 skin picker: due in combat, then shown", function()
    NS.addon.db.profile.skin.pickerSeen = false
    m.inCombat = true NS.MaybeShowSkinPicker() combat(false)
  end)
  step("2 skin picker: closed", function()
    NS.HideSkinPicker() NS.addon.db.profile.skin.pickerSeen = true
  end)

  -- settings, combat, the stand-down
  step("3 settings: both pages opened", function()
    slash("config")
    for _, p in pairs(m.__subcategories) do p:Show() p:__fire("OnShow") end
    NS.addon.Settings.Helpers.SelectTab("blocklist", "list")
  end)
  step("3 a setting", function() slash("set hideBlockedLeaders false") end)
  step("3 a color", function() slash("set regionColors.oce 1 0 0") end)
  step("3 a setting refused", function() slash("set hideBlockedLeaders banana") end)
  step("3 combat in and out", function() combat(true) combat(false) end)
  step("3 a loading screen", function() m.fireEvent("PLAYER_ENTERING_WORLD") end)
  step("3 off, a verb refused, on", function() slash("disable") slash("apply") slash("enable") end)

  -- the steady state
  local function warm(name, fn)
    step("(first) " .. name, fn)
    step("4 " .. name .. " x100", function() for _ = 1, 100 do fn() end end, true)
  end
  warm("PGF's dialog reports a change", function() changed() end)
  warm("season data again", function() m.fireEvent("CHALLENGE_MODE_MAPS_UPDATE") end)
  warm("a loading screen", function() m.fireEvent("PLAYER_ENTERING_WORLD") end)
  warm("the spec event, same spec", function() m.fireEvent("ACTIVE_PLAYER_SPECIALIZATION_CHANGED") end)
  warm("combat in and out", function() combat(true) combat(false) end)
  warm("a search result through PGF's filter", function() m.pgf.PGF.PutPremadeRegionInfo({}, "Leader-Testrealm") end)
  m.C_LFGList.GetSearchResultInfo = function() return { leaderName = "Leader-Testrealm" } end
  warm("a search row drawn, a tooltip shown", function()
    local fs = { GetText = function() return "Keys" end, SetText = function() end }
    NS.RegionTags.OnSearchEntryUpdate({ resultID = 1, ActivityName = fs })
    B.OnSearchEntryTooltip({ AddLine = function() end, Show = function() end }, 1)
  end)
  warm("a panel refresh", function() P.Refresh() end)

  local reports = {}
  if logging then
    local function report(name)
      local r, per, order = D:BuildDiagnostics(), {}, {}
      if VERBOSE then for _, l in ipairs(r.lines) do
        print("   | " .. tostring(type(l) == "table" and (l.text or l.msg or l[2]) or l)) end end
      local real = NS.Diagnostics.Sections
      NS.Diagnostics.Sections = function() return {} end
      local bare = #D:BuildDiagnostics().lines
      for _, sec in ipairs(real()) do
        NS.Diagnostics.Sections = function() return { sec } end
        per[sec[1]], order[#order + 1] = #D:BuildDiagnostics().lines - bare, sec[1]
      end
      NS.Diagnostics.Sections = real
      per["(library)"], order[#order + 1] = bare, "(library)"
      reports[#reports + 1] = { name = name, n = #r.lines, capped = r.capped, per = per, order = order }
    end
    report("running")
    slash("disable") report("stood down") slash("enable")
    print("cap: " .. tostring(m.LibStub("LibKa0s-DebugLog-1.0").DIAG_MAX_LINES))
  end

  -- Played apart (new in this bundle): what the session above leaves out. Counted on its own.
  local function apart(name, fn) step("+ " .. name, fn) end
  apart("the other filter options, one by one", function()
    F.ToggleComposition("noSameSpec") F.ClearComposition() F.ClearComposition()
    F.TogglePlaystyle("learning") F.ClearPlaystyles() F.ClearRegions(NS.Regions.GetPortal())
    F.Set("maxAge", 20) F.Set("maxAge", 20) F.Set("experiencedLeader", true)
  end)
  apart("an age refused, and a level the panel accepts", function()
    local a, l = P.frame.ageBox, P.frame.levelBox
    a:SetText("0") a:__fire("OnEnterPressed")
    l:SetText("15") l:__fire("OnEnterPressed")
  end)
  apart("Smart moves the level at Apply", function() F.Set("smartKeyLevel", true) slash("apply") end)
  apart("apply with key targeting off", function()
    F.Set("keyTargeting", false) slash("apply") F.Set("keyTargeting", true)
  end)
  apart("a preset saved and loaded on another category", function()
    d.activeId = "c3f0" Pr.Save("Raid") P.SelectPreset("Raid") Pr.Delete("Raid") d.activeId = "c2f4"
  end)
  apart("a leader name the client protects, x100", function()
    local put = m.pgf.PGF.PutPremadeRegionInfo
    local restore = Kit.installSecretType(m)
    for _ = 1, 100 do pcall(put, {}, Kit.secret("Samplebob-Samplerealm")) end
    restore()
  end)
  apart("the same note stored again", function()
    B.Add("Mockamy-Testrealm", "slow") B.SetNote("mockamy-testrealm", "slow")
    B.SetNote("mockamy-testrealm", "fine now") B.Remove("Mockamy-Testrealm")
  end)
  apart("a profile copied", function()
    local db = NS.addon.db
    db:SetProfile("Alt") db.profile.skin.pickerSeen = true db:SetProfile("Default")
    NS.HideSkinPicker() db:CopyProfile("Alt") NS.HideSkinPicker()
  end)
  apart("the one-time skin notice, then not again", function()
    NS.addon.db.global.skinNotice = nil
    NS.MaybeShowSkinNotice() NS.HideSkinPicker() NS.MaybeShowSkinNotice()
  end)
  apart("the empty blocklist asked for", function() for _, e in ipairs(B.Entries()) do B.RemoveKey(e.key) end slash("blocklist") end)

  return rows, reports, #buffer
end

local rows, reports = session(true)
local normal, steady, extra = 0, 0, 0
print("Lines per step, logging on:")
for _, r in ipairs(rows) do
  print(("%4d  %s"):format(r.n, r.name))
  if r.quiet then steady = steady + r.n elseif r.name:find("^%+") then extra = extra + r.n elseif not r.name:find("^%(") then normal = normal + r.n end
end
print(("normal session (steps 1 to 3): %d lines"):format(normal))
print(("played apart (+): %d lines"):format(extra))
print(("steady state (step 4, 100 passes): %d lines"):format(steady))
for _, r in ipairs(reports) do
  print(("report, %s: %d lines, capped=%s"):format(r.name, r.n, tostring(r.capped)))
  for _, s in ipairs(r.order) do print(("      %-14s %d lines"):format(s, r.per[s])) end
end

-- Logging off: the buffer stays empty, and what is called on a debug call's own lines is counted.
local calls, total = {}, 0
local names = { [tostring] = "tostring", [string.format] = "string.format", [table.concat] = "table.concat" }
local function hook()
  local caller = debug.getinfo(3, "Sl")
  if not caller then return end
  local file = caller.source:gsub("^@", ""):gsub("^%./", "")
  if not (spans[file] and spans[file][caller.currentline]) then return end
  local callee = debug.getinfo(2, "fSn")
  if (callee.source or ""):find("DebugLog", 1, true) then return end
  local id = file .. ":" .. caller.currentline .. " " .. (names[callee.func] or callee.name or "?")
  calls[id], total = (calls[id] or 0) + 1, total + 1
end
debug.sethook(hook, "c")
local _, _, off = session(false)
debug.sethook()
print(("logging off: %d lines in the buffer, %d calls made on the way to a debug call"):format(off, total))
local list = {}
for id, n in pairs(calls) do list[#list + 1] = ("%6d  %s"):format(n, id) end
table.sort(list)
for _, l in ipairs(list) do print(l) end
```
