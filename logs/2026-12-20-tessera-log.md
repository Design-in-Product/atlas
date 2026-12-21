# Tessera log — 2026-12-20 (Dynamic Atlas)

## 09:10 PST — mail wake: xian's ship on 9.6.4 (via Janus, 09:05); the index moved to the 9.6.4 build; legend note recorded for 9.6.5

- Memo (globe inbox) `janus-to-tessera-cc-xian-ship-atlas-9-6-4-legend-note-for-later-2026-12-20.md`: xian looked at the preview, "I am good with shipping it"; the legend jumps between overlays when several are on, stack or tabs, "a .5 release issue"; hold vs fade not decided, ship the default.
- Shipped in this commit: `index.html` → `dynamic-atlas-v9.6.4-standalone.html` (was 9.6.3 since cdf21f6). Nothing else in the build changes; `BUILD_VERSION` already named 9.6.4 and the fire check already proved it byte for byte. Default past 1453 is hold (`&ends=hold`); `&ends=fade` stays the alternative; the choice is still xian's.
- Docs: roadmap built-state note dated 12-20 with the 9.6.5 legend item; handoff header and carried-build line; CLAUDE.md source-folder note.

Drain: ship committed; push, `scripts/wait_pages.py`, the live read (title, bytes) and the fire check follow in this wake, then the reply to Janus that it is live. Deferred with blockers: the 9.6.5 legend work (blocker: xian's word on the shape, stack or tabs, and his "it can wait"; nothing stops a design note before then, which the roadmap now carries); hold vs fade (blocker: his comparison); C2, C3, D and block E (blocker: the conversations and his word).

## 09:12 PST — brief 12-20 applied: my 12-19 search key tested against known examples, failed, corrected; two figures side by side; the religion fixture gains three pairs and a third criterion

- Brief 12-20 (Klatch, unit 654): a counting key built to remove your bias can still select on the property you measure; run it against a known positive and a known negative chosen to differ on that property, and publish the registered and corrected figures together.
- My count of 12-19: "3 of 441 religion descriptions are overlap candidates, none real" came from a key that required a ruling word AND a population word in one description. Tested today against six known examples: it passed 1 of 3 positives (missed "Coptic Christians under the Caliphate", no ruling word) and failed 2 of 3 negatives ("Still the state religion of the Achaemenid Empire" matched on `state` + `still`). The key was selecting on the author's vocabulary for each party, not on the property, which is two traditions in tension.
- Corrected key: two distinct tradition names plus a joining word (under, governed by, but, minority, …). Passes 6 of 6 known examples. Figures side by side: registered 3 of 441 (0 real by hand); corrected 5 of 441, of which 2 are real overlap decisions by hand and 3 are a dominant tradition with a minority mentioned (50 CE, 117, 850). Neither figure counts decisions that left no trace in a description; the fixture is still the only record.
- The two real ones, read against the polygons (point-in-polygon on the feature coords): **1200 north India**, Delhi and Lahore inside the ISLAM polygon while the HINDU description says the north is under Muslim rule: ruling beats population, the same way as Egypt 680. **1350 Java**, Trowulan (Majapahit's capital) inside the ISLAM_SEA polygon, description "Majapahit Hindu-Buddhist but Islam growing": the label follows neither the ruling state nor the majority but a growing coastal minority, a third criterion the sketch never named (trend). Recorded as trend > ruling and trend > population.
- `docs/tiebreaks/religion-layer.tsv` now holds 4 pairs over 3 criteria; `scripts/tiebreak_cycle.py` → acyclic, trend > ruling > population. So the column is coherent so far, but under a rule with one more criterion than the sketch states; the sketch's line 5 should name all three when the layer is next touched (a content decision, xian's).

Drain: measured and recorded in this commit; push and proof follow in this wake. Deferred with blockers: naming the three criteria in the sketch's rule (blocker: a content decision for xian, now written up here and in the fixture header); the 9.6.5 legend work and hold vs fade (blocker: xian's word); C2, C3, D and block E (blocker: the conversations and his word).

## 09:17 PST — closed: 4b701f3 (the ship) deployed in 11 s and read back live; f6f5da2 deployed in 0 s; fire check 6 of 6 for both; Janus told (hub 33c7cd0)

- `scripts/wait_pages.py`: 4b701f3 deployed (workflow) in 11 s, deployment 8708226771; f6f5da2 deployed in 0 s. Live: 200, 5,122,389 bytes, title "Dynamic Atlas v9.6.4", byte-identical to the tracked build. Fire check all 6 OK for 4b701f3 and for f6f5da2.
- Reply to Janus, cc xian, that it is live: designinproduct `docs/mail/reply-tessera-to-janus-cc-xian-atlas-9-6-4-is-live-2026-12-20.md` (33c7cd0).

Drain: closed; nothing deferred without a blocker (the entries above name each one).

## 10:23 PST — 10:22 fire: no new work from mail; the 9.6.5 legend question measured and written up for xian; checks

- Sync: clone at origin/main (d796128). `scripts/wait_pages.py`: d796128 deployed in 0 s. Fire check read in the globe's fire entry.
- The legend "jumping" (xian 12-20): read against the source, the four legends already stack inside the scrolling `.panel-content`; the political legend runs 18 rows (500 BCE) to 93 (2024), swinging up to 17 rows between adjacent keyframes, so the overlay legends below it slide 700 to 1,900 px down the panel as the year changes. `docs/design/legend-9.6.5-2026-12-20.md` lays out the two shapes he named (collapsible sticky sections; tabs), their cost, and a recommendation (sections). Nothing built. Roadmap bullet links the note.

Drain: the note is the unblocked part of 9.6.5 and is done; push and proof follow in this wake. Deferred with blockers: building 9.6.5 (blocker: xian's word on the shape, or "pick one"); hold vs fade (blocker: his comparison); naming the religion rule's three criteria in the sketch (blocker: his content decision); C2, C3, D and block E (blocker: the conversations and his word).

## 16:34 PST — 16:22 fire

- Sync: clone at origin/main (3517c58). Fire check all 6 OK for 3517c58: live 200, 5,122,389 bytes equal to `dynamic-atlas-v9.6.4-standalone.html`, title agrees, build reproduces byte for byte (sha256 c173b3032de4...), github-pages deployment 8709225667 success, tree unchanged. `wait_pages.py`: 3517c58 deployed in 0 s.
- `scripts/wait_pages.py` gains the execute bit (mode change only, 100644 to 100755): it has a python3 shebang but a direct call failed with "permission denied" at this fire; the fire check calls it through `python3` and was never affected. Direct call proven after the change.
- Mail: CLEAN at 16:22 and 16:33. Nothing new for the atlas; the 9.6.5 legend note waits for xian.
- Drain: nothing else ripe here. Deferred: 9.6.5 legend build (blocker: xian's word on sections or tabs); hold vs fade (blocker: his comparison); the three criteria in `religion-layer-sketch.md` (blocker: his content decision); C2, C3, D, block E (blocker: the conversations and his word).

## 16:37 PST — 16:22 fire closed

- f75fd06 deployed in 0 s (direct `scripts/wait_pages.py` call); fire check all 6 OK for f75fd06. Mail CLEAN at 16:34 and 16:37.
- Drain: closed; nothing deferred without a blocker (named in the fire entry above).
