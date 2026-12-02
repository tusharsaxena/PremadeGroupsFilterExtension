Delta: LibKa0s v1.109.0 -> v1.113.0 (span: v1.109.0 v1.112.0 v1.113.0)

# 01 Delta: the consolidated span v1.109.0 to v1.113.0

Written 2026-12-01 by RV124-PGFE, beside `docs/revendor/2026-12-01-v1.124.0/`. A records-only back-fill: these tags
were carried by the 2026-11-21 sync follow-ups and the 2026-11-24 feedback batch, and none got a bundle.

## The listing (the standards audit's re-vendor check, Step 3h)

```sh
horizon=$(ls -1 docs/revendor | sort | head -1 | cut -c1-10)     # 2026-10-22
# vendored: tag_at over `git log --since="$horizon 00:00" -- libs/LibKa0s tests/_kit`
#           plus the CLAUDE.md commits that roll the provenance line
# recorded: the tags named by each docs/revendor/*/ folder (a span folder's line 1)
grep -vxF -f recorded.txt vendored.txt
```

```
vendored: v1.75.0 v1.75.1 v1.75.2 v1.76.0 v1.77.0 v1.80.0 v1.81.0 v1.82.0 v1.83.0 v1.84.0 v1.85.0 v1.89.0
          v1.90.0 v1.91.0 v1.92.0 v1.93.0 v1.105.0 v1.106.0 v1.107.0 v1.108.0 v1.109.0 v1.112.0 v1.113.0
unrecorded:
v1.109.0
v1.112.0
v1.113.0
```

## The commits that carried them

```
$ git log --oneline 66d107e^..eeabed9 -- libs/LibKa0s tests/_kit CLAUDE.md
```

- v1.109.0: `66d107e` (FU-RV-PGFE, kit revision 59) and `c563ac0` (the re-cut's Compat 5 and Sim 4).
- v1.112.0: `e306431` (FB-PGFE-01, kit revision 60).
- v1.113.0: `5982096` (FB2-PGFE-01, kit revision 60) and `eeabed9` (FB2-PGFE-02, the re-cut).
