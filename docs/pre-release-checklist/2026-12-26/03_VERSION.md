# PremadeGroupsFilterExtension: version proposal, 2026-12-26

Base: 2.1.0 (TOC `## Version:` at 2.1.0-release). Version: **2.2.0 (minor)**.

**The owner ruled 2.2.0 for every addon** (2026-12-26, after the first bumps were pushed and synced: "for all
of the addons, make them a minor version increase - so they should all be on 2.2.0 now";
Ka0sAddonsCommonTasks/docs/2026-12-26-RELEASE/00_PLAN.md, *Later rulings*). The re-version commit 3cabf32
"Release 2.2.0" wrote it over the first bump's 2.1.1 (a8337bb), with a fresh `--release 2.2.0` battery. No
`2.1.1-release` tag was ever created.

releasing-§3's own reading differs. The helper proposes minor (2.2.0) from two commits, but the diffs read
patch, which is what the first bump took:

- 9553296 "README: Usage in feature sub-sections": README.md only, a restructure of existing text: none.
- 95077da "SD-FIN-10: README review (preset buttons, unblock menu entry, hand-add line, US/EU regions)": README.md only, describing features that shipped in 2.1.0: patch (wording).

No defaults or settings rows were added. locales/enUS.lua adds the panel title without the brand word and
one diagnostics line. settings/Blocklist.lua redraws the existing Blocked Leaders rows through a virtual
list. No slash verb added or removed. `proposal.flags`: none. The owner's ruling, not the commit reading,
sets 2.2.0.

| Commit | Level | Reason |
|---|---|---|
| 3cabf32 Release 2.2.0 | none | the re-version to the owner's 2.2.0 |
| 1fe5e26 REL: pre-release record after the bump and the CurseForge sync | none | record only |
| a8337bb Release 2.1.1 | none | the first bump |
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
| 7c2b440, 31b5822, 542d74b, aedbbd5, 7a32f85, f1ba47d, 2ebea5d, 46d78c0, 6f066d0, c0f833f, eec4821, 964d230, 669f0eb, 6612e9d, 50152e4, 2062351 | none | docs, tests or record only |
