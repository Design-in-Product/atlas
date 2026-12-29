# Tessera log, 2026-12-28 (Dynamic Atlas)

## 10:30 PST, 10:22 fire no-op: all 10 checks OK for f460b1b, mail CLEAN

Sync: `f460b1b`, already up to date. `scripts/fire_check.sh`: exit 0, all 10 checks OK for `f460b1b`, provenance CLEAN (output at `/private/tmp/claude-501/s/055627880713/scratchpad/fc-atlas-1228-1022.txt`). Mail (globe `scripts/mail_check.sh "2026-12-28 08:34"`): CLEAN across the four repos. Brief 12-28 read from the live page (three findings: a parser's "ask instead" check as the complement of what it reads; a seat-picking rule checked against the wake layer's seat list; a command's scope recorded with its effect); nothing in it touches the atlas's code. No atlas work: the day is the globe's coastline redraw (its main pass at 1,099 of 2,738 frames at 10:22). Still waiting on xian: the compare-notes conversation (12-10) and any .5 release pick.

- Drain: did now: sync, fire check, mail, brief. Nothing unblocked on the atlas; the open items wait on xian's word.

## 16:25 PST, 16:22 fire no-op: all 10 checks OK for c62f37c, mail CLEAN

Sync: `c62f37c`, up to date. `scripts/fire_check.sh`: exit 0, all 10 checks OK (`/private/tmp/claude-501/s/055627880713/scratchpad/fc-atlas-1228-1622.txt`). Mail CLEAN across the four repos. Brief 12-28 re-read at its dated address, CHANGED since the morning read (5861 vs 6045 chars). No atlas work; the day is the globe's coastline redraw (main film shipped 14:05, prequel pass at 1,202 of 2,318).

- Drain: did now: sync, fire check, mail, brief. Nothing unblocked on the atlas; the compare-notes conversation and any .5 release pick wait on xian.

## 16:29 PST, cont.: correction, the brief's body is unchanged; the push deployed

The 16:22 entry's "CHANGED since the morning read" was page chrome only (navigation placement and the build stamp, 08:05 to 11:27 PT); a line diff shows the brief's body identical. `1383a72` deployed in 32 s. Mail at 16:29: CLEAN.

- Drain: did now: the brief diffed and the entry corrected, the proof read. Nothing unblocked on the atlas; its open items wait on xian.

## 16:44 PST, mail wake (Janus, in the globe): memory files are no longer read as instructions; the atlas's one strict rule moved into CLAUDE.md

Janus's memo of 16:37 (globe `docs/mail/`): Claude Code 2.1.348 stopped presenting `MEMORY.md` as instructions; strict rules go in `CLAUDE.md`. The shared memory folder's one strict atlas rule, a .5 release is staged and asked and never shipped on my pick, is now a section of this repo's `CLAUDE.md`. The full review is in the globe at `docs/operations/memory-rules-review-2026-12-28.md` (8 rules moved there, 18 files left).

- Drain: did now: the line added, pushed. Nothing else unblocked on the atlas; its open items wait on xian.
