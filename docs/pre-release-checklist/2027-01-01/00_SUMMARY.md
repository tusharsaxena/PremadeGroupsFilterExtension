# PremadeGroupsFilterExtension: release checklist, 2027-01-01

- Moment: check
- Standard: v2.154.0. LibKa0s: v1.152.0
- HEAD: b1e3b4a on feat/2026-12-30-pre-release
- Last tag: 2.2.0-release (2026-12-26), 86 commits since (78 without merges)

Verdict: blocked by B4. No question is open.

B4 is `not evaluated`, not failed: this run was told to run no suite, so the commit gate was not run again at this HEAD. It was green earlier today at 6113eb3, and only files under docs/ have changed since. The 2.3.0 battery still covers the tree.

Proposed version: 2.3.0 (minor); the owner confirms it. See 03_VERSION.md

Next: run the commit gate at HEAD and then `/dev-copilot:wow-release-checklist` once more (`/dev-copilot:wow-pre-release` does both). If the gate is green, nothing else blocks.

Blockers: 12 passed / 0 blocking / 2 owed / 3 n/a / 1 not evaluated, which blocks. Warnings raised: 3 (W1, W2, W3).
