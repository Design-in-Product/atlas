# 2026-12-23 — Tessera log (atlas)

## 10:31 PST — 10:22 fire: brief 12-23 applied (tests outside the program; anchors counted)

- Sync: already up to date at 5947cc1. Fire check before the edits: 7 of 7 OK. No mail. Brief 12-23 read at https://designinproduct.com/internal/briefs/2026-12-23-brief/ (200).
- Finding 1 (test-like code outside the checked program kept a type error two days): no TypeScript here (0 tsconfig). The analogue, measured: of this repo's scripts, three were run by nothing each fire: `scripts/test_ends_mode.js` (plain node), `scripts/test_legend_sections.js` (needs jsdom, which lives outside the tree) and `scripts/tiebreak_cycle.py` (an analysis tool). All parsed (bash -n, ast.parse, node --check: 8 files, 0 red). Done: the fire check gains check h, a syntax sweep over every script with two planted unparsable files as the control (planted red in the tree reads NOT OK, measured), and check i, the ends-mode test run on the source each fire (7 of 7; a moved anchor reads NOT OK, measured). The two scripts still outside the program are written down in the handoff with the reason each stays outside. Nine checks now.
- Finding 2 (census before dismissing a pattern; count sites, not files): the two node tests located their subjects by `indexOf` with no guard, 4 sites (detector: grep for indexOf, run on a planted positive and a comment negative), so a moved or duplicated anchor would have sliced garbage silently. Both tests now count each anchor and refuse with the anchor named unless it occurs exactly once: real source 7 of 7 and 15 of 15; renderer.js (anchor absent) and a planted duplicate both refuse naming "var LAYER_IDS".
- Housekeeping found by the tree check: my census ran py_compile, which wrote `scripts/__pycache__/`; one such `.pyc` was already TRACKED here (wait_pages, since the 12-10 copy). Removed, and `__pycache__/`, `*.pyc` added to `.gitignore`.
- Drain: applied; proof follows. Deferred: religion criteria in the sketch (blocker: xian's content decision); C2, C3, D, block E (blocker: the conversations and his word); the cultural-influence layer (blocker: the video xian will pass on).

## 10:37 PST — closed

- 91cf88c deployed (workflow); fire check 9 of 9 OK for 91cf88c. Mail CLEAN at 10:33 and 10:37.
- Drain: closed; nothing deferred without a blocker (named above).
