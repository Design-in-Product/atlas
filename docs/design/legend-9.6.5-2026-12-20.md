# Legend with several overlays on — the 9.6.5 question (stack or tabs)

**Written 2026-12-20 (Tessera), for xian's decision; decided and built 2026-12-21 (see the end).** Source read (at 3517c58): `dynamic-atlas-v8/index.html`, the `panel-legends` div (cited as lines 91–111 then; re-read 2026-12-25 after 042ca39 rewrote its headings, still those lines), `styles.css` from `.panel-content` to `.legend-note` (cited as lines 99–167 then; 042ca39 added the 9.6.5 `.legend-head` rules after them, lines 169–190 on 12-25, so the range no longer covers all the legend styling), `controls.js`, `renderer.js`, `moment.js`; counts from the four keyframe files. Constructs are named so the citation survives line shifts (brief 12-25).

## What xian saw

"The legend will jump back-and-forth between showing, for instance, religions and trade routes … they may have to stack or be given tabs" (via Janus, 2026-12-20 09:05).

## What the code does today

The four legends are already stacked. Each is its own block (`#political-legend`, `#religion-legend`, `#language-legend`, `#trade-legend`) inside `.panel-legends`, shown or hidden by its layer's checkbox, and all of them sit in `.panel-content`, which scrolls (`overflow-y: auto`). Every frame, each visible legend is emptied and rebuilt from the features drawn (`innerHTML = ''` then one row per feature).

So the overlay legends do not replace one another; they sit **below the political legend**, and the political legend changes length as the slider moves:

| Keyframe | Political legend rows | Where the religion legend begins (about 20 px a row) |
|---|---|---|
| 500 BCE | 18 | ≈ 360 px down |
| 1000 CE | 51 | ≈ 1,020 px |
| 1453 | 59 | ≈ 1,180 px |
| 1914 | 34 | ≈ 680 px |
| 2024 | 93 | ≈ 1,860 px |

Between adjacent keyframes the political count swings by up to 17 rows (1945 → 1960), 13 (1975 → 1991), 11 (1520 → 1555). A religion legend of 12–17 rows, a trade legend of 13–20 or a language legend of 25–40 rows therefore slides up and down the panel as the year changes, and on a laptop screen it is usually below the fold, so it appears, disappears and moves: the jumping. The rebuild every frame adds a second effect: the scroll position of `.panel-content` is kept, but the content under it moves, so what is visible at a fixed scroll changes.

## The two shapes

**Stack, kept (collapsible sections with sticky headers).** Keep the four blocks in order but make each `h3` a sticky header that collapses its section on click, with the political section collapsed by default when any overlay is on, and give `.panel-legends` its own scroll so the layer controls above stay put. Cost: CSS plus a few lines in `controls.js`; no change to the renderers. Everything stays visible at once if the reader wants it; the moving part is contained inside one section.

**Tabs.** One legend area with a tab per visible layer (Political · Religion · Language · Trade), showing one legend at a time; the active tab follows the most recently toggled layer, and the data-ends note (`moment.js`) moves into the tab body. Cost: a small tab strip in `index.html`, CSS, and one function in `controls.js` that sets which block is shown; renderers untouched. Only one legend is visible, so nothing moves, but comparing two layers' legends needs a click.

## Recommendation

Stack with collapsible, sticky sections. It is the smaller change to a structure that already exists, it keeps the atlas's habit of showing everything that is on, and it removes the jump by containing it: the political legend becomes one collapsed row ("Political, 51 entries") whenever an overlay is on, so the overlay legends start at a fixed height. Tabs are the better answer only if the political legend should stay fully open while overlays are on; then nothing short of hiding one legend stops the movement.

Either way the change is 9.6.5 (xian: "a .5 release issue"), built in `dynamic-atlas-v8/`, proven by `scripts/prove_build.sh`, staged at its own URL first as 9.6.4 was.

**Decided 2026-12-21:** xian answered "Tessera picks" (via Janus, 10:50). Built as the recommendation, collapsible sections with sticky headers, in `dynamic-atlas-v8/legend-sections.js` (loads last; counts read from the drawn rows by a MutationObserver; the political section folds by itself when an overlay is on, a hand toggle wins), staged as v9.6.5 at its own URL. One consequence of folding: the data-ends note (`moment.js`) sits inside a section body, so a folded overlay section hides its note until opened; only the political section folds by itself, and it has no note.
