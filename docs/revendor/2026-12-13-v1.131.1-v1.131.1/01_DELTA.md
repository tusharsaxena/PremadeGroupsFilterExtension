Delta: LibKa0s v1.131.1 -> v1.131.1 (span: v1.131.1)

Written 2026-12-13 by RV-PGFE, beside `../2026-12-13-v1.132.0/`. A records-only back-fill: the one tag this addon
vendored without a bundle. No code, library or kit file moved because of it.

## Listing

```sh
horizon=$(ls -1 docs/revendor | sort | head -1 | cut -c1-10)    # 2026-10-22
# the audit's walk over libs/LibKa0s and tests/_kit, plus the CLAUDE.md commits that roll the line
grep -vxF -f recorded.txt vendored.txt
```

Output (30 vendored tags, 29 recorded):

```
v1.131.1
```

v1.131.1 was vendored by `6987c9b` ("RV-1311: re-vendor LibKa0s v1.131.1", SimPanelRender minor 7, the sim step
panel's close mark gets its header slot back), base v1.131.0. That hotfix re-vendor ran across the collection with
no bundle.
