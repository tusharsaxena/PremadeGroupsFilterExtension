local _, NS = ...
-- modules/Regions.lua — leader realm to server region lookup, per portal.
--
-- The portal comes from GetCurrentRegion() (1 = US, 3 = EU; every other portal answers nil). A
-- leader name with no "-Realm" suffix is on the player's own realm. Lookup tables are built once
-- per portal from NS.RealmLists (defaults/Realms.lua) and cached.

local Regions = NS.Regions or {}
NS.Regions = Regions

Regions.KEYS = {
    US = { "oce", "la", "chi", "mex", "bzl" },
    EU = { "eng", "ger", "fra", "ita", "spa", "por", "rus" },
}
Regions.ALL_KEYS = {}
for _, portal in ipairs({ "US", "EU" }) do
    for _, k in ipairs(Regions.KEYS[portal]) do Regions.ALL_KEYS[#Regions.ALL_KEYS + 1] = k end
end
Regions.LABELS = { oce = "OCE", la = "LA", chi = "CHI", mex = "MEX", bzl = "BZL",
    eng = "ENG", ger = "GER", fra = "FRA", ita = "ITA", spa = "SPA", por = "POR", rus = "RUS" }

local PORTALS = { [1] = "US", [3] = "EU" }
local lookups = {}

-- Same rule as PremadeRegions: lowercase, drop whitespace and punctuation (incl. - and ').
-- Byte-wise: non-ASCII letters (accents, Cyrillic) pass through unchanged.
function Regions.Normalize(realm)
    return (realm:lower():gsub("[%s%p]", ""))
end

function Regions.GetPortal()
    return PORTALS[GetCurrentRegion()]
end

function Regions.Lookup(portal)
    local cached = lookups[portal]
    if cached then return cached end
    cached = {}
    for key, realms in pairs(NS.RealmLists[portal] or {}) do
        for _, realm in ipairs(realms) do cached[Regions.Normalize(realm)] = key end
    end
    lookups[portal] = cached
    return cached
end

-- The player's realm, read from the client once: a realm cannot change within a session (a
-- character switch reloads the UI). An empty or nil answer is not kept, so an early read retries.
local homeRealm
local function playerRealm()
    if homeRealm == nil then
        local r = GetRealmName()
        if r ~= nil and r ~= "" then homeRealm = r end
        return r
    end
    return homeRealm
end

--- The player's realm name as the client gives it (spaces kept), or nil before the client has one.
--- Read by modules/Blocklist.lua for a typed name with no realm.
Regions.PlayerRealm = playerRealm

--- The region key for a name whose checks the caller already made: `portal` is GetPortal()'s
--- non-nil answer and `name` a concat-safe, non-empty string (RegionTags.Tag, PGE-51).
function Regions.GetRegionUnchecked(portal, name)
    local realm = name:match("%-(.+)") or playerRealm()
    if not realm then return nil end
    return Regions.Lookup(portal)[Regions.Normalize(realm)]
end

function Regions.GetRegion(leaderName)
    local portal = Regions.GetPortal()
    if not portal then return nil end
    -- A protected ("secret") name must not reach :match (events-frames-taint-§8). The probe is a
    -- pcall per search result inside PGF's loop, so it runs only on supported portals, after the
    -- cheap portal check. NS.IsConcatSafe is looked up at call time.
    if type(leaderName) ~= "string" or not NS.IsConcatSafe(leaderName) or leaderName == "" then return nil end
    return Regions.GetRegionUnchecked(portal, leaderName)
end
