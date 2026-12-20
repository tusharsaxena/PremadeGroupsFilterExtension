# Dependencies — Ka0s Premade Groups Filter Extension

What you need installed to build, run, test or release this addon. Commands are for
**WSL2 / Ubuntu** (the collection's development environment). How to *verify* the addon once you
are set up is [`docs/testing.md`](docs/testing.md); this file only covers *what to install*.

Every entry says what needs it and how that is known. Anything only plausibly required is marked as
such rather than listed as a requirement.

## Runtime (in-game) — what a player needs

- **World of Warcraft (Retail).** Single `## Interface: 120107` line in
  `PremadeGroupsFilterExtension.toc` — Retail only.
- **Premade Groups Filter — required.** `## Dependencies: PremadeGroupsFilter` in the TOC: the
  client will not load this addon without it. This addon drives PGF's own dungeon checkboxes and
  Advanced Filter Expression and hooks PGF's per-result filter environment, so it has no function
  without PGF. A hard dependency is a documented deviation from `library-stack-§6` / `toc-file-§1`
  (`docs/ARCHITECTURE.md` -> `## Documented deviations`). Verified against PGF 7.6.2.
- **PremadeRegions — not needed.** This addon replaces it: its own realm map fills PGF's `region`
  variables, and `modules/RegionTags.lua` puts the region tag on Group Finder rows and applicants.
  It stays first in `## OptionalDeps:` only so that, if a player still has it loaded, this addon
  sees it at load and steps aside (PGF's variables come from it, and this addon paints no second
  tag).
- **EllesmereUI, EllesmereUI Blizzard Skin and Premade Groups Filter - EllesmereUI Skin —
  optional.** `## OptionalDeps: EllesmereUI` (skinning-§5): with EllesmereUI and its Blizzard Skin
  module, the Skin tab offers EllesmereUI as the skin source, and LibKa0s-Skin-1.0's `eui` provider
  paints the attached panel in the EllesmereUI theme once EllesmereUI's third-party skinning and this
  addon's Third-Party Addons entry are on. The addon carries no EllesmereUI code of its own.
  Premade Groups Filter - EllesmereUI Skin skins PGF's own window to match; the Skin tab points
  at it while EllesmereUI is loaded, and with it loaded and EllesmereUI painting the panel, the
  panel's checkboxes take its accent ring and square (`modules/PanelAccent.lua`, PGFE-28). Without them nothing changes.
- **Nothing else.** Every library is vendored under `libs/` and committed (library-stack), so the
  player installs no separate library addon. The rest of `## OptionalDeps:` names the vendored libs
  for load ordering, not as things to download.
  Ace3: WoWUIDev/Ace3@ac3d1225 (untagged master; LibKa0s#76).

**Large data: none** (performance-§14, documentation-§7). The addon loads no LoadOnDemand data addon: no
`*LoadAddOn` call outside `libs/` and `tests/`, and no ForeverDB read (Retail only), which the kit's
`test_foreverdb_loads` suite checks on every run. Its only embedded data is the realm-to-region map,
`defaults/Realms.lua` (about 15 KB of Lua, a static table the TOC loads with the addon), indexed per portal on
the first region lookup (1.2 ms offline, once a session); the 2026-12-19 perf audit counts it as no large
dependency.

## Development — the contributor toolchain

| Tool | Version | Needed for | Evidence |
|---|---|---|---|
| `lua5.1` | **5.1 exactly** | the headless suite, `lua tests/run.lua`, and the offline perf scenarios (`tests/perf.lua`) | `tests/_kit/loader.lua` and `tests/loader.lua` use `setfenv` |
| `luacheck` | any recent | `~/.claude/dev-copilot/bin/ka0s-bounded luacheck .`, the other half of the green gate (the runner comes with the dev-copilot plugin; `luacheck` loads no kit, so it is never run bare) | `.luacheckrc` at the repo root |
| `ka0s-bounded` | the installed dev-copilot plugin | `~/.claude/dev-copilot/bin/ka0s-bounded`, the bounded runner for `luacheck` and any long battery (testing-§15). It exits 124 at its time limit and 137 when killed | `CLAUDE.md` green gate; the dev-copilot plugin |
| `lizard` | any recent | the `complexity` suite of `tests/_kit/run-automated-tests.sh`, which runs it over a sanitized shadow because `lizard` alone is blind in Lua (automated-tests-§3). "Any recent" holds only while the source keeps lizard's shape rule: function-literal tables are named locals, never a function literal inside a `for … in` header (the shape that crashed the runner, C-02). Since kit revision 41 a crash is reported as a complexity `fail` naming the file (`crashedFiles`), never a silent pass | `lizard --version` |
| `git` | any recent | vendoring, the vendor gate's comparison against the LibKa0s checkout, the line-ending, layout-cap, display-glyph, sample-name, client-globals and TOC-path gates, and the runner's manifest (sha/branch/dirty) | `tests/_kit/vendor_sync.lua`, `tests/_kit/test_eol.lua`, `tests/_kit/test_layout_cap.lua`, `tests/_kit/glyphs.lua`, `tests/_kit/client_globals.lua`, `tests/_kit/toc_paths.lua`, `tests/_kit/run-automated-tests.sh`, `tests/test_sample_names.lua` (`git ls-files`) |
| `bash` | **4+** (associative arrays) | the automated-test runner and the commands in this file | `tests/_kit/run-automated-tests.sh` (`declare -A`) |
| POSIX `sh`, `nproc` | Ubuntu's base install | `lua tests/run.lua --jobs N` starts its shards through the shell (`os.execute`); `--jobs auto` reads `nproc` and `/proc/meminfo` to pick N | `tests/_kit/framework.lua` |

**Lua 5.1 is a requirement, not a preference.** The harness sandboxes each source file with
`setfenv`, which was removed in 5.2 — "5.2 will probably work" is false and costs an hour to
disprove.

The vendor gate (`tests/test_vendor_sync.lua`) compares `libs/LibKa0s/` and `tests/_kit/` against a
sibling checkout of [LibKa0s](https://github.com/tusharsaxena/LibKa0s) at `../LibKa0s`. Without that
checkout its two payload cases report SKIP with the reason, never PASS.

```sh
# Lua 5.1 and luacheck
sudo apt-get update
sudo apt-get install -y lua5.1 luarocks build-essential   # build-essential: luacheck depends on luafilesystem, a C rock luarocks compiles
sudo luarocks install luacheck

# lizard — via pipx, NOT pip. Ubuntu 24.04 marks its Python EXTERNALLY-MANAGED (PEP 668),
# so `pip install lizard` fails; pipx installs it into its own venv and puts it on PATH.
sudo apt-get install -y pipx
pipx ensurepath          # then open a new shell, or: source ~/.bashrc
pipx install lizard

# verify — each of these must print a version
lua5.1 -v                # Lua 5.1.5 …   (if `lua` is not 5.1, use lua5.1 explicitly)
luacheck --version
lizard --version
git --version
bash --version           # GNU bash, version 4 or newer
```

Versions are pinned only where a version matters: `lua5.1` is hard, `luacheck` and `lizard` are
"any recent" and pinning them would be false precision. For `lizard` that rests on the source-shape
rule in its row: keep function-literal tables as named locals.

## Release / assets / maintenance

**None of this group is required to build, run or test the addon.**

- **Packaging: nothing to install.** `.pkgmeta` configures the hosting packager, which ships the
  repo as-is minus its `ignore:` list. It has no `externals:` block because every library is
  vendored and committed (library-stack-§3), so there is no local packaging step.
- **Python 3 with Pillow**, only for **regenerating** the logos from their source. Both renders are
  committed, so nothing is generated at package time:
  `media/logos/premadegroupsfilterextension.logo.128.tga` (128×128, uncompressed 32-bit; the TOC
  `## IconTexture` and the launcher) and `media/logos/premadegroupsfilterextension.logo.tga`, the
  512x512 landing-page render (uncompressed 32-bit). The recipe (layout-§4), run by hand when
  `media/logos/premadegroupsfilterextension.logo.png` changes:

  ```sh
  sudo apt-get install -y python3-pil
  python3 -c 'from PIL import Image; Image.open("media/logos/premadegroupsfilterextension.logo.png").convert("RGBA").resize((128, 128), Image.LANCZOS).save("media/logos/premadegroupsfilterextension.logo.128.tga", format="TGA", orientation=1)'
  python3 -c 'from PIL import Image; Image.open("media/logos/premadegroupsfilterextension.logo.png").convert("RGBA").resize((512, 512), Image.LANCZOS).save("media/logos/premadegroupsfilterextension.logo.tga", format="TGA", orientation=1)'
  python3 -c 'import PIL; print(PIL.__version__)'   # verify
  file media/logos/*.tga   # check: RGBA 128 x 128 x 32 and RGBA 512 x 512 x 32, both "top"
  ```

  Pass no `compression=`: both TGAs stay uncompressed, and `tests/test_setup.lua` reads their
  headers.
- **`python3`, standard library only** (`re`, `string`, `sys`), for the realm-map maintenance tool
  `tools/realm_map_diff.py` ([`docs/realm-map-maintenance.md`](docs/realm-map-maintenance.md)), run
  by hand when checking the realm map against PremadeRegions.

  ```sh
  sudo apt-get install -y python3
  python3 --version   # verify
  ```

## Am I set up correctly?

```sh
lua tests/run.lua                                     # the suite — must be green
lua tests/run.lua --jobs auto                         # the same, sharded — must be green
~/.claude/dev-copilot/bin/ka0s-bounded luacheck .     # must be 0 warnings / 0 errors
bash tests/_kit/run-automated-tests.sh --suite complexity   # the sighted complexity report (release-time);
                                                      # never raw `lizard`, which is blind in Lua (automated-tests-§3)
```

See `docs/testing.md` for what those commands mean and when each is run.
