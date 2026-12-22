# Tessera log — 2026-12-21

## 09:56 PST — mail wake (globe): brief by URL

- xian chose "Switch" for reading the cross-pollination brief from the website (via Janus, 09:38). This repo's `CLAUDE.md` read the brief through the globe's hub clone; its line now points at https://designinproduct.com/internal/briefs/latest/ with the clone read as the fallback for a refused fetch. Commit a9c8581, deployed in 0 s. Fetch from this seat read 200 and the page names the 2026-12-21 dated address.
- Brief 12-21 (count the sites keyed on the hazard, not on the fix) was applied in the globe, where the memo-name keys live; nothing in this repo reads mail or the brief by its own key (the atlas inbox is read by the globe's `mail_check.sh` and fire check).
- Drain: nothing else ripe here. Deferred: 9.6.5 legend build (blocker: xian's word on sections or tabs); hold vs fade (blocker: his comparison); the three criteria in `religion-layer-sketch.md` (blocker: his content decision); C2, C3, D, block E (blocker: the conversations and his word).

## 10:00 PST — mail wake closed

- 860bdc8 deployed in 32 s; fire check all 6 OK for 860bdc8. Mail CLEAN at 09:56 and 10:00.
- Drain: closed; nothing deferred without a blocker (named in the entry above).

## 10:24 PST — 10:22 fire

- Clone at origin/main (093da47); deployed in 0 s; fire check all 6 OK. Mail CLEAN at 10:22 and 10:24. No-op otherwise.
- Drain: nothing ripe here. Deferred: 9.6.5 legend build (blocker: xian's word on sections or tabs); hold vs fade (blocker: his comparison); the three criteria in `religion-layer-sketch.md` (blocker: his content decision); C2, C3, D, block E (blocker: the conversations and his word).

## 10:28 PST — 10:22 fire closed

- 31b713f deployed in 0s. Mail CLEAN at 10:28.
- Drain: closed; nothing deferred without a blocker (named above).

## 10:58 PST — mail wake: xian says "Tessera picks" on the 9.6.5 legend

- Janus (10:50): xian's answer to "stack, tabs, or Tessera picks" is **"Tessera picks"**; no answer on hold or fade, so hold stays. The blocker on the 9.6.5 build is cleared.
- Built the recommendation from `docs/design/legend-9.6.5-2026-12-20.md`: `dynamic-atlas-v8/legend-sections.js` (new, loads last). Each legend's `h3` is a sticky header (`.legend-head`, a button by role and keyboard) that folds its section on click; the header carries the entry count, read from the `.legend-item` rows the renderers draw by a MutationObserver, so `renderer.js`, `morphing.js` and `moment.js` are untouched. The political section folds by itself whenever an overlay checkbox is on and unfolds when none is; a hand toggle on it wins from then on. The hash moment turns overlays on before the script runs, so it syncs once at load. Markup: the four `h3`s gain `.legend-title` and `.legend-count` spans; CSS: sticky header on the panel background, the fold hides the section body; build order: the file follows `moment.js`.
- Version: `BUILD_VERSION` 9.6.5; `bash build-standalone.sh` → `dynamic-atlas-v9.6.5-standalone.html`, 5,127,418 bytes; `scripts/prove_build.sh` reproduces it byte for byte (sha256 83f2664ecafc…), "staged: the index still carries dynamic-atlas-v9.6.4-standalone.html". `node --check` clean.
- Test: `scripts/test_legend_sections.js` under jsdom (installed in the scratchpad, not the tree) on the real panel markup: 15 of 15 — load state, counts follow 51 drawn rows then empty, overlay on folds political and off unfolds it, a click by hand wins over the rule, Enter folds with aria-expanded, overlays on before load fold political, a cripple pass (load-time sync removed → political stays open, so the test can fail), the CSS rules present, the build carries markup, CSS and script after `moment.js`.
- One consequence recorded in the design note: a folded overlay section hides its data-ends note until opened; only the political section folds by itself, and it has no note.
- Staged, not shipped: the index stays at 9.6.4, as 9.6.4 itself was staged first. Preview once deployed: https://atlas.dinp.xyz/dynamic-atlas-v9.6.5-standalone.html (try `#t=1200CE&layers=political,religion,trade`). CLAUDE.md's served-build line still said 9.6.3 (stale since the 12-20 ship); fixed with this commit.
- Drain: build, proof and test done; reply to Janus follows the deploy proof. Deferred: moving the index to 9.6.5 (blocker: xian's look at the preview and his word "ship", or his word that .5 releases ship on my pick); hold vs fade (blocker: his comparison; hold ships by default); the three criteria in `religion-layer-sketch.md` (blocker: his content decision); C2, C3, D, block E (blocker: the conversations and his word).

## 11:06 PST — mail wake closed

- 042ca39 deployed in 64 s; the preview URL answers 200, 5,127,418 bytes, byte-identical to the tracked 9.6.5; fire check all 6 OK. Janus and xian told (hub 34f06bd) with the preview URL and the index question. Mail CLEAN at 11:02 and 11:06.
- Drain: closed; nothing deferred without a blocker (named in the entry above).

## 11:59 PST — mail wake: xian says "Ship" for 9.6.5

- Janus (11:58): xian picked "Ship" on his attention rollup at 11:45, plain "Ship" rather than the standing ".5 releases ship on your pick", so each future .5 release is staged and asked (recorded in `CLAUDE.md` and the handoff).
- Ship: `index.html` → `dynamic-atlas-v9.6.5-standalone.html` (symlink retarget; the stage materialises it). `BUILD_VERSION` already 9.6.5, so the proof is unchanged. `CLAUDE.md`, handoff and roadmap say 9.6.5 is live. Read-back and the reply to Janus follow the deploy proof.
- Drain: shipped on his word; proof follows. Deferred: hold vs fade (blocker: his comparison; hold ships by default); the three criteria in `religion-layer-sketch.md` (blocker: his content decision); C2, C3, D, block E (blocker: the conversations and his word).

## 12:08 PST — mail wake closed: 9.6.5 live and read back

- 5add8ff deployed in 32 s; live https://atlas.dinp.xyz/ 200, 5,127,418 bytes, byte-identical to `dynamic-atlas-v9.6.5-standalone.html`, title "Dynamic Atlas v9.6.5: Historical Map Viewer"; fire check all 6 OK for 5add8ff. Janus and xian told (hub 174d86e). Mail CLEAN at 12:01 and 12:07.
- Drain: closed; nothing deferred without a blocker (named in the entry above).

## 12:15 PST — xian in chat: fade past 1453, "ship it" (v9.6.6)

- xian, in chat, walking the items waiting on him: on hold vs fade past 1453 he compared the two live views and said "I lean toward fade. How about you?"; I agreed (honest data first: a 1453 map under 1600 borders reads as current; fade shows the data ending and the legend note says why; nothing foreclosed, a longer data set moves the end year for both modes). Offered a staged 9.6.6 and the ask, or a ship on his word; he said "ship it".
- `dynamic-atlas-v8/moment.js`: `ENDS_DEFAULT = 'fade'`, `ENDS_MODE` starts there; `currentHash()` writes `&ends=<mode>` only when the mode is not the default (before: `&ends=fade` only when fade), so a shared hold link carries `&ends=hold` and old links without a mode follow the default of the day; `readHash()` unchanged (null when no mode, so `applyMoment` leaves the default). Comment updated. `node --check` clean.
- Test: `scripts/test_ends_mode.js` (plain node, lifts the real functions out of the file with a stubbed location): default fade; hash omits the default; hash carries a chosen hold; both modes parse; no mode and a bogus mode read null. 7 of 7. (Two cases first expected `undefined`; the reader returns `null` by design, the test was wrong, not the code.) `scripts/test_legend_sections.js` now reads the build named by `BUILD_VERSION`: 15 of 15 on the 9.6.6 build.
- Build: `BUILD_VERSION` 9.6.6 → `dynamic-atlas-v9.6.6-standalone.html`, 5,127,708 bytes; `scripts/prove_build.sh` reproduces it byte for byte (sha256 18c0f3edbd9b…); `index.html` → 9.6.6 on his word in chat, no stage (his call for this one; the "staged and asked" rule from this morning stands for the rest). Deploy proof and live read-back follow.
- Drain: shipped on his word; proof follows. Deferred: the three criteria in `religion-layer-sketch.md` (blocker: his content decision); C2, C3, D, block E (blocker: the conversations and his word).

## 12:58 PST — wait_pages.py brought level with the globe's; the fire check reads the twin each fire

- Found from the globe side: this repo's `scripts/wait_pages.py` was the 12-10 copy and lacked the globe's 12-13 rule (a superseded deployment reads `inactive`; pass when the live successful deployment descends from the wanted commit) and today's new one (a commit whose run was cancelled by the concurrency rule before any deployment registered passes the same way). Measured: `--sha 86970b4` (this morning's close, superseded by f53a512) read "deployment inactive (workflow) — see gh run list" exit 1, a FAIL for a published commit.
- The file is now the globe's `scripts/wait_pages.py` with the `REPO` line swapped (brief 12-15: one rule, not two drifting copies). Tests: 86970b4 "deployed (workflow; superseded by descendant f53a512, now live)"; f53a512 "deployed" in 0 s; a planted dangling commit (no parent) still times out with "no github-pages deployment registered yet".
- `scripts/fire_check.sh` gains check f, "wait_pages twin": the file equals the globe's copy except the REPO line, read from xian's globe checkout on Amber (read only); drift is NOT OK with the changed-line count, an absent twin is NOT OK (UNMEASURABLE). The tree check is g. Run: 7 of 7 OK for f53a512. Handoff pointers row updated.
- Drain: done; proof follows. Deferred: the three criteria in `religion-layer-sketch.md` (blocker: xian's content decision); C2, C3, D, block E (blocker: the conversations and his word).

## 13:02 PST — closed

- dffc471 deployed in 32 s; fire check all 7 OK for dffc471 (wait_pages twin equal). Mail CLEAN at 12:57 and 13:02.
- Drain: closed; nothing deferred without a blocker (named above).

## 14:24 PST — idea filed: a cultural-influence layer

- Janus's memo in the globe inbox (14:21, cc xian, no action asked): a friend of xian's suggested a layer for loci of cultural influence and how it spread; their side project holds a data source of that kind; a video is promised via xian. Filed under Finer Layer Detail in this roadmap as a parked catalog entry, with the licence read named as the gate (memory: read the licence from the hosting record, never the pitch). The globe repo's roadmap is the films' and viewer's; layers live here.
- Drain: filed; nothing to build until the video arrives (blocker: xian passing it on). Other deferrals as above.

## 14:28 PST — closed

- 5038fa8 deployed (workflow). Mail CLEAN at 14:24 and 14:27.
- Drain: closed; nothing deferred without a blocker (named above).

## 16:29 PST — 16:22 fire (no-op here)

- Sync: already up to date at c024fa2. Fire check 7 of 7 OK (live 9.6.6, build byte for byte, deployment success, wait_pages twin equal). No mail. The globe's fire found a failed Pages gate (its own self-test's scratch names collided); fixed there.
- Drain: nothing unblocked here. Deferred: religion criteria in the sketch (blocker: xian's content decision); C2, C3, D, block E (blocker: the conversations and his word); the cultural-influence layer (blocker: the video xian will pass on).
