local addonName, NS = ...
-- core/CoreSetup.lua — NS.Print from LibKa0s-Core-1.0; every tagged chat line leaves through here.
--
-- A descriptor and a degradation stub, nothing else (library-stack-§7). First in # Core: every
-- later file captures the printer at load. NS.PREFIX is defined in core/PGFE.lua, which loads
-- later, so the prefix is handed over as a FUNCTION the library re-reads on every call.

-- The one cause clause every degraded seam appends its own "so <what> is unavailable" to, already
-- localized (locales/enUS.lua loads first). Each seam wraps it in its own whole-sentence key.
NS.LIBKA0S_MISSING = NS.L["The LibKa0s library is missing from this installation of %s (expected in libs/LibKa0s)"]
    :format(NS.BRAND)

NS.Util = NS.Util or {}

-- The HOST owns the rejected-event list (events-frames-taint-§1); the [Init] summary and the
-- diagnostics report surface it.
NS.rejectedEvents = NS.rejectedEvents or {}

local lib = LibStub and LibStub("LibKa0s-Core-1.0", true)

if not lib then
    -- Degrade, never error. The printer works (short pre-library fallback) and says "not
    -- installed" ONCE, on the first line printed.
    local function probeConcat(v) return table.concat({ v }) end
    function NS.IsConcatSafe(v) return (pcall(probeConcat, v)) end
    function NS.SafeToString(v)
        if v == nil then return "nil" end
        if type(v) == "boolean" then return tostring(v) end
        if NS.IsConcatSafe(v) then return tostring(v) end
        return "<secret>"
    end

    local announced = false
    function NS.Util.print(...)
        if not announced then
            announced = true
            print(NS.PREFIX, NS.L["%s; running on reduced built-in fallbacks."]:format(NS.LIBKA0S_MISSING))
        end
        local parts = {}
        for i = 1, select("#", ...) do parts[i] = NS.SafeToString((select(i, ...))) end
        print(NS.PREFIX, table.concat(parts, " "))
    end
    NS.Print = NS.Util.print

    -- The chrome degrades to NOTHING rather than to a hand-copied backdrop (standalone-windows).
    NS.SKIN            = {}
    NS.ApplySkin       = function() end
    NS.MakeCloseButton = function() return nil end
    -- No pixel watch without the library (CorePixel), so nothing to bound and nothing to re-lay.
    NS.PixelStop       = function() return nil end
    NS.RefreshPixels   = function() end
    NS.PixelSize       = function(_, n) return n end

    -- The SafeRegister* family as ONE-RUNG pcall bodies (events-frames-taint-§1).
    local function reject(rejected, event)
        if type(rejected) ~= "table" then return end
        for i = 1, #rejected do if rejected[i] == event then return end end
        rejected[#rejected + 1] = event
    end
    NS.SafeRegisterEvent = function(target, event, handler, rejected)
        local ok = pcall(target.RegisterEvent, target, event, handler)
        if not ok then reject(rejected, event) end
        return ok
    end
    NS.SafeRegisterUnitEvent = function(frame, event, rejected, unit1, unit2)
        local ok = pcall(frame.RegisterUnitEvent, frame, event, unit1, unit2)
        if not ok then reject(rejected, event) end
        return ok
    end
    NS.SafeRegisterEvents = function(target, events, handler, rejected)
        local n = 0
        for _, event in ipairs(events) do
            if NS.SafeRegisterEvent(target, event, handler, rejected) then n = n + 1 end
        end
        return n
    end
    return
end

NS.IsConcatSafe, NS.SafeToString = lib.IsConcatSafe, lib.SafeToString

NS.SafeRegisterEvent     = lib.SafeRegisterEvent
NS.SafeRegisterUnitEvent = lib.SafeRegisterUnitEvent
NS.SafeRegisterEvents    = lib.SafeRegisterEvents

NS.SKIN = lib.SKIN

-- WRAPPED, TO SAY WHO IS ASKING (skinning-§1): with no `skin` table the window edge is the owner's
-- skin (core/SkinSetup.lua registers it), and a frame shelled here repaints with it.
NS.ApplySkin = function(frame, skin)
    return lib.ApplySkin(frame, skin, addonName)
end

-- WRAPPED, TO SAY WHO IS ASKING (standalone-windows, a MUST). Every close control in the addon is
-- built through here, because a two-argument call to the factory silently draws the fallback glyph.
NS.MakeCloseButton = function(parent, onClick)
    return lib.MakeCloseButton(parent, onClick, addonName)
end

-- THE PIXEL STOP (LibKa0s v1.129.0, CorePixel 3, LibKa0s#132). The panel lives under PGF's dialog,
-- another addon's frame, and PVEFrame; a pixel watch started under a registered stop post-hooks
-- SetScale up to it and nothing above, so no key lands on either. Register the root BEFORE building
-- under it: a hook already made cannot be unmade. Feature-detected, as an older Core copy loaded
-- first by another addon has neither member.
NS.PixelStop = function(root)
    if type(lib.PixelStop) == "function" then return lib.PixelStop(root) end
    return nil
end
-- The re-lay for a scale change above the stop, which no hook sees.
NS.RefreshPixels = function()
    if type(lib.RefreshPixels) == "function" then lib.RefreshPixels() end
end
-- `n` physical pixels in `frame`'s UI units (CorePixel 2's public PixelSize; `n` itself without it):
-- modules/PanelAccent.lua's ring and square (PGFE-28).
NS.PixelSize = function(frame, n)
    if type(lib.PixelSize) == "function" then return lib.PixelSize(frame, n) end
    return n
end

-- `sink` is the Lua global print so the headless harness captures every chat line.
local printer = lib:New({
    prefix = function() return NS.PREFIX end,
    sink   = function(line) print(line) end,
})

-- NS.Print and NS.Util.print MUST be the SAME function object: AceAddon:NewAddon(NS, ...,
-- "AceConsole-3.0") stamps AceConsole's :Print over NS.Print, and core/PGFE.lua reclaims it by
-- repointing NS.Print at NS.Util.print (architecture-§2, anti-pattern #36).
NS.Print = printer.Print
NS.Util.print = NS.Print
