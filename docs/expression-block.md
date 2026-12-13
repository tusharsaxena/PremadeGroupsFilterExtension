# Expression block format — Ka0s Premade Groups Filter Extension

Spilled from [`ARCHITECTURE.md`](ARCHITECTURE.md) under its ~400-line hub rule (documentation-§3, PGE-36);
registered there in `## Documentation map` -> `### Addon-specific`.

`modules/Expression.lua` owns one marked block in the dungeon state's `expression`. Clauses, each
only when its option is on, in this order: regions `( oce or chi )`, playstyles
`( relaxed or carry )`, `pgfe_samespec == 0`, `pgfe_sameclassrole == 0`,
`( mpmapintime and mpmapmaxkey >= N )`, `age <= M`, and last `not pgfe_blocked`, which is in every
block Apply writes (PGFE-3): the env hook answers it per result from the leader blocklist
(`modules/Blocklist.lua`), `false` for everyone while *Hide blocked leaders* is off, so a block, an
unblock or that switch never needs a re-apply. With no other option on, the block is
`( not pgfe_on or ( not pgfe_blocked ) )`.

With user text `U` that has real (non-comment) content:

```
-- [pgfe] begin: managed by Ka0s PGF Extension (Apply rewrites, Clear removes)
( not pgfe_on or ( <clauses joined by " and "> ) ) and (
-- [pgfe] end
U
-- [pgfe] close
)
```

With `U` empty or comment-only (wrapping it would hand PGF `( … ) and ( )`, a parse error), the
block is just the begin marker, `( not pgfe_on or ( <clauses> ) )` and the end marker, followed by `U` unchanged.
PGF's normalization drops `--` lines and joins the rest, so the result is `( clauses ) and ( U )`
and an `or` in `U` cannot change precedence. The `not pgfe_on or` guard makes the block neutral
whenever the env hook did not run: the block lives in PGF's state, which outlives this addon's
runtime (a stand-down, an AddOns-list disable, an uninstall), and without the guard `pgfe_samespec
== 0` would compare nil and hide every group. Strip removes `begin..end`, and a `close` marker with
the `)` line after it. Three shapes are **damage**: a begin without an end, a close not followed by
`)`, and a wrapped block (its body ends `and (`) with no close + `)` pair after it. Apply and Clear
refuse and leave the text alone. Deleting both the close marker and its `)` is refused the same way,
on purpose: the text may well be recoverable, but Strip never guesses. Everything outside the block
is kept line for line, blank edge lines included. No clauses means no block. Over 2000 characters
(PGF's edit-box limit) refuses. User text with a `--` after other text on a line (outside a quoted
string) refuses Apply with `MSG_INLINE_COMMENT`: PGF keeps that line and joins it with the next, so
the comment would swallow the close `)` and the joined expression would not compile. Clear still
works, since it wraps nothing.
