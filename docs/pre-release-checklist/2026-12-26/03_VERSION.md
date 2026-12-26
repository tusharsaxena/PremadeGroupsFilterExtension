# PremadeGroupsFilterExtension: version proposal, 2026-12-26

Base: 2.1.0 (TOC `## Version:` at 2.1.0-release). Proposed: **2.1.1 (patch)**, the owner confirms it.

The helper proposed minor (2.2.0), set by two commits. Both are lowered after reading the diffs:

- 9553296 "README: Usage in feature sub-sections": README.md only, a restructure of existing text: none.
- 95077da "SD-FIN-10: README review (preset buttons, unblock menu entry, hand-add line, US/EU regions)": README.md only, describing features that shipped in 2.1.0: patch (wording).

No defaults or settings rows were added (`git diff --stat 2.1.0-release..HEAD -- defaults core/Database.lua` empty). locales/enUS.lua adds the panel title without the brand word and one diagnostics line. settings/Blocklist.lua redraws the existing Blocked Leaders rows through a virtual list. No slash verb added or removed. `proposal.flags`: none.

| Commit | Level | Reason |
|---|---|---|
| 9553296 README: Usage in feature sub-sections | none (helper: minor) | README restructure |
| 95077da SD-FIN-10: README review | patch (helper: minor) | wording |
| aafe90b, 2f6c35f README and inventory review fixes | patch | wording, test badge |
| 452bb48 Blocklist.IsBlocked takes IsEmpty's fast path | patch | refactor |
| 7d65bf2 drop unused NS.FadeShow and NS.FadeIsFading | patch | dead code |
| acf74ea, b7e8ed7, c7c67f7, cff1e09, a23681e, f5c912b, e99a900 | patch | LibKa0s re-vendors (v1.137.0 to v1.142.0) |
| 3014092 diagnostics step on the stepReports console | patch | debug console |
| dcba8c5 docs and smoke rows; e3c6bb7 review fixes | patch | fixes |
| dd0df31 long reports fill the console in steps | patch | performance |
| c6b4cfe open timers on the panel and Blocked Leaders page | patch | debug timing |
| 398f5fc Blocked Leaders entries through the virtual list | patch | performance |
| 0e85d15 Blocked Leaders list kept sorted until it changes | patch | performance |
| 65212de panel and debug console title without Ka0s | patch | wording |
| 105390a README config verb | patch | wording |
| 79b3af5, 99430af | none | quirks restamp, smoke wording |

The commits since the morning run (105390a, 79b3af5, 99430af) change README wording, the quirks stamp and smoke row text: the level stays patch.
| 7c2b440, 31b5822, 542d74b, aedbbd5, 7a32f85, f1ba47d, 2ebea5d, 46d78c0, 6f066d0, c0f833f, eec4821, 964d230, 669f0eb, 6612e9d, 50152e4, 2062351 | none | docs, tests or record only |
