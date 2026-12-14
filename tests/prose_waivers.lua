-- tests/prose_waivers.lua -- the per-file, per-word waivers the kit's prose gate reads
-- (tests/_kit/test_prose.lua, localization-§5).
--
-- A waiver is localization-§5's MAY for a British spelling that is not this repository's English to
-- correct: per file AND per word, with the reason beside it. The kit skips this file by name, so a
-- reason may name the word it is about.

return {
    waived = {
        -- Game data: "Greymane" is a US realm name (Chicago data center), spelled by Blizzard. The
        -- map matches the client's realm name, so respelling it is a realm that never resolves.
        ["defaults/Realms.lua"] = { grey = true },
        -- A LIBRARY'S CATALOG NAME. LibKa0s-Media-1.0 ships the debug console's minimize mark (its
        -- title bar from DebugLogWindow minor 6, LibKa0s v1.133.0) as `media/icons/minimise.tga`, and
        -- the `LibKa0s icons:` declaration under the provenance line must name it that way: the kit's
        -- parser and LibKa0s tools/prune-icons.lua match it against the catalog, so `minimize` there is
        -- an unknown name and the prune refuses it.
        ["CLAUDE.md"] = { minimis = true },
    },
}
