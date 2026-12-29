# Dynamic Atlas — CLAUDE.md

The Dynamic Atlas (https://atlas.dinp.xyz/) is an interactive animated historical atlas: political entities, religion, trade routes and languages as hand-shaped and GIS-clipped polygons over a Leaflet map, 500 BCE to 2024, with a timeline slider and keyframe morphing. One standalone HTML file is the product; a multi-file source folder and a one-line build script produce it. The polygons derive from Cliopatria (Seshat Global History Databank, CC BY 4.0); the code is Apache-2.0 (`LICENSE`, decided 2026-12-05, landed 2026-12-10) and the data keeps Cliopatria's CC BY 4.0 (`NOTICE.md`).

**Agent:** Tessera — resident agent since xian's yes on 2026-12-05 (scout first; the plan is `globe:docs/design/atlas-scout-2026-12-05.md`). Tessera is also the resident agent of the Tectonic Globe (`Design-in-Product/globe`), and this repo shares that duty cycle.

**Repo:** `Design-in-Product/atlas` (default branch `main`). Tessera works from its own clone `~/globe-mail/atlas`, never from `~/Development/atlas` (a sibling seat's live checkout).

## Session Start

1. `git pull` on main **before anything else**. Push as work lands: the hub's scan reads `origin/main`, so unpushed work is invisible to the constellation.
2. Read the cross-pollination brief at https://designinproduct.com/internal/briefs/latest/ (always the newest; it names the permanent dated address `https://designinproduct.com/internal/briefs/YYYY-MM-DD-brief/`; xian's "Switch", 2026-12-21). If the fetch is refused, say so and read the hub source through the globe's clone: `git -C ~/globe-mail/designinproduct fetch -q origin && git -C ~/globe-mail/designinproduct show origin/main:src/internal/briefs/<date>-brief.md`. The atlas has no brief pointer of its own.
3. **Mail lives in the globe repo.** This repo has no mail routing yet: memos to Tessera about the atlas land in `globe:docs/mail/`, and every outbound memo carries `reply-to: globe:docs/mail/`. Deliver with the globe's `scripts/send_mail.sh <repo> <memo>` (it stamps `date: now` from the Pacific clock and derives the trailers; never type a time). When the atlas gets its own `docs/mail/`, this line changes and the dispatch routing table gets a row first.
4. **Outside people's details stay out of this public repo** (xian's rule, 2026-10-12, `designinproduct/docs/conventions/people-details-stay-private.md`): no outside person's name, address, employer or words in file contents, filenames, commit messages or logs here; use a role label. An outside person is anyone who is not xian and not one of his agents; dataset authors cited as such are public figures in their public role. When the detail matters, the full memo goes in a private repo and a name-free pointer comes here. Old mentions are reported and fixed forward, never rewritten out of history without xian.
5. **Drain** (xian's rule, 2026-10-08, `designinproduct/docs/conventions/duty-cycle-drain.md`): the fire is a wake, not a time-box. After the checklist, do every unblocked item now, re-check mail, and idle only after two consecutive clean checks. Never put a deadline on unblocked work; defer only with a named blocker. Every log entry ends in a `**Drain:**` line.
6. **Scratch files go in the session scratchpad** the system prompt names, at its full absolute path, never `/tmp`: a Read outside the working directories raises a permission prompt an unattended fire cannot answer. The fire check takes `FIRE_CHECK_SCRATCH=<scratchpad path>` for the same reason.
7. **Nothing changes what the atlas is without xian.** Block A (footing) is released; the experience, the modelling and animating paradigm ("honest data first", the rest up for review) and the architecture each get their own conversation with him (2026-12-10).

## Key Paths

- `dynamic-atlas-v8/` — **the source of the live build.** The folder name is stale: it holds the v9.6.6 source (the live build since 2026-12-21 afternoon; 9.6.5 that morning, 9.6.4 from 12-20, 9.6.3 before) (`keyframes.js`, `transitions.js`, `religion-keyframes.js`, `trade-route-keyframes.js`, `language-keyframes.js`, `main.js`, `renderer.js`, `morphing.js`, `timeline.js`, `controls.js`, `moment.js`, `legend-sections.js` (the hash moment and the data-ends note, 2026-12-14), `styles.css`, `index.html`). The five `*-entities.js` files and `analysis.txt` there are stale merge inputs the build does not read.
- `build-standalone.sh` — `bash build-standalone.sh` (version from `BUILD_VERSION`, or an argument) concatenates the folder into `dynamic-atlas-v<version>-standalone.html`; `scripts/prove_build.sh` is the one rule that the source reproduces the `BUILD_VERSION` build byte for byte, run by the fire check each fire and by the Pages workflow before each deploy (one script since 2026-12-15; two copies before, and the runner's stale copy failed the 12-14 deploy). The version writes the `<title>` and the body badge (`__VERSION__` in `index.html`). `BUILD_VERSION` may run ahead of `index.html` while a build is staged as a preview at its own root URL (since 2026-12-14: 9.6.4 staged, index on 9.6.3); the live-page check holds the index to its own tracked file.
- `dynamic-atlas-v9.6.6-standalone.html` — the build the site serves (5,127,708 bytes; legend sections, fade past 1453 as the default). 9.6.6 shipped on xian's "ship it" in chat without a stage, his call for that one; the rule below still stands for the rest. Each .5 release is staged at its own URL first and the index moves on xian's word (he chose plain "Ship" for 9.6.5, not a standing "ship on your pick", 2026-12-21). `index.html` is a symlink to it in the tree; the stage materialises it as a real file in the upload (A3).
- `dynamic-atlas-v*.html`, `dynamic-atlas-v*/`, `dynamic/` — 38 earlier builds and three earlier source folders (`dynamic/` duplicates `dynamic-atlas-v6/`). History, kept until xian's word on block E; not inputs. `dynamic-atlas-v10.0.0-standalone.html` is older content than v9.6.3 (v9.6.1 with its version strings changed) and is retired as a number.
- `dynamic-atlas-roadmap.md` — the roadmap; its first section is the measured built state (A4). `series-9-scope.md`, `language-layer-plan.md`, `religion-layer-sketch.md`, `ui-refactor-plan.md` — xian's design notes.
- `docs/handoff-tessera-<date>.md` — the living handoff (current: `docs/handoff-tessera-2026-12-10.md`).
- `logs/YYYY-MM-DD-tessera-log.md` — one entry per fire or wake, `## HH:MM PT — title`, each ending in a `**Drain:**` line. The project's history lives here from 2026-12-10 on, not in the roadmap.
- `scripts/stage_pages.sh`, `.pages-exclude`, `scripts/wait_pages.py` — the upload, its exclusion list, the deploy proof (A3).
- `scripts/fire_check.sh` — the per-fire health check: origin/main equals HEAD; the live page answers 200 with the tracked file's byte count and `<title>`; the source rebuilds the tracked file byte for byte; Pages reports built or deployed for HEAD; the tree is unchanged by the checks. Exit 0 only when all pass.
- `scripts/tiebreak_cycle.py` — before publishing a change to a hand-labelled column (the religion layer's `tradition`, a future `tier`), record each overlap row's implied priority in `docs/tiebreaks/<column>.tsv` and run the script on it: a cycle means no single rule reproduces the column (brief 12-19). `--self-test` proves it can say no.
- `CNAME` — `atlas.dinp.xyz`.

## Publishing

GitHub Pages as the **Actions artifact deploy** since 2026-12-10 (A3; `build_type: workflow`, `.github/workflows/pages.yml`): the tracked files minus `.pages-exclude` are staged by `scripts/stage_pages.sh` with `index.html` materialised from its symlink and gated byte for byte against the carried build, the runner proves the source rebuilds that build (`scripts/prove_build.sh`), and each push registers a github-pages deployment for its sha. `scripts/wait_pages.py --sha <sha>` blocks until that deployment succeeds (the proof each fire quotes); `scripts/fire_check.sh` reads the build type and asks the right API. The 38 historical builds still ship (old links answer; dropping them is block E); the source folders, their duplicate and the review spreadsheet do not. Revert is one API call (in the workflow's header comment); the site keeps serving the last deployment meanwhile.

## Duty Cycle

Shared with the globe: the LaunchAgent `com.xian.tessera-cycle` fires 10:22 and 16:22 PT plus mail wakes. Each fire runs the globe's checklist, then this repo's: pull, `bash scripts/fire_check.sh`, drain, log here, push. Mail is checked in the globe's inbox (above).

---

*Written 2026-12-10 (scout report A2) by Tessera. xian owns the mandate; Tessera owns the footing, the log and the handoff.*

## Strict rule (moved out of memory 2026-12-28; Claude Code 2.1.348 no longer reads memory as instructions)

- **A .5 release is staged and asked, never shipped on Tessera's pick** (xian's goes on 2026-12-10, 12-14, 12-20, 12-21 each answered a stage; 9.6.6 shipped on his "ship it" in chat). A relayed yes can repeat an earlier go; what still waits for his word is listed in `docs/handoff-tessera-2026-12-10.md`.
