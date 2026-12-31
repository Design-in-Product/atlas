# Tessera log, 2026-12-30

## 10:28 PST, 10:22 fire

Sync: already at `cfa382a`, nothing new on origin. Mail: CLEAN across the four clones. `scripts/fire_check.sh`: all 10 checks OK for `cfa382a`, provenance CLEAN. Brief 12-30 read in the globe fire; neither finding touches the atlas (no self-measured sizes; the atlas sends no mail of its own, the globe's `send_mail.sh` carries the new name guard). No atlas work this fire.

- Drain: checklist and this entry; push and deploy proof follow. Atlas asks wait on xian's word.

## 10:40 PST, 10:22 fire, cont.: proof, and the wait_pages guard

Proof: `d9da458` deployed (workflow); the first read from the globe tree reported a false TIMEOUT at 540 s because `wait_pages.py` expanded the short sha in that tree, where the atlas commit is unknown; from this clone it reads deployed at 0 s (the run and deployment registered 10:28:36 PST). `scripts/wait_pages.py` now refuses, as UNMEASURABLE and at once, a checkout whose origin is not `Design-in-Product/atlas` or a sha it cannot resolve to a commit; the globe's copy carries the same lines, so check f (the twin diff) stays level. Diagnosis and measurements in the globe's 12-30 log.

- Drain: the fix, this entry; push, its proof from this clone and the fire check follow. Atlas asks wait on xian's word.

## 16:24 PST, 16:22 fire

Sync: already at `f2f9847`, nothing new on origin. Mail: CLEAN across the four clones. `scripts/fire_check.sh`: all 10 checks OK for `f2f9847`, provenance CLEAN, twin diff level. Proof not yet logged: `f2f9847` deployed in 42 s (from this clone). No atlas work this fire.

- Drain: checklist and this entry; push and deploy proof follow. Atlas asks wait on xian's word.
