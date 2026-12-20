# Tessera log — 2026-12-20 (Dynamic Atlas)

## 09:10 PST — mail wake: xian's ship on 9.6.4 (via Janus, 09:05); the index moved to the 9.6.4 build; legend note recorded for 9.6.5

- Memo (globe inbox) `janus-to-tessera-cc-xian-ship-atlas-9-6-4-legend-note-for-later-2026-12-20.md`: xian looked at the preview, "I am good with shipping it"; the legend jumps between overlays when several are on, stack or tabs, "a .5 release issue"; hold vs fade not decided, ship the default.
- Shipped in this commit: `index.html` → `dynamic-atlas-v9.6.4-standalone.html` (was 9.6.3 since cdf21f6). Nothing else in the build changes; `BUILD_VERSION` already named 9.6.4 and the fire check already proved it byte for byte. Default past 1453 is hold (`&ends=hold`); `&ends=fade` stays the alternative; the choice is still xian's.
- Docs: roadmap built-state note dated 12-20 with the 9.6.5 legend item; handoff header and carried-build line; CLAUDE.md source-folder note.

Drain: ship committed; push, `scripts/wait_pages.py`, the live read (title, bytes) and the fire check follow in this wake, then the reply to Janus that it is live. Deferred with blockers: the 9.6.5 legend work (blocker: xian's word on the shape, stack or tabs, and his "it can wait"; nothing stops a design note before then, which the roadmap now carries); hold vs fade (blocker: his comparison); C2, C3, D and block E (blocker: the conversations and his word).
