local addonName, NS = ...
-- core/EnvSetup.lua — NS.MetaOf, NS.Meta and NS.Version from LibKa0s-Env-1.0 (library-stack-§7).
--
-- The addon reads its own TOC (version, notes), and the versions of Premade Groups Filter and
-- PremadeRegions for the diagnostics report. The library is told the FOLDER name, never the ## Title.

local Env = LibStub and LibStub("LibKa0s-Env-1.0", true)

--- One field of an addon's TOC, or nil.
--- @param folder string  the addon's folder name
--- @param field string   "Version", "Title", "Notes", ...
--- @return string|nil
function NS.MetaOf(folder, field)
    if Env then return Env.GetAddOnMetadata(folder, field) end
    if C_AddOns and C_AddOns.GetAddOnMetadata then
        return C_AddOns.GetAddOnMetadata(folder, field)
    end
    return nil
end

--- One field of this addon's TOC, or nil.
--- @param field string
--- @return string|nil
function NS.Meta(field) return NS.MetaOf(addonName, field) end

--- This addon's version, preferring the TOC over the in-code constant. Never nil. The fallback is
--- read at CALL time: core/PGFE.lua publishes NS.version and loads after this file.
--- @return string
function NS.Version()
    local fallback = NS.version
    if Env then return Env.Version(addonName, fallback) or "?" end
    return NS.Meta("Version") or fallback or "?"
end
