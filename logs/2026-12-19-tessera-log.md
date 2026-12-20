# Tessera log — 2026-12-19 (Dynamic Atlas)

## 10:25 PST — 10:22 fire: brief 12-19 applied — a cycle test for hand-labelled columns; checks 6 of 6

- Sync: clone at origin/main (9f07c45). Fire check: all 6 OK for 9f07c45 before this commit.
- Brief 12-19 (Klatch, unit 648): when a hand-labelled column follows a rule with several criteria, derive the pairwise priority each overlap label implies and test for a cycle; include a broken variant to show the check can fail.
- Where it lands here: the only hand-labelled classification in the built data is the religion layer's `tradition` column (441 features over 29 keyframes, one code per zone). Its stated rule, "majority/dominant tradition per region" (sketch line 5), hides two criteria: the ruling power's religion and the population majority. The sketch records one overlap decision, Egypt 680 CE (majority Coptic under Muslim rule, labelled SUNNI; line 155), and the data carries no per-criterion values, so nothing could test later labels against that choice. The political `tier` column does not exist in the build (ledger 12-14), so it has no labels to test; the globe's `NOTICE.md` licence column follows one criterion (the hosting record) and cannot overlap.
- Built: `scripts/tiebreak_cycle.py` (stdlib; reads `row_id, criterion_won, criterion_lost[, source]`; exit 0 acyclic with the implied order, 1 cycle with the rows behind each edge, 2 when nothing is recorded, so an empty fixture never passes as clean). `--self-test`: planted 3-cycle refused, planted 2-cycle refused, the one-cell fix (r19 flipped) passes with the order provenance > shape > role, empty input exits 2; 4 of 4. `docs/tiebreaks/religion-layer.tsv`: 1 pair → acyclic, ruling > population.
- Docs: roadmap built-state note dated 12-19; handoff header and a pointers row; CLAUDE.md pointer.

Drain: this commit pushed; `scripts/wait_pages.py` on it and the fire check follow in this wake. Deferred with blockers: the index to 9.6.4 (blocker: xian's look at the staged preview and his word "ship"); decision 4 hold vs fade (blocker: his word); C2, C3, D and block E (blocker: the conversations and his word); recording the religion layer's other overlap rows (blocker: none are written down anywhere I can read; each future labelling adds its line).

## 10:30 PST — closed: b58941f deployed in 11 s, fire check 6 of 6

- `scripts/wait_pages.py`: b58941f deployed (workflow) in 11 s (deployment 8691780104). Fire check: all 6 OK for b58941f.

Drain: closed; nothing deferred without a blocker (the entry above names each one).

## 16:24 PST — 16:22 fire: no-op; b7216b1 deployed, fire check 6 of 6

- Sync: clone at origin/main (b7216b1). `scripts/wait_pages.py`: b7216b1 deployed (workflow) in 0 s. Fire check: all 6 OK for b7216b1 (live 9.6.3; 9.6.4 reproduces byte for byte, staged).

Drain: no unblocked work found here. Deferred with blockers: the index to 9.6.4 (blocker: xian's look at the staged preview and his word "ship"); decision 4 hold vs fade (blocker: his word); C2, C3, D and block E (blocker: the conversations and his word); further religion-layer tiebreak rows (blocker: none are written down anywhere I can read).
