-- tests/test_regiontags.lua — NS.RegionTags, the server region on Group Finder rows (owner request:
-- replace PremadeRegions). The two hooks are reached only through Blizzard's own painters, which
-- tests/wow_mock.lua's hooksecurefunc genuinely wraps.

local T = _G.PGFE_TEST
local test, assertEqual, assertTrue, assertNil = T.test, T.assertEqual, T.assertTrue, T.assertNil

-- A font string stand-in: GetText / SetText over one field.
local function fontString(text)
    return { text = text, GetText = function(self) return self.text end,
        SetText = function(self, t) self.text = t end }
end

local function searchRow(m, id, leader, activity)
    m.searchResults[id] = { leaderName = leader }
    local row = { resultID = id, ActivityName = fontString(activity) }
    m.LFGListSearchEntry_Update(row)
    return row
end

test("regiontags: a search row gets the leader's colored region in front of its activity", function()
    local _, _, m = T.enableAddon{}
    -- red under: drop the LFGListSearchEntry_Update hook in modules/RegionTags.lua
    local row = searchRow(m, 1, "Bob-Barthilas", "Ruby Life Pools (Mythic Keystone)")
    assertEqual(row.ActivityName.text, "|cffa330c9OCE|r Ruby Life Pools (Mythic Keystone)")
    row = searchRow(m, 2, "Ann-Area52", "Altar of Fangs")
    assertEqual(row.ActivityName.text, "|cffff4040CHI|r Altar of Fangs")
end)

test("regiontags: a leader on the player's own realm, an unknown realm, an unsupported portal", function()
    local _, _, m = T.enableAddon{}
    assertEqual(searchRow(m, 1, "Bob", "X").ActivityName.text, "|cffa330c9OCE|r X", "no suffix: Frostmourne")
    assertEqual(searchRow(m, 2, "Bob-Nowhere", "X").ActivityName.text, "|cff9d9d9d?|r X")
    m.currentRegion = 2
    assertEqual(searchRow(m, 3, "Bob-Barthilas", "X").ActivityName.text, "X", "KR/TW/CN: no tag")
end)

test("regiontags: the unknown realm's mark follows the skin, and keeps its bytes without the library", function()
    -- red under: a typed escape left in RegionTags.Tag, or the token dropped from NS.SKIN_FALLBACK.
    local NS, _, m = T.enableAddon{}
    NS.ApplySkinChoice("ka0s", "obsidian")
    local want = NS.SkinEscape("text.disabled") .. "?|r X"
    assertEqual(searchRow(m, 1, "Bob-Nowhere", "X").ActivityName.text, want)
    assertTrue(want ~= "|cff9d9d9d?|r X", "obsidian's text.disabled is not the default mark")
    local _, _, dm = T.enableAddon{ skip = T.loadAddon.libFiles }
    assertEqual(searchRow(dm, 1, "Bob-Nowhere", "X").ActivityName.text, "|cff9d9d9d?|r X")
end)

test("regiontags: EU realms are tagged by language", function()
    local _, _, m = T.enableAddon{}
    m.currentRegion = 3
    assertEqual(searchRow(m, 1, "Hans-Antonidas", "X").ActivityName.text, "|cffff7c0aGER|r X")
end)

test("regiontags: an applicant gets their region in front of their name", function()
    local _, _, m = T.enableAddon{}
    m.applicants[7] = { "Zed-Barthilas" }
    local member = { Name = fontString("Zed") }
    -- red under: drop the LFGListApplicationViewer_UpdateApplicantMember hook
    m.LFGListApplicationViewer_UpdateApplicantMember(member, 7, 1, "applied", false)
    assertEqual(member.Name.text, "|cffa330c9OCE|r Zed")
end)

test("regiontags: a painter the client lacks is skipped, the other still installs", function()
    local NS, _, m = T.enableAddon{ mock = function(mock)
        mock.LFGListApplicationViewer_UpdateApplicantMember = nil
    end }
    -- red under: drop the RegionTags.hooked store
    assertTrue(type(NS.RegionTags.hooked) == "table", "installed painters are recorded")
    assertEqual(NS.RegionTags.hooked.LFGListSearchEntry_Update, true)
    assertNil(NS.RegionTags.hooked.LFGListApplicationViewer_UpdateApplicantMember)
    assertEqual(searchRow(m, 1, "Bob-Barthilas", "X").ActivityName.text, "|cffa330c9OCE|r X")
end)

test("regiontags: no tag while stood down, with the setting off, or with PremadeRegions loaded", function()
    local NS, _, m = T.enableAddon{}
    NS.addon:OnSlashCommand("disable")
    -- red under: drop the stand-down check in RegionTags' active()
    assertEqual(searchRow(m, 1, "Bob-Barthilas", "X").ActivityName.text, "X")
    NS.addon:OnSlashCommand("enable")
    NS.addon.Settings.Helpers.Set("showRegionTags", false)
    -- red under: drop the showRegionTags check
    assertEqual(searchRow(m, 2, "Bob-Barthilas", "X").ActivityName.text, "X")
    NS.addon.Settings.Helpers.Set("showRegionTags", true)
    m.PremadeRegions = {}
    -- red under: drop the PremadeRegions check (two tags would stack)
    assertEqual(searchRow(m, 3, "Bob-Barthilas", "X").ActivityName.text, "X")
end)

test("regiontags: the setting is a schema row, on by default", function()
    local NS = T.enableAddon{}
    local row = NS.addon.Settings.Helpers.FindSchema("showRegionTags")
    assertTrue(row ~= nil); assertEqual(row.default, true)
    assertTrue(NS.addon.Settings.Helpers.Get("showRegionTags"))
end)

test("regiontags: a name that is not a plain string gets no tag and raises nothing", function()
    local NS = T.enableAddon{}
    assertNil(NS.RegionTags.Tag(nil)); assertNil(NS.RegionTags.Tag(42))
    local real = NS.IsConcatSafe
    NS.IsConcatSafe = function() return false end -- a protected ("secret") name
    -- red under: drop the IsConcatSafe check in RegionTags.Tag
    assertNil(NS.RegionTags.Tag("Bob-Barthilas"))
    NS.IsConcatSafe = real
end)

-- TS-1 of docs/test-sim/2026-12-30/: the case above stubs the probe's answer. Here the kit's secret
-- stands in for the name, its type() answering "string" as the client's does, so the library's own
-- probe must catch it, and any read of the name raises.
test("regiontags: a secret name reaching either painter leaves the row as Blizzard wrote it", function()
    -- red under: drop the IsConcatSafe check in RegionTags.Tag (the realm match raises on the secret).
    local NS, _, m = T.enableAddon{}
    local restore = T.installSecretType(m)
    local ok, err = pcall(function()
        assertNil(NS.RegionTags.Tag(T.secret("Bob-Barthilas")))
        assertEqual(searchRow(m, 1, T.secret("Bob-Barthilas"), "X").ActivityName.text, "X")
        m.applicants[7] = { T.secret("Zed-Barthilas") }
        local member = { Name = fontString("Zed") }
        m.LFGListApplicationViewer_UpdateApplicantMember(member, 7, 1, "applied", false)
        assertEqual(member.Name.text, "Zed")
    end)
    restore()
    if not ok then error(err, 0) end
end)

test("regiontags: every region bucket has a default color and a color row", function()
    local NS = T.newAddon()
    local H = NS.addon.Settings.Helpers
    for _, key in ipairs(NS.Regions.ALL_KEYS) do
        assertTrue(type(NS.C.REGION_HEX[key]) == "string" and #NS.C.REGION_HEX[key] == 6, key)
        -- red under: drop a key from REGION_ROWS in settings/Panel.lua
        local row = H.FindSchema("regionColors." .. key)
        assertTrue(row ~= nil, key .. " row")
        assertEqual(row.type, "color"); assertEqual(row.group, "Region tags"); assertEqual(row.page, "general")
        assertEqual(row.hasAlpha, false, "a |c escape has no alpha")
        assertEqual(NS.RegionTags.Hex(key), NS.C.REGION_HEX[key], key .. " default round-trips to its hex")
    end
end)

test("regiontags: the color rows pass the schema check", function()
    local NS = T.newAddon()
    -- red under: drop `color` from VALID_TYPES in settings/Schema.lua (one login error per row)
    assertEqual(NS.addon.Settings.Helpers.ValidateSchema(), 0)
end)

test("regiontags: a changed color paints the next tag, and reset puts the default back", function()
    local NS, _, m = T.enableAddon{}
    local H = NS.addon.Settings.Helpers
    H.Set("regionColors.oce", { r = 1, g = 0, b = 0.5, a = 1 })
    -- red under: read RegionTags.Tag's color from the defaults instead of the profile
    assertEqual(searchRow(m, 1, "Bob-Barthilas", "X").ActivityName.text, "|cffff0080OCE|r X")
    H.Set("regionColors.oce", { r = 0, g = 0, b = 1, a = 1 })
    -- red under: cache the hex per key without comparing the stored table
    assertEqual(searchRow(m, 2, "Bob-Barthilas", "X").ActivityName.text, "|cff0000ffOCE|r X")
    H.Set("regionColors.chi", { r = 0, g = 1, b = 0, a = 1 })
    NS.addon.Settings.ResetRegionColors()
    assertEqual(searchRow(m, 3, "Bob-Barthilas", "X").ActivityName.text, "|cffa330c9OCE|r X")
    assertEqual(NS.RegionTags.Hex("chi"), "ff4040")
end)

test("regiontags: /pgfe set takes a color in 0-255", function()
    local NS = T.enableAddon{}
    NS.addon:OnSlashCommand("set regionColors.rus 255 128 0")
    assertEqual(NS.RegionTags.Hex("rus"), "ff8000")
end)

test("regiontags: the Region tags tab shows each portal's tags and a picker per region", function()
    local NS, _, m = T.enableAddon{}
    local H = NS.addon.Settings.Helpers
    local p = m.__subcategories["General"]
    p:Show(); p:__fire("OnShow")
    local ctx = H.__panelFor("general")
    H.SelectTab("general", "Region tags")
    local pickers, labels, buttons = 0, {}, 0
    local function walk(w)
        if w.type == "ColorPicker" then pickers = pickers + 1 end
        if w.type == "Label" and type(w.text) == "string" then labels[#labels + 1] = w.text end
        if w.type == "Button" then buttons = buttons + 1 end
        for _, c in ipairs(w.children or {}) do walk(c) end
    end
    for _, w in ipairs(ctx.scroll.children) do walk(w) end
    -- red under: skip a portal's line in renderRegionTab
    assertEqual(pickers, #NS.Regions.ALL_KEYS)
    assertEqual(buttons, 1, "the reset button")
    local all = table.concat(labels, "\n")
    assertTrue(all:find("|cffa330c9OCE|r", 1, true) ~= nil, "US preview")
    assertTrue(all:find("|cffa330c9RUS|r", 1, true) ~= nil, "EU preview")
    -- The preview follows a write.
    H.Set("regionColors.rus", { r = 1, g = 1, b = 1, a = 1 })
    labels = {}
    for _, w in ipairs(ctx.scroll.children) do walk(w) end
    assertTrue(table.concat(labels, "\n"):find("|cffffffffRUS|r", 1, true) ~= nil, "preview refreshed")
end)

-- TS-2 of docs/test-sim/2026-12-09/: the player first met the unknown realm's `?` live in the Group
-- Finder; the tab's preview line now shows it after the buckets, through the row painter's own path.
test("regiontags: the Region tags tab's preview line ends in the unknown realm's mark, in the skin's color", function()
    -- red under: the preview line built from the buckets alone, or a mark typed apart from the row
    -- painter's (RegionTags.UnknownTag), which could drift from what a Group Finder row draws.
    local NS, _, m = T.enableAddon{}
    local S, RT = NS.addon.Settings, NS.RegionTags
    assertTrue(type(RT.UnknownTag) == "function", "the row painter's unknown mark is published")
    assertEqual(RT.UnknownTag(), searchRow(m, 1, "Bob-Nowhere", "X").ActivityName.text:sub(1, -3),
        "the one mark a Group Finder row draws")
    for _, portal in ipairs({ "US", "EU" }) do
        local line, mark = S.RegionPreviewText(portal), RT.UnknownTag()
        assertEqual(line:sub(-#mark), mark, portal .. ": the line ends in the unknown mark")
        assertTrue(line:find(RT.Colored(NS.Regions.KEYS[portal][1]), 1, true) == 1, portal .. ": the buckets first")
    end
    NS.ApplySkinChoice("ka0s", "obsidian")
    local mark = RT.UnknownTag()
    assertEqual(mark, NS.SkinEscape("text.disabled") .. "?|r", "the mark follows the skin")
    assertEqual(S.RegionPreviewText("US"):sub(-#mark), mark, "and the preview line with it")
end)

-- PGE-51: a row paint reads the portal once and probes the name once (RegionTags.Tag's own checks,
-- then Regions.GetRegionUnchecked), not twice each through Regions.GetRegion.
-- red under: call NS.Regions.GetRegion(name) from RegionTags.Tag
test("regiontags: a row paint reads the portal once and probes the name once", function()
    local NS, _, m = T.enableAddon{}
    local realRegion, regionCalls = m.GetCurrentRegion, 0
    m.GetCurrentRegion = function() regionCalls = regionCalls + 1; return realRegion() end
    local realSafe, probes = NS.IsConcatSafe, 0
    NS.IsConcatSafe = function(v) probes = probes + 1; return realSafe(v) end
    local row = searchRow(m, 1, "Bob-Barthilas", "X")
    NS.IsConcatSafe = realSafe
    assertEqual(row.ActivityName.text, "|cffa330c9OCE|r X")
    assertEqual(regionCalls, 1)
    assertEqual(probes, 1)
end)

-- DC-6 of docs/debug-coverage/2026-12-30/ (debug-logging-§10): the [Set] line's value.
test("debug: a region color's [Set] line reads its channels, by command and by picker, and costs nothing while off", function()
    -- red under: the seam's bare tostring, which prints a table address.
    local NS, _, m = T.enableAddon{}
    local lines = NS.DebugLog.buffer
    local seen = 0
    rawset(m, "string", setmetatable({ format = function(...) seen = seen + 1; return string.format(...) end },
        { __index = string }))
    NS.State.debug = false
    NS.SchemaRuntime.Set("regionColors.oce", { r = 0, g = 1, b = 0 })
    assertEqual(#lines, 0, "nothing with logging off")
    local off = seen
    NS.State.debug = true
    NS.addon:OnSlashCommand("set regionColors.oce 1 0 0")
    assertTrue(lines[#lines]:find("[Set] regionColors.oce = 1.00 0.00 0.00", 1, true) ~= nil, lines[#lines])
    NS.SchemaRuntime.Set("regionColors.oce", { r = 0.5, g = 0.25, b = 1 })
    assertTrue(lines[#lines]:find("[Set] regionColors.oce = 0.50 0.25 1.00", 1, true) ~= nil, lines[#lines])
    assertEqual(off, 0, "no value is formatted while logging is off")
    assertTrue(seen > 0, "the counter sees the seam's formatter")
end)
