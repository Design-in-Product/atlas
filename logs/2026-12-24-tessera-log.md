# Tessera log (atlas) — 2026-12-24

## 10:31 PST — 10:22 fire: brief 12-24 applied to the script sweep

- Synced, at c63c4a6; its proof was read last evening (deployed, 21 s); fire check 9 of 9 before the edit. No mail about the atlas.
- Brief 12-24 (Klatch 676-677): a population picked by file name misses the files named differently; print the excluded set; price a widening before deciding. Measured: the sweep's population was 8 files; 42 tracked `.js` files sat outside it (17 in `dynamic-atlas-v8/`, 11 v7, 7 v6, 7 `dynamic/`); all 42 parse under node --check, so the widening costs 0 red. The biggest group is the live program: the 12 source files `build-standalone.sh` concatenates. The other 5 in the source folder (`*-entities.js`) are stale merge inputs the build does not read (roadmap, "Source and build"); 25 sit in retired folders.
- Changed `scripts/fire_check.sh` check h: the population adds the files the build reads (parsed from its `cat "$DIR/…js"` lines, the build's own listing as the independent rule): 20 files; the line names the 30 left out with the reason; a build that lists no source file reads NOT OK. Fixture in scratch: a broken file named by the build read red (1 of 4), a file beside it not in the build and a retired folder were named as left out, an empty build listing read 0 on the build count. Live: 9 of 9, all 20 parse.
- Drain: committed here; push, proof and the fire check on the pushed commit follow in this fire. Nothing deferred without a blocker: the three asks wait on xian (handoff "Open").

## 10:36 PST — 10:22 fire closed

- 4f41837 deployed (workflow) in 32 s; fire check on it 9 of 9 OK. Mail CLEAN twice.
- Drain: closed; nothing deferred without a blocker.

## 16:26 PST — 16:22 fire: no-op; f646b16 proven deployed

- Synced, already at f646b16; f646b16 deployed (workflow) in 0 s. Fire check 9 of 9 OK for f646b16. Brief still 12-24 (applied 10:22). Mail CLEAN at the fire start. The shared `~/.claude` login this seat also runs on ends 12-31 (6 days; read by the globe fire check, carried to xian by Pard).
- Drain: no-op fire; push and proof follow in this fire. Nothing deferred without a blocker: the three asks wait on xian (handoff "Open"); the login waits on xian's interactive re-login.

## 16:31 PST — 16:22 fire closed

- be00b94 deployed (workflow) in 0 s; fire check on it 9 of 9 OK. Mail CLEAN three times.
- Drain: closed; nothing deferred without a blocker.
