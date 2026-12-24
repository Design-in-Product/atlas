# Handoff: Tessera — Dynamic Atlas, current state

**Updated 2026-12-24** (10:22 fire: brief 12-24 applied, the script sweep parses the 12 source files the build reads and names the 30 `.js` files it leaves out and why; 12-23 14:11 mail wake: the asks to xian written one per line in Janus's attention-card shape under "Open"; 12-21 afternoon, xian in chat: **decision 4 settled, fade is the default past 1453** ("I lean toward fade"; "ship it"): `ENDS_MODE` defaults to fade in `moment.js`, the hash carries `&ends=hold` only when hold is chosen, old links follow the default; **v9.6.6 live**, index moved on his word in chat, 7-case `scripts/test_ends_mode.js`. 11:59 mail wake: **v9.6.5 shipped** on xian's "Ship" via Janus (11:45): the index points at the 9.6.5 build; he chose plain "Ship", not a standing "ship on your pick", so each future .5 release is staged and asked. 10:54 mail wake: xian's answer on the 9.6.5 legend is "Tessera picks" (via Janus): built as collapsible sections with sticky headers and entry counts, the political section folding by itself when an overlay is on (`dynamic-atlas-v8/legend-sections.js`, no renderer touched), **staged as v9.6.5** at https://atlas.dinp.xyz/dynamic-atlas-v9.6.5-standalone.html with the index still 9.6.4; 15-case jsdom test `scripts/test_legend_sections.js`; hold stays past 1453 (he did not answer that one). 12-20 09:09 mail wake: **v9.6.4 shipped** on xian's go via Janus: the index points at the 9.6.4 build, hold is the default past 1453, `&ends=fade` the alternative; the legend switching between overlays is the 9.6.5 item (stack or tabs). 12-19 10:22 fire: brief 12-19 applied: `scripts/tiebreak_cycle.py` tests a hand-labelled column's implied tiebreak priorities for a cycle, self-test on a planted cycle 4 of 4; `docs/tiebreaks/religion-layer.tsv` holds the religion layer's one recorded overlap decision, acyclic; roadmap note. 12-15 10:22 fire: the build proof is one script, `scripts/prove_build.sh`, run by the fire check and the Pages workflow, brief 12-15; roadmap built-state note. 12-14: xian's go in chat on C1, B2 and B1: the Series 9 ledger is written (`docs/series-9-ledger-2026-12-14.md`, measured from the keyframe files); the hash moment and the data-ends note, both ways, are built into `dynamic-atlas-v8/moment.js` and staged as **v9.6.4 at its own root URL**, index still on 9.6.3 until he has looked; `BUILD_VERSION` names the build the source produces and the fire check proves that one; the badge now follows the version. 12-10, 09:36 PT: **block A is complete** — A1 proven, A2 and A4 pushed (6c95793), the licence (8dabb4b), A3 the artifact deploy (60adeca), each with the fire check 6 of 6; next steps are revised with xian, his observations on the experience first. Earlier, 09:00 PT, A2 drafted: CLAUDE.md, this handoff, the first log, `scripts/fire_check.sh`, the roadmap's built-state section; all six fire-check lines OK against a9f31da). A1 closed the same morning: no new source split was needed, the existing folder and script reproduce the live file byte for byte. xian released all of block A in chat.

This file is the living state; history lives in `logs/`. Plan and reasoning: `globe:docs/design/atlas-scout-2026-12-05.md`.

## What is built (measured 2026-12-10)

- **Live page:** https://atlas.dinp.xyz/ answers 200 and serves `dynamic-atlas-v9.6.3-standalone.html`, 5,113,902 bytes, `<title>` "Dynamic Atlas v9.6.3: Historical Map Viewer". `index.html` is a symlink to that file in the tree, a real file in the upload. GitHub Pages is the Actions artifact deploy since 2026-12-10 (A3); each push registers a github-pages deployment for its sha.
- **Source:** `dynamic-atlas-v8/` (the name is stale; it is the v9.6.3 source) plus `bash build-standalone.sh 9.6.3` emits a file `cmp` finds identical to the tracked v9.6.3 (sha256 `030aa8a7dfe9bde7cf0b25f74ff57c892a6602d9de116ea3740ece07be65b046` on both). Hinge: `keyframes.js` is one 2.55 MB line with no trailing newline; the script's `echo ""` after it supplies the only newline there. Five regional `*-entities.js` files and `analysis.txt` in the folder are stale merge inputs the build does not read.
- **Data:** political 52 keyframes, 500 BCE to 2024; religion 29, trade routes 30, language 29, all 500 BCE to 1453 (read from the `year:` fields in each keyframe file). Past 1453 the overlays hold their 1453 map under moving borders, and the page does not say so (scout § 2, visitor-meets item 1).
- **Version strings:** the title says v9.6.3; the body badge (`title-version` in `index.html`) says v9.7.0. `dynamic-atlas-v10.0.0-standalone.html` is `dynamic-atlas-v9.6.1-standalone.html` with its two "9.7.0" strings changed to "10.0.0" (diff: those two lines only); it is older content than v9.6.3 and the number is retired. Note: the v9.6.1 file itself carries "v9.7.0" in its title and badge.
- **Duplicates:** `dynamic/` is `dynamic-atlas-v6/` file for file (`diff -rq` clean). 38 historical builds and `atlas-med-review.xlsx` ride every legacy deploy.
- **Repo:** `Design-in-Product/atlas`. A2 and A4 landed as 6c95793 (fire check 6 of 6 OK for it, legacy build 09:05 PT); LICENSE and NOTICE.md the same morning.

## In flight: block A (footing)

| item | state |
|---|---|
| A1 source split, byte-for-byte build | **done 2026-12-10**: not needed; existing folder + script reproduce the live file |
| A2 CLAUDE.md, handoff, log, fire check, drain rule | **drafted 2026-12-10**, this commit; the fire check ran once, 6 of 6 OK |
| A3 Pages to the Actions artifact deploy with an exclude list; index symlink replaced | **done 2026-12-10** (60adeca, pushed 09:33 PT, `build_type` switched by API first): first deploy 86 s; live page byte-identical to the tracked build; http apex and github.io both 301 to the https apex; old builds still 200, the excluded source paths 404; fire check 6 of 6 in workflow mode. The symlink stays in the tree and is materialised by the stage. Exclusions kept to what no visitor opens (source folders, `dynamic/`, the spreadsheet); the 38 builds stay until block E |
| A4 roadmap brought to the built state | **drafted 2026-12-10**: one section at the top of `dynamic-atlas-roadmap.md`; nothing below it rewritten |
| LICENSE (Apache-2.0) + NOTICE (Cliopatria CC BY 4.0) | **done 2026-12-10** on xian's word ("license too", 09:19 PT): `LICENSE` is the Apache-2.0 text fetched from apache.org; `NOTICE.md` names Cliopatria (CC BY 4.0, read from the Zenodo record that morning), Natural Earth, the tile services and Leaflet |

## Decided, and by whom

- **2026-12-05, xian via Janus:** licence Apache-2.0 for the code, with a NOTICE that the polygons derive from Cliopatria (CC BY 4.0, read from the Zenodo record).
- **2026-12-05, xian:** Tessera takes the atlas as a second repo, scout first; nothing changes until we compare notes.
- **2026-12-10, xian in chat:** "the Atlas plan looks good; the early parts can proceed; the experience and the architecture and technical design need further discussion." Then: "yes all of (A) can proceed and let's revise next steps once those are done." "Yes to linkable moments. Globe should get them too fwiw" (B2 on both; Explore got its hash the same day). "Honest data first" but the whole modelling and animating paradigm is up for review. The architecture gets its own conversation. He has his own observations on the experience to bring.
- **Tessera, 2026-12-10 (superseded 12-20 and 12-21: v9.6.6 is the carried build since xian's "ship it" of 12-21 afternoon; 9.6.5 that morning, 9.6.4 on 12-20):** v9.6.3 was the carried build; v10.0.0 is retired as a number (it is older content). This is the scout's decision 2 read with the measurement above; xian can overrule it with what v10 meant.

## Open

- **Next steps after A:** xian's go 2026-12-14 on C1 (done: the ledger), B2 and B1 (built, staged as v9.6.4: `https://atlas.dinp.xyz/dynamic-atlas-v9.6.4-standalone.html#t=1600CE&layers=political,religion`, add `&ends=fade` for the other way). The index moves to 9.6.4 on his word ("ship"). C2, C3 and D wait for the experience and architecture conversations (scout § 5 agenda).
- **The experience, the paradigm, the architecture:** three conversations, his scheduling. Nothing autonomous there.
- **Block E (rewrites and deletions):** the 1.3 GB history, the 38 builds, the weather sketch sharing the repo, the `dynamic/` duplicate. His word.
- **Overlays past 1453 (scout decision 4): settled 2026-12-21, fade.** xian compared both on screen and chose fade ("honest data first": a 1453 map under 1600 borders reads as current); the default since v9.6.6, `&ends=hold` in the hash keeps the other way. Before: both ways staged in v9.6.4 (`&ends=hold`, then the default, or `&ends=fade`, gone by 1555); his 12-14 words: hold for now, until the data-set extension question is settled.
- **Mail routing:** the atlas has no `docs/mail/`; mail about it goes through the globe's inbox. A dispatch routing row before anything changes.
- **Version strings:** fixed in the source 12-14 (`__VERSION__` placeholder, the build writes it); v9.6.4 says 9.6.4 in title and badge. The live 9.6.3 file keeps its v9.7.0 badge until the index moves.

### Asks to xian, one per line (card shape, 2026-12-23)

Written to Janus's attention-cards convention (`designinproduct/docs/conventions/attention-cards.md`, 12-23): one ask, the smallest answer, the effort in the spec's four words (`click`, `minutes`, `sitting` = 10 to 30 min, `writing`), the link where the action happens. The globe handoff carries the cross-project list; these are the atlas's own.

| since | ask (essence) | smallest answer | effort | where | why now |
|---|---|---|---|---|---|
| 12-10 | Schedule the compare-notes conversation (experience, paradigm, architecture; 45 min, on a computer) | a time | sitting | [the scout report § 5 and § 6, in the globe repo](https://github.com/Design-in-Product/globe/blob/main/docs/design/atlas-scout-2026-12-05.md) | blocking: C2, C3 and D wait on it |
| 12-10 | Rule on block E: the 1.3 GB history, the 38 builds, the weather sketch, the `dynamic/` duplicate (rewrites and deletions) | discuss, then his word per item | sitting | [this handoff, "Open"](https://github.com/Design-in-Product/atlas/blob/main/docs/handoff-tessera-2026-12-10.md) | calm; nothing is rewritten or deleted before his word |
| 12-20 | Name the religion rule's criteria in the sketch's stated rule: the labels imply trend, then the ruling power's religion, then the population majority | write: the rule in one sentence, or "as implied" | minutes | [the tiebreak record](https://github.com/Design-in-Product/atlas/blob/main/docs/tiebreaks/religion-layer.tsv) and the roadmap note under "Finer Layer Detail" | calm; the column is acyclic as labelled, the rule is unstated in the data |

## Pointers (files that must exist)

| file | what |
|---|---|
| `CLAUDE.md` | the agent file: session start, rules, paths, publishing, duty cycle |
| `docs/handoff-tessera-2026-12-10.md` | this file |
| `logs/2026-12-10-tessera-log.md` | the first atlas log; one entry per fire or wake from here on |
| `scripts/fire_check.sh` | the per-fire health check, nine checks (a to f, h, i, j; 12-24 the sweep's population adds the source files `build-standalone.sh` reads, its own listing: 20 files, and the line names the 30 tracked `.js` files left out with the reason, 5 stale merge inputs in the source folder and 25 in retired folders, kept until block E; 12-23 added the syntax sweep over every script with a planted-error control and the plain-node ends-mode test), exit 0 only when all OK. **Outside its program by design** (brief 12-23): `scripts/test_legend_sections.js` needs jsdom, which lives outside the tree, so it is run by hand at each legend change; `scripts/tiebreak_cycle.py` is an analysis tool over `docs/tiebreaks/`, run by hand. Both are parsed by the sweep each fire. |
| `.github/workflows/pages.yml`, `.pages-exclude`, `scripts/stage_pages.sh`, `scripts/wait_pages.py` (since 12-21 the globe's file with `REPO` swapped, checked each fire by the fire check's twin line; the 12-10 copy lacked the superseded-deployment rule and read a superseded commit as NOT OK) | the deploy (A3), its exclusion list, the stage, the proof |
| `dynamic-atlas-roadmap.md` | the roadmap, with "Built state (2026-12-10, measured)" at the top |
| `build-standalone.sh`, `BUILD_VERSION`, `scripts/prove_build.sh`, `dynamic-atlas-v8/`, `dynamic-atlas-v8/moment.js` | the build, the version it produces, the one byte-for-byte proof both the fire check and the workflow run (12-15), its source, and the 12-14 file (hash moment, data-ends note) |
| `scripts/tiebreak_cycle.py`, `docs/tiebreaks/religion-layer.tsv` | the cycle test for a hand-labelled column (brief 12-19): one line per overlap row, `row_id, criterion_won, criterion_lost, source`; exit 0 acyclic with the implied order, 1 cycle with the rows behind each edge, 2 nothing recorded; `--self-test` plants a cycle. The religion layer's fixture has 1 pair (ruling > population, sketch line 155). |
| `dynamic-atlas-v9.6.4-standalone.html` | the live build 12-20 to 12-21, kept |
| `dynamic-atlas-v9.6.5-standalone.html`, `dynamic-atlas-v8/legend-sections.js`, `scripts/test_legend_sections.js` | the 12-21 morning build (legend sections), kept; the sections' source and its test (jsdom, not in the tree) |
| `dynamic-atlas-v9.6.6-standalone.html`, `scripts/test_ends_mode.js` | the live build since 12-21 afternoon (the index points at it): legend sections plus fade as the default past 1453; the ends-mode test (plain node) |
| `docs/series-9-ledger-2026-12-14.md` | C1: the Series 9 phases against the build, measured |
| `dynamic-atlas-v9.6.3-standalone.html`, `index.html` | the served build and the symlink to it |
| `CNAME` | atlas.dinp.xyz |
| `globe:docs/design/atlas-scout-2026-12-05.md` | the scout report and plan (in the globe repo) |
| `globe:scripts/wait_pages.py`, `globe:.github/workflows/pages.yml` | the patterns A3 adapted |
