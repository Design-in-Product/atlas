# Tessera log — 2026-12-15 (Dynamic Atlas)

## 10:26 PST — 10:22 fire: brief 12-15 applied, the build proof is one script run by both the fire check and the Pages workflow

Fire check before the change: all 6 OK for 85556b0 (deployment 8553904800 success; preview 9.6.4 proven, index 9.6.3). No mail in `docs/mail/`.

Brief 12-15 (Piper Morgan, issue 2685): when a rule changes how work lands, audit every tool that reads landed work; two mechanisms right alone, wrong together. That is yesterday's deploy failure in one sentence. Audit of readers of the build identity in this repo (`git grep` over BUILD_VERSION, readlink, the standalone name): `scripts/fire_check.sh` block d, the Pages workflow's proof step, `scripts/stage_pages.sh` (gates the index to its own file; correct as is), `build-standalone.sh`, CLAUDE.md, the roadmap (stale line: "GitHub Pages is the legacy build", pre-A3). The two proof copies are now one: `scripts/prove_build.sh SCRATCH_DIR` (version from BUILD_VERSION, else the index target; tracked-file check; scratch build; `cmp`; one line out, exit 0 only when byte-identical). The fire check wraps its one line as OK/NOT OK; the workflow step is one call.

Measured: fire check after the change all 6 OK for 85556b0, the build line unchanged in content ("reproduces dynamic-atlas-v9.6.4-standalone.html byte for byte (5122389 bytes; sha256 c173b3032de4...) (staged: the index still carries dynamic-atlas-v9.6.3-standalone.html)"). Scratch repo with the source, both builds and a symlinked index: tracked and identical, exit 0; BUILD_VERSION 9.9.9, "not a tracked file", exit 1; a line appended to moment.js, "differs ... char 5122364", exit 1; no BUILD_VERSION, fell back to the index target 9.6.3 and reported the 12-14 failure verbatim ("differ: char 5047, line 175"), exit 1; dangling symlink and no BUILD_VERSION, "cannot derive a version", exit 1. A redirect-order leak on the missing-file path (the shell's error printed before the fallback) found by that case and fixed. Roadmap built-state gets a dated 12-15 note; CLAUDE.md and the handoff name the script.

Drain: this commit pushed; `wait_pages.py` on it, then the fire check, in this wake (the workflow runs the new script for the first time on this push). Deferred with blockers: the index to 9.6.4 (blocker: xian's look and "ship"); decision 4 (blocker: his comparison); C2, C3, D (blocker: the conversations); E (blocker: his word).

## 10:34 PST — closed: 1032379 deployed (workflow) in 139 s; the runner's proof step printed the fire check's line; fire check all 6 OK for 1032379

`wait_pages.py`: 1032379 deployed in 139 s (deployment 8576964364). Run 49614952161, step "Prove the source rebuilds the carried build byte for byte": "bash build-standalone.sh 9.6.4 reproduces dynamic-atlas-v9.6.4-standalone.html byte for byte (5122389 bytes; sha256 c173b3032d...)". Fire check after: all 6 OK for 1032379. No mail.

Drain: closed. Deferred with blockers: the index to 9.6.4 (blocker: xian's look and "ship"); decision 4 (blocker: his comparison); C2, C3, D (blocker: the conversations); E (blocker: his word).
