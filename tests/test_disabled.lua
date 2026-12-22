-- tests/test_disabled.lua — disabled means the addon is not running (slash-commands-§7).
--
-- The standard's ten steps, every one built from T.enableAddon() and the kit recorders
-- (tests/_kit/mock_record.lua): `__registrations`, `__timers()` (the live set), `__shownFrames`,
-- `__svWrites` / `__resetSvWrites`, `__printed` / `__resetPrinted`, `__fire` and
-- `__fireUnconditional`. Nothing is injected into NS.FEATURE_EVENTS or NS.STAND_*: the suite
-- asserts on the addon's own rows. The addon prints through the Lua global `print`, which
-- tests/wow_mock.lua captures in `m.prints`, so "nothing said" is asserted on both sinks.
--
-- Production takes only the `disabled` hold (the addon holds the performance-§12 exemption, so no
-- perf harness is wired). Step 10 and the C-16 case take the library's other reserved hold, `perf`,
-- by its library constant, as a test-only second holder production never takes.

local T = _G.PGFE_TEST
local test, assertEqual, assertTrue, assertFalse = T.test, T.assertEqual, T.assertTrue, T.assertFalse

local HOLD_PERF = (T.LibStub("LibKa0s-Lifecycle-1.0", true) or {}).HOLD_PERF or "perf"

local NAME = "PremadeGroupsFilterExtension"

-- The six game events the addon owns, pinned as literals (sorted). UI_SCALE_CHANGED and
-- DISPLAY_SIZE_CHANGED left with modules/EUISkin.lua (PG-06).
local PINNED = {
    "ACTIVE_PLAYER_SPECIALIZATION_CHANGED", "CHALLENGE_MODE_COMPLETED", "CHALLENGE_MODE_MAPS_UPDATE",
    "MYTHIC_PLUS_CURRENT_AFFIX_UPDATE", "PLAYER_ENTERING_WORLD", "PLAYER_SPECIALIZATION_CHANGED",
}

-- ── helpers ─────────────────────────────────────────────────────────────────────────────────────

-- The library's own event frames, which the addon neither registers nor can let go of: LibKa0s
-- v1.137.0's ForeverDB load scheduler hears PLAYER_ENTERING_WORLD from file load (ForeverDBLoad 1),
-- and the idle queue's frame does once a job is queued (Stepper 1). Not ours, so not counted.
-- From v1.138.0 this addon ships no ForeverDB (`LibKa0s forever: no.`), so that lookup answers nil.
local function libraryFrames(m)
    local own = {}
    local fdb = m.LibStub and m.LibStub("LibKa0s-ForeverDB-1.0", true)
    if fdb and fdb.__loadFrame then own[fdb.__loadFrame] = true end
    local st = m.LibStub and m.LibStub("LibKa0s-Stepper-1.0", true)
    if st and st.__idleFrame then own[st.__idleFrame] = true end
    return own
end

-- Every live registration's event name, sorted and joined: "" when nothing is registered.
local function registered(m)
    local out, own = {}, libraryFrames(m)
    for _, r in ipairs(m.__registrations()) do
        if not own[r.target] then out[#out + 1] = r.event end
    end
    table.sort(out)
    return table.concat(out, ",")
end

-- Fire `event` and answer how many of the addon's own handlers it reached (the library frames
-- above, registered for it now, are taken off the count).
local function fireOurs(m, event)
    local own, theirs = libraryFrames(m), 0
    for _, r in ipairs(m.__registrations()) do
        if own[r.target] and r.event == event then theirs = theirs + 1 end
    end
    return m.__fire(event) - theirs
end

-- The names NS.FEATURE_EVENTS declares, de-duplicated, sorted and joined.
local function declared(NS)
    local seen, out = {}, {}
    for _, row in ipairs(NS.FEATURE_EVENTS) do
        if not seen[row[1]] then seen[row[1]] = true; out[#out + 1] = row[1] end
    end
    table.sort(out)
    return table.concat(out, ",")
end

local function shownSet(m)
    local set = {}
    for _, f in ipairs(m.__shownFrames()) do set[f] = true end
    return set
end

-- Frames shown now that were not shown in `before`.
local function newlyShown(m, before)
    local n = 0
    for _, f in ipairs(m.__shownFrames()) do
        if not before[f] then n = n + 1 end
    end
    return n
end

-- Every frame and region under `root`, `root` excluded (a panel frame's regions and the children
-- tests/wow_mock.lua records on it).
local function descendants(root, out)
    out = out or {}
    if root.GetRegions then
        for _, r in ipairs({ root:GetRegions() }) do out[r] = true end
    end
    for _, c in ipairs(rawget(root, "__children") or {}) do -- tests/wow_mock.lua's child list
        if not out[c] then
            out[c] = true
            descendants(c, out)
        end
    end
    return out
end

-- Forget what has been written and said so far.
local function quiet(m)
    m.__resetSvWrites()
    m.__resetPrinted()
    m.prints = {}
end

local function said(m) return #m.prints + #m.__printed() end

-- The two ways a player disables the addon: the slash verb, and the write seam the Master
-- controls checkbox uses.
local DISABLES = {
    { "/pgfe disable", function(NS) NS.addon:OnSlashCommand("disable") end },
    { "the write seam", function(NS) NS.SchemaRuntime.Set("enabled", false) end },
}

-- An enabled instance with the attached panel built and shown, and its snapshot: R_on (what is
-- registered), T_on (live timers) and F_on (what is on screen).
local function running(opts)
    local NS, _, m = T.enableAddon(opts)
    NS.Panel.UpdateVisibility()
    return NS, m, { R = registered(m), T = #m.__timers(), F = shownSet(m) }
end

-- The launcher's Enabled line, read off the LDB object's own OnTooltipShow with a collecting tooltip.
local function tooltipEnabledLine(NS)
    local lines = {}
    NS.Launcher:Object().OnTooltipShow({ AddLine = function(_, text) lines[#lines + 1] = text end })
    for _, line in ipairs(lines) do
        if line:find("Enabled: ", 1, true) then return line end
    end
end

local function fontString(text)
    return { text = text, GetText = function(self) return self.text end,
        SetText = function(self, t) self.text = t end }
end

-- Count calls to `tbl[key]`, calling through.
local function counted(tbl, key)
    local real, box = tbl[key], { n = 0 }
    tbl[key] = function(...) box.n = box.n + 1; return real(...) end
    return box
end

-- ── step 1: the running snapshot ────────────────────────────────────────────────────────────────

test("disabled 1: enabled, the addon registers exactly the six events it declares", function()
    local NS, m, on = running()
    assertEqual(on.R, declared(NS), "R_on is NS.FEATURE_EVENTS")
    assertEqual(on.R, table.concat(PINNED, ","))
    assertEqual(on.T, 0, "nothing scheduled at rest")
    assertTrue(NS.Panel.frame ~= nil and NS.Panel.frame:IsShown(), "the panel is up under PGF's dialog")
    assertTrue(on.F[NS.Panel.frame])
    assertEqual(fireOurs(m, "PLAYER_ENTERING_WORLD"), 1, "a registered event reaches its handler")
end)

-- ── steps 2-5: disabled both ways, nothing registered, scheduled or shown ───────────────────────

for _, way in ipairs(DISABLES) do
    test("disabled 2-5: through " .. way[1] .. ", nothing is registered, scheduled or shown", function()
        local NS, m, on = running()
        way[2](NS)
        assertTrue(NS.IsStoodDown())
        assertFalse(NS.addon.db.profile.enabled, "the stored setting is the source")
        -- red under: drop the UnregisterEvent loop in NS.StandDown (core/PGFE.lua)
        assertEqual(registered(m), "", "every feature event unregistered, by name")
        for _, event in ipairs(PINNED) do assertEqual(fireOurs(m, event), 0, event) end
        assertEqual(#m.__timers(), 0, "no live timer")
        assertFalse(NS.Panel.frame:IsShown(), "the stand-down hid the panel")
        local before = shownSet(m)
        for f in pairs(before) do assertTrue(on.F[f], "nothing newly shown by the stand-down") end
        -- Showing PGF's dialog on the Dungeons category shows no panel frame.
        m.pgf.dialog.shown = true
        m.pgf.dialog:SwitchToPanel()
        NS.Panel.UpdateVisibility()
        assertFalse(NS.Panel.frame:IsShown())
        assertEqual(newlyShown(m, before), 0)
    end)
end

-- ── step 6: survivors reached anyway write, say and show nothing ────────────────────────────────

-- Every feature handler fired unconditionally (AceEvent's recorded handler is gone, so the method
-- each NS.FEATURE_EVENTS row names is called too; the test mode's combat edge has its own case
-- below, PGE-05); every hook body
-- that cannot be unhooked, driven through the function it hooks; and every panel widget callback.
test("disabled 6: survivors reached anyway write, say and show nothing", function()
    local NS, m = running()
    local f = NS.Panel.frame
    NS.addon:OnSlashCommand("disable")
    local before = shownSet(m)
    quiet(m)

    for _, row in ipairs(NS.FEATURE_EVENTS) do
        -- red under: a row whose method is missing (the fire would reach nothing)
        assertTrue(m.__fireUnconditional(NS.addon, row[1], "player") >= 1, row[1] .. " reached")
        NS.addon[row[2]](NS.addon, row[1], "player")
    end

    -- The PGF env hook.
    local env = { beastmastery_hunters = 1 }
    m.pgf.PGF.PutPremadeRegionInfo(env, "Bob-Barthilas")
    -- red under: remove NS.IsStoodDown() in EnvInject.Apply (modules/EnvInject.lua)
    assertEqual(env.pgfe_on, nil, "the env hook wrote nothing into PGF's env")
    assertEqual(env.region, nil)

    -- The dialog hook.
    m.pgf.dialog:SwitchToPanel()
    assertFalse(f:IsShown())

    -- Both RegionTags painters.
    m.searchResults[1] = { leaderName = "Bob-Barthilas" }
    local row = { resultID = 1, ActivityName = fontString("X") }
    m.LFGListSearchEntry_Update(row)
    -- red under: remove NS.IsStoodDown() in RegionTags' active() (modules/RegionTags.lua)
    assertEqual(row.ActivityName.text, "X", "no tag on a search row")
    m.applicants[7] = { "Zed-Barthilas" }
    local member = { Name = fontString("Zed") }
    m.LFGListApplicationViewer_UpdateApplicantMember(member, 7, 1, "applied", false)
    assertEqual(member.Name.text, "Zed", "no tag on an applicant")

    -- The panel's widget callbacks.
    for _, cb in pairs(f.checks) do cb:SetChecked(not cb:GetChecked()); cb:__fire("OnClick") end
    f.activeCheck:SetChecked(not f.activeCheck:GetChecked()); f.activeCheck:__fire("OnClick")
    f.headerClick:__fire("OnClick")
    for _, b in ipairs({ f.saveButton, f.saveAsButton, f.deleteButton, f.applyButton, f.clearButton }) do
        b:__fire("OnClick")
    end
    for _, box in ipairs({ f.levelBox, f.ageBox }) do
        box.__text = "3"
        box:__fire("OnEnterPressed")
        box:__fire("OnEditFocusLost")
    end
    for _, w in ipairs({ f.applyButton, f.activeCheck }) do w:__fire("OnEnter"); w:__fire("OnLeave") end

    assertEqual(#m.__svWrites(), 0, "no SavedVariables write")
    assertEqual(said(m), 0, "nothing said")
    -- The clicks above flip each box's checked state as the client does, and the skin's check mark
    -- follows it (LibKa0s-Skin-1.0 paints the panel under every skin, Ka0s Default included, since
    -- the follow-ups' PG-01). It does so inside the panel the stand-down hid, so it is not on screen;
    -- the mock's IsShown does not walk parents, so the panel's own art is set aside here.
    assertFalse(f:IsShown(), "the panel stays hidden")
    for fr in pairs(descendants(f)) do before[fr] = true end
    assertEqual(newlyShown(m, before), 0, "nothing shown")
    assertEqual(registered(m), "", "nothing re-registered")
    assertEqual(#m.__timers(), 0, "nothing scheduled")
end)

-- PGE-32 / PGE-05(a): the test mode's combat edge is an AceEvent handler on NS.addon, registered
-- only while the mode is on, so the fire below has a handler to reach (a bare PLAYER_REGEN_DISABLED
-- fire at NS.addon with the mode off reached nothing, and asserted on its own silence).
test("disabled 6: the test mode's combat edge, reached after the stand-down, writes and says nothing", function()
    local NS, m = running()
    NS.SchemaRuntime.Set("state.testMode", true)
    assertTrue(NS.Panel.IsTestMode())
    local onAddon = false
    for _, r in ipairs(m.__registrations()) do
        if r.event == "PLAYER_REGEN_DISABLED" and r.target == NS.addon then onAddon = true end
    end
    -- red under: restore the private combatWatch frame in modules/Panel.lua
    assertTrue(onAddon, "the combat edge is registered on NS.addon")
    NS.addon:OnSlashCommand("disable")
    quiet(m)
    assertEqual(registered(m), "", "the stand-down let go of the combat edge")
    assertTrue(m.__fireUnconditional(NS.addon, "PLAYER_REGEN_DISABLED") >= 1, "the handler was reached")
    assertEqual(#m.__svWrites(), 0, "no SavedVariables write")
    assertEqual(said(m), 0, "nothing said")
end)

-- PGE-30: the one-time skin notice, refused in combat, waits for the combat edge on NS.addon and
-- never on an uncancelable C_Timer.After, so the stand-down leaves nothing armed that could write
-- db.global.skinNotice later.
test("disabled 6: a skin notice held by combat leaves nothing armed past the stand-down", function()
    local NS, m = running({ inCombat = true })
    NS.db.global.skinNotice = nil
    local _, why = NS.MaybeShowSkinNotice()
    assertEqual(why, "combat")
    NS.addon:OnSlashCommand("disable")
    quiet(m)
    m.inCombat = false
    -- red under: restore C_Timer.After in NS.MaybeShowSkinNotice (core/SkinSetup.lua)
    assertEqual(#m.__timers(), 0, "no pending retry")
    for _, r in ipairs(m.__registrations()) do
        -- The library's own combat lock (OptionsCombat) may hold the edge on its frame; not ours.
        assertFalse(r.target == NS.addon, "the combat edge on NS.addon was let go of: " .. r.event)
    end
    assertTrue(m.__fireUnconditional(NS.addon, "PLAYER_REGEN_ENABLED") >= 1, "the handler was reached")
    assertEqual(#m.__svWrites(), 0, "no SavedVariables write")
    assertEqual(said(m), 0, "nothing said")
end)

-- PGE-31: the settings color picker's 50 ms drag throttle runs on a cancelable timer. The
-- stand-down commits the player's last drag step at once and cancels the timer, so nothing wakes
-- after it and no input is lost.
test("disabled 6: a pending color-drag commit runs once at the stand-down, and nothing wakes after", function()
    local NS, m = running()
    local commits = 0
    NS.addon.Settings.ScheduleTimer(function() commits = commits + 1 end, 0.05)
    assertEqual(#m.__timers(), 1, "the throttle is armed")
    NS.addon:OnSlashCommand("disable")
    -- red under: restore C_Timer.After in Settings.ScheduleTimer (settings/OptionsSetup.lua)
    assertEqual(commits, 1, "the stand-down committed the pending drag step")
    assertEqual(#m.__timers(), 0, "no live timer past the stand-down")
    assertEqual(m.__fireTimers(), 0, "nothing fires afterwards")
    assertEqual(commits, 1, "committed exactly once")
end)

test("disabled 6: a color-drag commit that already fired is not run again at the stand-down", function()
    local NS, m = running()
    local commits = 0
    NS.addon.Settings.ScheduleTimer(function() commits = commits + 1 end, 0.05)
    assertEqual(m.__fireTimers(), 1)
    assertEqual(commits, 1)
    NS.addon:OnSlashCommand("disable")
    assertEqual(commits, 1, "a fired throttle is not flushed again")
end)

-- events-frames-taint-§1: an addon that embeds AceEvent-3.0 hears events on it, never on a private
-- parentless frame. A frame with a parent is UI, not an event carrier.
test("disabled: no authored file makes a parentless frame (events go through NS.addon)", function()
    for _, rel in ipairs(T.loadAddon.tocFiles) do
        local path = rel:gsub("\\", "/")
        local fh = assert(io.open(path, "rb"))
        local src = fh:read("*a"); fh:close()
        -- red under: restore the private combatWatch / pickerTarget frames
        assertEqual(src:find("CreateFrame%(%s*[\"']Frame[\"']%s*%)"), nil, path)
    end
end)

-- C-37's survivor: EllesmereUI's RegisterSkin cannot be undone, so its callback can arrive while
-- the addon is stood down. The library's provider takes it (LibKa0s-Skin-1.0, SkinEUI) and repaints
-- the frames recorded for the owner whatever the host's latch (DECISIONS D10): a stood-down addon
-- builds no panel, and the library's own frames recorded for it (the first-run picker the login
-- showed, hidden by the stand-down) repaint hidden, so nothing is written, said, put on screen or
-- registered.
test("disabled 6: the EllesmereUI callback, arriving while stood down, builds nothing and shows nothing", function()
    local opts = { mock = function(mm) mm.installEUI() end }
    local NS, m = T.enableAddon(opts)
    NS.SchemaRuntime.Set("skin.source", "eui")
    NS.addon:OnSlashCommand("disable")
    quiet(m)
    m.eui.dispatch(NAME)
    for _, c in ipairs(m.eui.calls) do
        if c.fn == "Shell" then assertFalse(c.target:IsShown(), "EllesmereUI painted a window on screen") end
    end
    assertEqual(NS.Panel.frame, nil, "no panel built while stood down")
    assertEqual(#m.__svWrites(), 0)
    assertEqual(said(m), 0)
    -- The library's give-back of its own Ka0s paint on those frames (stock art put back) happens
    -- inside the picker window, which the stand-down hid: the window is the one Shell above.
    assertEqual(registered(m), "", "nothing registered")
end)

-- ── step 7: every verb keeps answering ──────────────────────────────────────────────────────────

local function disabledLine(NS) return NS.SlashCommands:DisabledLine() end

local function onlyLine(m, line)
    return #m.prints == 1 and m.prints[1]:find(line, 1, true) ~= nil
end

local function oneWrite(m, key, value)
    local w = m.__svWrites()
    return #w == 1 and w[1].path:sub(-#key) == key and w[1].value == value
end

-- How each verb answers while disabled. `args` follows the verb, `before` runs first, and
-- `check(NS, m, ctx)` runs after the dispatch. Every NS.COMMANDS verb must have a row, so a new
-- verb fails the walk until it says how it answers.
local VERBS = {
    help        = { check = function(_, m) return #m.prints > 1 end },
    config      = { check = function(_, _, ctx) return ctx.opened.n == 1 end },
    skin        = { check = function(NS, m) return onlyLine(m, disabledLine(NS)) end },
    test        = { check = function(NS, m) return onlyLine(m, disabledLine(NS)) and not NS.Panel.IsTestMode() end },
    enable      = { check = function(NS) return not NS.IsStoodDown() end },
    disable     = { check = function(NS, m) return NS.IsStoodDown() and #m.prints == 1 end },
    version     = { check = function(_, m) return m.prints[1] ~= nil and m.prints[1]:find("2.1.0", 1, true) ~= nil end },
    list        = { check = function(_, m) return #m.prints > 1 end },
    get         = { args = "enabled",
                    check = function(_, m) return #m.prints == 1 and m.prints[1]:find("false", 1, true) ~= nil end },
    set         = { args = "showRegionTags false", check = function(_, m) return oneWrite(m, "showRegionTags", false) end },
    reset       = { before = "set showRegionTags false", args = "showRegionTags",
                    check = function(_, m) return oneWrite(m, "showRegionTags", true) end },
    resetall    = { check = function(_, m)
                        local p = m.popupsShown[#m.popupsShown]
                        return p ~= nil and p[1] == "PREMADEGROUPSFILTEREXTENSION_RESET_ALL"
                    end },
    profile     = { check = function(_, m) return #m.prints > 0 end },
    debug       = { check = function(_, m, ctx) return newlyShown(m, ctx.before) > 0 end },
    diagnostics = { check = function(_, _, ctx) return ctx.diag.n == 1 end },
    apply       = { check = function(NS, m, ctx) return onlyLine(m, disabledLine(NS)) and ctx.run.n == 0 end },
    clear       = { check = function(NS, m, ctx) return onlyLine(m, disabledLine(NS)) and ctx.clear.n == 0 end },
    -- PGFE-3: the blocklist verbs are feature verbs; refused, they add or remove nothing.
    block       = { args = "Bob-Frostmourne",
                    check = function(NS, m) return onlyLine(m, disabledLine(NS)) and NS.Blocklist.IsEmpty() end },
    unblock     = { args = "Bob-Frostmourne", check = function(NS, m) return onlyLine(m, disabledLine(NS)) end },
    blocklist   = { check = function(NS, m) return onlyLine(m, disabledLine(NS)) end },
}

-- A fresh, disabled instance per dispatch, so `enable` cannot change what the next verb meets.
local function dispatchDisabled(line, before)
    local NS, m = running()
    NS.addon:OnSlashCommand("disable")
    if before then NS.addon:OnSlashCommand(before) end
    local ctx = {
        before = shownSet(m),
        opened = counted(NS.addon, "OpenSettings"),
        diag   = counted(NS.DebugLog, "RunDiagnostics"),
        run    = counted(NS.Apply, "Run"),
        clear  = counted(NS.Apply, "Clear"),
    }
    quiet(m)
    NS.addon:OnSlashCommand(line)
    return NS, m, ctx
end

local WRITERS = { set = true, reset = true, enable = true, disable = true }

test("disabled 7: every verb answers while disabled; apply and clear refuse with one line", function()
    local commands = T.enableAddon().COMMANDS
    assertTrue(#commands > 0)
    for _, row in ipairs(commands) do
        assertTrue(VERBS[row[1]] ~= nil, "the walk has no row for /pgfe " .. row[1])
    end
    for _, row in ipairs(commands) do
        local verb, spec = row[1], VERBS[row[1]]
        local line = spec.args and (verb .. " " .. spec.args) or verb
        local NS, m, ctx = dispatchDisabled(line, spec.before)
        assertTrue(spec.check(NS, m, ctx), "/pgfe " .. line .. " did not answer as expected")
        if verb ~= "enable" then
            assertTrue(NS.IsStoodDown(), "/pgfe " .. line .. " left the addon down")
            assertEqual(registered(m), "", "/pgfe " .. line .. " registered nothing")
            assertEqual(#m.__timers(), 0, "/pgfe " .. line .. " scheduled nothing")
        end
        if not WRITERS[verb] then
            assertEqual(#m.__svWrites(), 0, "/pgfe " .. line .. " wrote nothing")
        end
        m.__resetSvWrites()
    end
end)

-- slash-commands-§7, "Which refusal, by hold" (step 7; PGE-12, PGE-05(b)): with `enabled` on and
-- only the perf hold taken, a feature verb answers with the collection's one perf line, never the
-- disabled line (whose `/pgfe enable` would change nothing). Both holds: the disabled line wins.
local PERF_LINE = "Not available during a performance capture."

test("disabled 7: under the perf hold alone a feature verb prints the perf line, not the disabled line", function()
    for _, verb in ipairs({ "apply", "clear", "test", "skin" }) do
        local NS, m = running()
        assertTrue(NS.addon.db.profile.enabled)
        NS.Lifecycle:Hold(HOLD_PERF)
        assertTrue(NS.IsStoodDown())
        local run, clr = counted(NS.Apply, "Run"), counted(NS.Apply, "Clear")
        quiet(m)
        NS.addon:OnSlashCommand(verb)
        -- red under: isEnabled = not NS.IsStoodDown() in settings/Slash.lua (the bare latch)
        assertTrue(onlyLine(m, PERF_LINE), "/pgfe " .. verb .. ": exactly the perf line")
        assertFalse(m.prints[1]:find(disabledLine(NS), 1, true) ~= nil, "/pgfe " .. verb .. ": not the disabled line")
        assertEqual(run.n + clr.n, 0, "/pgfe " .. verb .. " ran nothing")
        assertFalse(NS.Panel.IsTestMode())
        assertEqual(#m.__svWrites(), 0)
        NS.Lifecycle:Release(HOLD_PERF)
        assertFalse(NS.IsStoodDown())
    end
end)

test("disabled 7: under both holds the disabled line wins", function()
    local NS, m = running()
    NS.addon:OnSlashCommand("disable")
    NS.Lifecycle:Hold(HOLD_PERF)
    quiet(m)
    NS.addon:OnSlashCommand("apply")
    assertTrue(onlyLine(m, disabledLine(NS)), "the disabled line")
    NS.Lifecycle:Release(HOLD_PERF)
end)

test("disabled 7: the perf line is a locale key carrying the collection's wording verbatim", function()
    local NS = T.enableAddon()
    assertEqual(NS.L[PERF_LINE], PERF_LINE)
    assertTrue(rawget(NS.L, PERF_LINE) ~= nil, "enUS carries the key")
end)

test("disabled 7: bare /pgfe and /pgfe debug diagnostics answer while disabled", function()
    local NS, m, ctx = dispatchDisabled("")
    assertTrue(NS.IsStoodDown())
    assertEqual(ctx.opened.n, 1, "bare opens the settings")
    assertEqual(#m.__svWrites(), 0)
    assertEqual(registered(m), "")
    NS, m, ctx = dispatchDisabled("debug diagnostics")
    assertEqual(ctx.diag.n, 1, "the report runs")
    assertTrue(NS.IsStoodDown())
    assertEqual(registered(m), "")
end)

-- `perf` is reserved and never registered (performance-§12): the unknown-command line and the
-- index, the same as when enabled apart from the index's own disabled banner.
test("disabled 7: /pgfe perf answers as an unknown command, the same as when enabled", function()
    local NS, m = running()
    for _, row in ipairs(NS.COMMANDS) do assertTrue(row[1] ~= "perf", "NS.COMMANDS registers perf") end
    quiet(m)
    NS.addon:OnSlashCommand("perf")
    local enabled = table.concat(m.prints, "\n")
    assertTrue(m.prints[1]:find("unknown command 'perf'", 1, true) ~= nil, tostring(m.prints[1]))
    assertTrue(#m.prints > 1, "the index follows")
    NS.addon:OnSlashCommand("disable")
    quiet(m)
    NS.addon:OnSlashCommand("perf")
    local banner, rest, banners = disabledLine(NS), {}, 0
    for _, line in ipairs(m.prints) do
        if line:find(banner, 1, true) then banners = banners + 1 else rest[#rest + 1] = line end
    end
    assertEqual(banners, 1, "one index banner, no refusal line")
    assertTrue(m.prints[1]:find("unknown command 'perf'", 1, true) ~= nil, tostring(m.prints[1]))
    assertEqual(table.concat(rest, "\n"), enabled)
    assertEqual(registered(m), "")
end)

-- ── step 8: the launcher ────────────────────────────────────────────────────────────────────────

-- A recording MenuUtil: the generator runs against a root that keeps every checkbox.
local function installMenu(m)
    local menu = { boxes = {} }
    m.MenuUtil = { CreateContextMenu = function(owner, gen)
        local root = {
            CreateTitle = function(_, text) menu.title = text end,
            CreateCheckbox = function(_, label, isSelected, onSelect)
                local box = { label = label, isSelected = isSelected, onSelect = onSelect, enabled = true }
                box.SetEnabled = function(self, on) self.enabled = on and true or false end
                menu.boxes[#menu.boxes + 1] = box
                return box
            end,
        }
        gen(owner, root)
    end }
    return menu
end

test("disabled 8: left-click opens settings; the menu keeps Enabled, which writes only enabled", function()
    local NS, m, on = running()
    NS.addon:OnSlashCommand("disable")
    local before = shownSet(m)
    local opened = counted(NS.addon, "OpenSettings")
    quiet(m)
    local obj = NS.Launcher:Object()
    obj.OnClick(nil, "LeftButton")
    assertEqual(opened.n, 1, "left-click opens the settings, in either state")
    assertEqual(#m.__svWrites(), 0)
    assertEqual(newlyShown(m, before), 0)

    local menu = installMenu(m)
    obj.OnClick(nil, "RightButton")
    assertEqual(#menu.boxes, 2, "the two entries this addon supplies: Enabled and Test mode (R7-PG)")
    local box = menu.boxes[1]
    assertEqual(box.label, "Enabled")
    assertTrue(box.enabled, "Enabled stays clickable while disabled")
    assertTrue(menu.boxes[2].label:find("Test mode", 1, true) == 1, "Test mode, grayed")
    assertFalse(menu.boxes[2].enabled, "Test mode drives a feature: grayed while disabled")
    assertFalse(box.isSelected(), "unchecked: the stored setting is false")
    assertEqual(#m.__svWrites(), 0, "opening the menu writes nothing")

    box.onSelect()
    local w = m.__svWrites()
    assertEqual(#w, 1, "toggling writes one value")
    assertEqual(w[1].path, "PremadeGroupsFilterExtensionDB.profiles.Default.enabled")
    assertEqual(w[1].value, true)
    assertFalse(NS.IsStoodDown())
    assertEqual(registered(m), on.R)
end)

-- C-16 (launcher-§1): the Enabled line reads the same accessor the Master-controls row reads, the
-- stored `enabled` setting, not the latch.
-- red under: revert the launcher's isEnabled (core/LauncherSetup.lua) to not NS.IsStoodDown()
test("disabled 8: while another hold stands the addon down, the launcher reports the stored setting", function()
    local NS = T.enableAddon()
    NS.Lifecycle:Hold(HOLD_PERF)
    assertTrue(NS.IsStoodDown())
    local line = tooltipEnabledLine(NS)
    NS.Lifecycle:Release(HOLD_PERF)
    assertTrue(line ~= nil and line:find("Yes", 1, true) ~= nil, tostring(line))
end)

test("disabled 8: after /pgfe disable the launcher's Enabled line says No", function()
    local NS = T.enableAddon()
    NS.addon:OnSlashCommand("disable")
    local line = tooltipEnabledLine(NS)
    assertTrue(line ~= nil and line:find("No", 1, true) ~= nil, tostring(line))
end)

-- ── step 9: enable rebuilds from current state ──────────────────────────────────────────────────

test("disabled 9: a setting changed while disabled is what the enable rebuilds from", function()
    local NS, m, on = running()
    assertTrue(NS.Panel.frame.activeCheck:GetChecked())
    NS.addon:OnSlashCommand("disable")
    NS.addon:OnSlashCommand("set filtersActive false")
    assertEqual(registered(m), "", "the write registered nothing")
    NS.addon:OnSlashCommand("enable")
    assertEqual(registered(m), on.R, "R_on restored")
    assertTrue(NS.Panel.frame:IsShown(), "the stand-up re-ran the visibility")
    assertFalse(NS.Panel.frame.activeCheck:GetChecked(), "the rebuild read the new value")
    local env = {}
    m.pgf.PGF.PutPremadeRegionInfo(env, "Bob-Barthilas")
    assertFalse(env.pgfe_on, "the env hook reads it too")
end)

-- ── step 10: one latch, both orders ─────────────────────────────────────────────────────────────

-- red under: replace the Lifecycle Set path in the `enabled` row's onChange (settings/Panel.lua) with a direct NS.StandUp()
test("disabled 10: a perf hold then disable, and disable then a perf hold, share one latch", function()
    -- perf hold, then disable: releasing the perf hold leaves the disable standing.
    local NS, m, on = running()
    NS.Lifecycle:Hold(HOLD_PERF)
    assertTrue(NS.IsStoodDown())
    assertEqual(registered(m), "")
    NS.addon:OnSlashCommand("disable")
    NS.Lifecycle:Release(HOLD_PERF)
    assertTrue(NS.IsStoodDown(), "disabled still holds")
    assertEqual(registered(m), "")
    NS.addon:OnSlashCommand("enable")
    assertFalse(NS.IsStoodDown())
    assertEqual(registered(m), on.R)

    -- disable, then a perf hold: enabling leaves the perf hold standing.
    NS, m, on = running()
    NS.addon:OnSlashCommand("disable")
    NS.Lifecycle:Hold(HOLD_PERF)
    NS.addon:OnSlashCommand("enable")
    assertTrue(NS.IsStoodDown(), "the perf hold still holds")
    assertEqual(registered(m), "", "enable did not stand up past the other hold")
    assertFalse(NS.Panel.frame:IsShown())
    NS.Lifecycle:Release(HOLD_PERF)
    assertFalse(NS.IsStoodDown())
    assertEqual(registered(m), on.R)
end)

-- ── the stored path ─────────────────────────────────────────────────────────────────────────────

test("disabled: a profile stored disabled stands down at the next enable", function()
    local NS, _, m = T.bootAddon()
    NS.addon.db.profile.enabled = false
    T.settleSkinLogin(m)   -- the client's PLAYER_LOGIN, as enableAddon delivers it (tests/run.lua)
    NS.addon:OnEnable()
    assertTrue(NS.IsStoodDown())
    assertEqual(registered(m), "", "registered at enable, then unregistered by the latch")
    assertEqual(#m.__timers(), 0)
    local line = tooltipEnabledLine(NS)
    assertTrue(line ~= nil and line:find("No", 1, true) ~= nil, tostring(line))
end)
