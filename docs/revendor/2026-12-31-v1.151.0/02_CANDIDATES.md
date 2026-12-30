# Candidates: LibKa0s v1.150.0 -> v1.151.0

One, and it was decided before the re-vendor (standard v2.154.0, options-ui-§36; the owner's ruling of 2026-12-31).

- **`O.SaveBox`** (OptionsSaveBox 1; `docs/api/Options/version-44.5.50.5.7.3.10.19.6.2.4.23.5.15.8.5.8.10.16.4.1.2.6.3.1.2.1-docs.md`)
  for the note box of each blocked leader (`settings/Blocklist.lua`), the one box of this addon that stores typed text by
  itself.

The other text boxes are exempt, by the table in standalone-windows, *Typed text is saved on Enter or Save, and the box
shows whether it is*:

| Box | Where | Why it is exempt |
|---|---|---|
| Name-Realm and Note over the list | `settings/Blocklist.lua`, `renderAddLine` | A two-field form whose own **Block** button is the save |
| The EllesmereUI skin's link | `settings/Panel.lua`, `addPGFSkinLink` | A copy box |
| Save as | `modules/PanelRows.lua`, `POPUP_SAVE_AS` | A dialog with its own Save button |
| Key level, age in minutes | `modules/PanelRows.lua`, `numberBox` | Filters |
| The key range | `modules/PanelRows.lua`, `buildCopyBox` | A copy box |

`W.SaveBox` has no use here: no window of this addon's own holds a box that stores text.
