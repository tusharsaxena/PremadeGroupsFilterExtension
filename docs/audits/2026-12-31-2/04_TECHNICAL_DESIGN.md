# 04. Technical design: Ka0s Premade Groups Filter Extension

## PGE-60: the two number boxes

**Before.** The key level and maximum age boxes store on Enter and on leaving the box, and nothing in the register says so.

**After (recommended).** The boxes keep their behavior, and `docs/ARCHITECTURE.md`'s `## Documented deviations` gains one row:

| Column | Text |
|---|---|
| Rule | standalone-windows (*Typed text is saved on Enter or Save, and the box shows whether it is*, v2.154.0), anti-patterns #151 |
| What differs | The filter panel's two number boxes, key level and maximum age (`modules/PanelRows.lua` `numberBox`), are not `W.SaveBox`. They store a whole number on Enter or on leaving the box, and draw no Save button and no state |
| Why | Each holds two or three digits in a box 28 or 36 px wide, and the library's Save button alone is at least 44 px. The number is a filter value for the next Apply, like the checkboxes beside it. Leaving the box has to keep it, or a player who types a level and clicks Apply would apply the old one. A number out of range goes back to the stored one |
| Decided | The date of the owner's answer |
| Re-check trigger | The standard gains a rule for number boxes, `W.SaveBox` gains a compact or number form, or the panel gains a box that stores words |

No code, test or smoke row changes.

**Considered and not recommended.**

- *Move both to `W.SaveBox`.* Each row would need about 60 px more, the panel's width is its host window's, and a number typed just before
  Apply would no longer count.
- *Keep the boxes and stop storing on focus lost.* The same loss at Apply, with still no sign of what is saved.

Both turn on the client letting go of a box when the player clicks elsewhere. The panel's own comments and smoke row APPLY-2 rely
on that, and this run did not check it in game.

The same question may be worth raising in the standard, whose exempt list names a slider's number box and no other. That is
the owner's call and does not hold this addon.

## PGE-61: the third number box

**Before.** The tooltip table and smoke row APPLY-19 say three number boxes; APPLY-15 names a *min score* box.

**After.** They say two number boxes, key level and maximum age. The rows' results stay as the owner marked them.

## PGE-59: the comment beside the four ceilings

**Before.** Four ceilings with no measured figure beside them.

**After.** One comment above `blocklistList50` in `tests/perf.lua`: a draw is 103383 bytes, a remove 153352, an add 154115, measured
2026-12-31 on LibKa0s v1.152.0, plus about 2%. If a fix that lands first moves the figures, measure again and write those. The ceilings
stay unless they do.
