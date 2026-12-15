# Series 9 ledger: what the scope promises against what the build holds

**Measured 2026-12-14** from the source the live build is made of (`dynamic-atlas-v8/`, the v9.6.3 source): the `year` fields and `features` arrays of `keyframes.js`, `religion-keyframes.js`, `trade-route-keyframes.js` and `language-keyframes.js`, the pair keys of `transitions.js`, and a text search of `main.js`, `renderer.js` and `controls.js`. The phase list is the roadmap's (`dynamic-atlas-roadmap.md` § "Next: Series 9") and the scope's (`series-9-scope.md`, phases 9.1 to 9.7). Block C1 of the scout report (`globe:docs/design/atlas-scout-2026-12-05.md` § 3). Reading only: nothing in the page changes with this file.

## 1. The phases

| Phase | The scope promises | The build holds (measured) | Gap |
|---|---|---|---|
| 9.1 Political entities, Tier 1 + 2, 23 new keyframes | 23 keyframes 1492 to 2024; a `tier` property on the feature schema; renderer filtering by tier and zoom; transitions for the 22 new pairs; regional batches | **23 of 23 keyframe years present** (1492, 1520, 1555, 1600, 1648, 1700, 1763, 1789, 1815, 1848, 1867, 1884, 1900, 1914, 1920, 1938, 1945, 1960, 1975, 1991, 2000, 2010, 2024), 1,275 features across the 24 keyframes from 1453 (1,146 across the 28 before it); **all 23 transition pairs from 1453_1492 to 2010_2024 authored** (51 pairs in the file for 52 keyframes). Feature keys are `name, color, desc, isMulti, coords` only: **no `tier` on any of the 2,421 political features**; no tier or zoom filtering in the renderer | Data and transitions done. The tier property and the filter are not started (they are also 9.6) |
| 9.2 Religion extension | 23 new keyframes with the schisms (Catholic / Lutheran / Reformed / Anglican / Orthodox), Safavid Shia, Sikhism, colonial Christianity | 29 keyframes, 500 BCE to **1453**, 441 features, 17 at 1453. **0 of 23** Series 9 keyframes | Not started. At the 1453 density, about 390 polygons (17 x 23) |
| 9.3 Language extension | 23 new keyframes: national consolidation, colonial spread, 20th-century dynamics | 29 keyframes, 500 BCE to **1453**, 887 features, 40 at 1453. **0 of 23** | Not started. At the 1453 density, about 920 polygons (40 x 23) |
| 9.4 Trade routes extension | Age of Sail, industrial infrastructure, the global mesh and its fade | 30 keyframes, 500 BCE to **1453**, 508 features, 19 at 1453. **0 of 23** | Not started. At the 1453 density, about 440 routes (19 x 23); the mesh era is a new rendering idea, not a count |
| 9.5 Alliance overlay (new layer type) | Pre-WWI alliances, WWII Axis/Allies, NATO/Warsaw Pact, modern blocs; dashed borders, low fill | **No data file, no global, no renderer or control code** for an alliance layer | Not started |
| 9.6 Tier system | `tier` on all features, retroactive to the 500 BCE to 1453 data; renderer filtering by zoom | No `tier` anywhere in the data; no filter code | Not started |
| 9.7 Governance layer (V-Dem choropleth) | Choropleth over political entities from the V-Dem regime classification, 1789 onward, with its own toggle, opacity and labelled source | **No data, no code.** The scope section is the design | Not started; the data would come from the V-Dem dataset (its licence to be read from its record before use) |

What the visitor meets today: the political layer runs to 2024; each of the three overlays stops at 1453 and, with the slider past that year, holds its 1453 map under the moving borders without saying so. Block B1 (staged 2026-12-14 as v9.6.4, both ways, decision 4 pending) puts the "data ends 1453" note in the legend.

## 2. The 23 Series 9 keyframes, political layer: built against the scope's estimate

The scope estimated Tier 1 and Tier 2 counts per keyframe (`series-9-scope.md` § "Keyframe Years"). The build has no tiers, so its count is features of all kinds.

| Year | Features built | Scope's Tier 1 + Tier 2 estimate | Transition into it |
|---|---|---|---|
| 1453 (last pre-Series-9 keyframe) | 59 | (not in scope) | 1350_1453 |
| 1492 | 68 | 12 + 35 = 47 | 1453_1492 |
| 1520 | 64 | 12 + 40 = 52 | 1492_1520 |
| 1555 | 53 | 12 + 40 = 52 | 1520_1555 |
| 1600 | 51 | 14 + 45 = 59 | 1555_1600 |
| 1648 | 44 | 14 + 50 = 64 | 1600_1648 |
| 1700 | 38 | 14 + 50 = 64 | 1648_1700 |
| 1763 | 34 | 12 + 50 = 62 | 1700_1763 |
| 1789 | 34 | 12 + 50 = 62 | 1763_1789 |
| 1815 | 34 | 12 + 55 = 67 | 1789_1815 |
| 1848 | 38 | 12 + 60 = 72 | 1815_1848 |
| 1867 | 36 | 12 + 60 = 72 | 1848_1867 |
| 1884 | 36 | 10 + 65 = 75 | 1867_1884 |
| 1900 | 35 | 8 + 65 = 73 | 1884_1900 |
| 1914 | 34 | 8 + 65 = 73 | 1900_1914 |
| 1920 | 41 | 10 + 70 = 80 | 1914_1920 |
| 1938 | 41 | 8 + 65 = 73 | 1920_1938 |
| 1945 | 44 | 10 + 70 = 80 | 1938_1945 |
| 1960 | 61 | 8 + 100 = 108 | 1945_1960 |
| 1975 | 71 | 6 + 140 = 146 | 1960_1975 |
| 1991 | 84 | 4 + 170 = 174 | 1975_1991 |
| 2000 | 90 | 3 + 190 = 193 | 1991_2000 |
| 2010 | 92 | 3 + 195 = 198 | 2000_2010 |
| 2024 | 93 | 3 + ~195 = ~198 | 2010_2024 |

Read: the early modern keyframes are built above the estimate (1492 to 1555), the 18th and 19th centuries at about half of it, and the 20th century at about half as the nation-state count climbs. Whether the gap is missing Tier 2 states or a different grain of drawing is a question for the data-model conversation, not a count this ledger can settle.

## 3. The overlays at 1453, the density the extensions would continue

| Overlay | Keyframes | Years | Features in all | Features at 1453 | Feature keys |
|---|---|---|---|---|---|
| Religion | 29 | 500 BCE to 1453 | 441 | 17 | name, tradition, color, desc, coords |
| Trade routes | 30 | 500 BCE to 1453 | 508 | 19 | name, color, desc, weight, opacity, status, waypoints |
| Language | 29 | 500 BCE to 1453 | 887 | 40 | name, family, color, desc, coords, isMulti |

The trade layer has one keyframe the others lack (336 BCE). Political keyframes before 1453: 28, so the overlays track the political years one for one apart from that.

## 4. How to re-measure

From the atlas repo root, with node: concatenate the four keyframe files and count `KEYFRAMES`, `RELIGION_KEYFRAMES`, `TRADE_ROUTE_KEYFRAMES`, `LANGUAGE_KEYFRAMES` (length, first and last `year`, sum of `features.length`), list the keys of `ENTITY_TRANSITIONS` in `transitions.js`, and search `renderer.js`, `main.js` and `controls.js` for `tier`, `alliance` and `governance` (0 hits each on 2026-12-14). The numbers above are the output of that script on this date; they move when the data does.
