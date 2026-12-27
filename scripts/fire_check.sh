#!/usr/bin/env bash
# Per-fire health check for the Dynamic Atlas (scout report A2, 2026-12-10).
# The same shape as the globe's scripts/fire_check.sh, cut to what this repo
# has: one line per check, "OK ..." or "NOT OK ...", a summary last, exit 0
# only when every check passed. A check that cannot be measured is NOT OK,
# never silence (the globe's rule: UNMEASURABLE is a state, silence is not).
#
# Checks:
#   a. origin/main equals HEAD (the fire reads a pushed tree, and nothing is
#      left unpushed from the last session)
#   b. the live page answers 200 and its byte count equals the tracked file
#      index.html resolves to (a symlink today; a real file after A3)
#   c. the live <title> equals that file's <title>
#   d. `bash build-standalone.sh <version>` into a scratch folder reproduces
#      the tracked file byte for byte (the source stays lossless)
#   e. the deploy proof for THIS sha: legacy Pages -> builds/latest commit;
#      Actions deploy (after A3) -> the github-pages deployment for the sha
#   f. scripts/wait_pages.py equals the globe's copy except its REPO line (12-21)
#   h. every script parses, with a planted-error control (12-23); the two
#      planted files sit in the scratch dir, outside the counted population,
#      so the count holds no plants (brief 12-26 census rule; a control that
#      must plant inside its population prints N total, P planted, N-P)
#   i. the ends-mode test passes on the source (12-23)
#   j. the working tree's status is the same after the checks as before
#      (no child wrote into the tree; the build ran in scratch)
#   k. provenance (brief 12-27, Klatch unit-691): the commit the SUMMARY names
#      is the bytes the checks read. `git rev-parse HEAD` says which commit the
#      branch points at; the checks read the disk. Printing the first as the
#      provenance of the second vouches for text nobody compared. git status
#      at the start IS the comparison: every tracked file's disk bytes against
#      HEAD's blob, plus the untracked names. Empty reads CLEAN and the SUMMARY
#      names HEAD; anything else reads DIVERGED (or UNGRADED when status could
#      not be read) and the SUMMARY names the working tree, never the commit.
#      Control: the grader is fed a planted status line and must read DIVERGED.
#
# bash 3.2 (macOS /bin/bash): no arrays, no mapfile, no ${var,,}.
# Scratch: a folder under $FIRE_CHECK_SCRATCH if set (left for the caller),
# else a mktemp dir under $TMPDIR removed at exit unless FIRE_CHECK_KEEP=1.
set -u
REPO="Design-in-Product/atlas"
SITE="https://atlas.dinp.xyz/"
# The repo is the one this script lives in, not the caller's cwd: run from the globe
# checkout on 2026-12-13 it read globe's tree and reported 4 NOT OK of 6 for a globe sha.
cd "$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && git rev-parse --show-toplevel 2>/dev/null)" || { echo "NOT OK repo: the script is not inside a git checkout"; echo "SUMMARY: 1 NOT OK of 1 (did not run)"; exit 1; }

fails=0; checks=0
ok()    { checks=$((checks+1)); echo "OK $*"; }
notok() { checks=$((checks+1)); fails=$((fails+1)); echo "NOT OK $*"; }

# The script removes the folder IT made at exit (the per-run subfolder under a
# caller-supplied scratch path, or its own mktemp dir), never a folder it did
# not create, and keeps it when FIRE_CHECK_KEEP=1. Pard 2026-12-10: a copy of
# the source left behind per run is ~10 MB a fire, 208 MB by the first noon.
if [ -n "${FIRE_CHECK_SCRATCH:-}" ]; then
  SCRATCH="$FIRE_CHECK_SCRATCH/fire-check-$$"; mkdir -p "$SCRATCH" || { echo "NOT OK scratch: cannot create $SCRATCH"; exit 1; }
else
  SCRATCH=$(mktemp -d "${TMPDIR:-/tmp}/atlas-fire-check.XXXXXX") || { echo "NOT OK scratch: mktemp failed"; exit 1; }
fi
cleanup() { [ "${FIRE_CHECK_KEEP:-0}" != 1 ] && rm -r "$SCRATCH"; return 0; }
trap cleanup EXIT

echo "atlas fire check $(TZ=America/Los_Angeles date '+%F %T %Z') in $(pwd)"
st0=$(git status --porcelain -uall 2>/dev/null) || st0="UNREADABLE"

# ---- a. sync -----------------------------------------------------------
if git fetch -q origin 2>/dev/null; then fetched=yes; else fetched=no; fi
head=$(git rev-parse HEAD 2>/dev/null); remote=$(git rev-parse origin/main 2>/dev/null)
if [ "$fetched" = no ]; then
  notok "sync: git fetch origin failed; origin/main below is a stale read (HEAD ${head:0:7})"
elif [ -z "$head" ] || [ -z "$remote" ]; then
  notok "sync: could not read HEAD or origin/main"
elif [ "$head" = "$remote" ]; then
  ok "sync: origin/main equals HEAD (${head:0:7})"
else
  ahead=$(git rev-list origin/main..HEAD --count 2>/dev/null); behind=$(git rev-list HEAD..origin/main --count 2>/dev/null)
  notok "sync: HEAD ${head:0:7} is not origin/main ${remote:0:7} (${ahead:-?} ahead, ${behind:-?} behind)"
fi

# ---- b. live page vs the tracked file the index points at --------------
if [ -L index.html ]; then target=$(readlink index.html); kind="symlink"; else target="index.html"; kind="file"; fi
if [ -z "$target" ] || [ ! -f "$target" ]; then
  notok "index: index.html ($kind) resolves to '$target', which is not a file"
  target=""
elif ! git ls-files --error-unmatch "$target" >/dev/null 2>&1; then
  notok "index: $target (from index.html, $kind) is not tracked"
  target=""
fi
live="$SCRATCH/live.html"
code=$(curl -sS -L --max-time 90 -o "$live" -w '%{http_code}' "$SITE" 2>"$SCRATCH/curl.err") || code="000"
if [ -z "$target" ]; then
  notok "live: skipped the byte comparison; the index did not resolve (HTTP $code)"
elif [ "$code" != "200" ]; then
  notok "live: $SITE answered HTTP $code ($(head -1 "$SCRATCH/curl.err" 2>/dev/null))"
else
  lb=$(wc -c < "$live" | tr -d ' '); tb=$(wc -c < "$target" | tr -d ' ')
  if [ "$lb" = "$tb" ]; then ok "live: $SITE 200, $lb bytes, equals $target ($kind from index.html)"
  else notok "live: $SITE 200 but $lb bytes; $target is $tb bytes (the deploy is not the tree)"; fi
fi

# ---- c. title ----------------------------------------------------------
lt=$(grep -o '<title>[^<]*</title>' "$live" 2>/dev/null | head -1)
tt=$( [ -n "$target" ] && grep -o '<title>[^<]*</title>' "$target" 2>/dev/null | head -1 )
if [ -z "$lt" ] || [ -z "$tt" ]; then
  notok "title: could not read a <title> from the live page ('$lt') or the tracked file ('$tt')"
elif [ "$lt" = "$tt" ]; then
  t="${lt#<title>}"; ok "title: live and tracked agree: ${t%</title>}"
else
  notok "title: live '$lt' differs from tracked '$tt'"
fi

# ---- d. the source rebuilds the tracked file byte for byte -------------
# The rule lives in scripts/prove_build.sh, shared with the Pages workflow's
# proof step (one mechanism since 2026-12-15; two copies until then, and on
# 12-14 the copy the runner had was stale and the first staged push failed).
# It builds in scratch, never in the tree, and prints the proof or the failure.
if msg=$(bash scripts/prove_build.sh "$SCRATCH/build" 2>&1); then ok "build: $msg"; else notok "build: $msg"; fi

# ---- e. deployed for THIS sha ------------------------------------------
# Reads the repo's build_type each fire so the A3 switch (legacy -> Actions
# artifact deploy) needs no script change; prints which mode it checked.
mode=$(gh api "repos/$REPO/pages" --jq '.build_type' 2>"$SCRATCH/gh.err")
if [ -z "$mode" ]; then
  notok "deploy: gh api repos/$REPO/pages unreachable ($(head -1 "$SCRATCH/gh.err" 2>/dev/null)); mode unknown, wanted ${head:0:7}"
elif [ "$mode" = "workflow" ]; then
  dep=$(gh api "repos/$REPO/deployments?environment=github-pages&sha=$head&per_page=1" --jq '.[0].id' 2>/dev/null)
  if [ -z "$dep" ]; then notok "deploy [workflow]: no github-pages deployment registered for ${head:0:7}"
  else
    state=$(gh api "repos/$REPO/deployments/$dep/statuses?per_page=1" --jq '.[0].state' 2>/dev/null)
    if [ "$state" = "success" ]; then ok "deploy [workflow]: github-pages deployment $dep success for ${head:0:7}"
    else notok "deploy [workflow]: github-pages deployment $dep state '${state:-unread}' for ${head:0:7}"; fi
  fi
else
  bl=$(gh api "repos/$REPO/pages/builds/latest" --jq '[.status, .commit, .updated_at] | @tsv' 2>"$SCRATCH/gh.err")
  bstatus=$(printf '%s' "$bl" | cut -f1); bcommit=$(printf '%s' "$bl" | cut -f2); bwhen=$(printf '%s' "$bl" | cut -f3)
  if [ -z "$bl" ]; then
    notok "deploy [$mode]: pages/builds/latest unreachable ($(head -1 "$SCRATCH/gh.err" 2>/dev/null)); wanted ${head:0:7}"
  elif [ "$bcommit" = "$head" ] && [ "$bstatus" = "built" ]; then
    ok "deploy [$mode]: builds/latest is $bstatus for ${bcommit:0:7} = HEAD ($bwhen)"
  else
    notok "deploy [$mode]: builds/latest is ${bstatus:-?} for ${bcommit:0:7}; HEAD is ${head:0:7} ($bwhen)"
  fi
fi

# ---- f. the deploy proof script is the globe's, REPO aside -------------
# scripts/wait_pages.py is a copy of globe:scripts/wait_pages.py with one line
# changed (REPO). Until 2026-12-21 it was a 12-10 copy that lacked the globe's
# 12-13 rule (a superseded deployment reads inactive and passes when the live
# one descends from it), so a superseded atlas commit read NOT OK, exit 1.
# Brief 12-15: two copies of one rule drift; this line reads the drift each
# fire. The globe checkout is xian's seat on Amber, read only, never pulled.
twin="$HOME/Development/globe/scripts/wait_pages.py"
if [ ! -f "$twin" ]; then notok "wait_pages twin: $twin not found; cannot tell whether the copy drifted (UNMEASURABLE)"
elif diff <(grep -v '^REPO = ' scripts/wait_pages.py) <(grep -v '^REPO = ' "$twin") >"$SCRATCH/twin.diff" 2>&1; then ok "wait_pages twin: scripts/wait_pages.py equals the globe's copy except the REPO line"
else notok "wait_pages twin: scripts/wait_pages.py differs from the globe's copy beyond the REPO line ($(grep -c '^[<>]' "$SCRATCH/twin.diff") changed line(s)); bring it level"; fi

# ---- h. every script parses; the part outside this program is named -------
# Brief 12-23 (Klatch units 669-671): test-like code outside the checked
# program kept a type error for two days. No TypeScript here; the analogue is
# a script nothing runs each fire. bash -n, python ast.parse (never py_compile,
# which writes __pycache__ into the tree and would trip the tree check), node
# --check, over scripts/ and build-standalone.sh. Control: two planted syntax
# errors in scratch must read red. Outside this program by design (handoff):
# scripts/test_legend_sections.js needs jsdom, which lives outside the tree,
# and is run by hand at each legend change; scripts/tiebreak_cycle.py is an
# analysis tool over docs/tiebreaks/, run by hand.
# Brief 12-24 (Klatch units 676-677): a population picked by file name misses
# the files named differently; print the excluded set. Measured 12-24: 42
# tracked .js files sat outside scripts/, all parse (node --check, 0 red), and
# the biggest group is the live program itself, the source the build
# concatenates. So the population now adds the files build-standalone.sh
# reads (its own listing, the independent rule), and what is left out is
# printed with its reason: the source-folder files the build does not read
# (stale merge inputs, roadmap "Source and build") and the retired folders
# (kept until block E). A build that lists no source file is NOT OK.
sweep=$(FIRE_SCRATCH="$SCRATCH" python3 -I - <<'PYS' 2>/dev/null
import ast,os,subprocess,re
build=open('build-standalone.sh',encoding='utf-8',errors='replace').read()
m=re.search(r'^DIR="([^"]+)"',build,re.M); srcdir=m.group(1) if m else 'dynamic-atlas-v8'
inbuild=[os.path.join(srcdir,f) for f in re.findall(r'cat "\$DIR/([A-Za-z0-9_.-]+\.js)"',build)]
files=sorted(os.path.join('scripts',f) for f in os.listdir('scripts') if f.endswith(('.sh','.py','.js')))+['build-standalone.sh']+inbuild
tracked=subprocess.run(['git','ls-files','*.js','*.sh','*.py'],capture_output=True,text=True).stdout.split()
left=[f for f in tracked if f not in files]
stale=[f for f in left if f.startswith(srcdir+'/')]
retired=sorted({f.split('/')[0] for f in left if not f.startswith(srcdir+'/')})
nret=len(left)-len(stale)
def parses(p):
    if p.endswith('.sh'): return subprocess.run(['bash','-n',p],capture_output=True).returncode==0
    if p.endswith('.js'): return subprocess.run(['node','--check',p],capture_output=True).returncode==0
    try: ast.parse(open(p,encoding='utf-8',errors='replace').read(),filename=p); return True
    except SyntaxError: return False
red=[p for p in files if not parses(p)]
d=os.environ['FIRE_SCRATCH']; a=os.path.join(d,'planted.py'); b=os.path.join(d,'planted.sh')
open(a,'w').write('def (:\n'); open(b,'w').write('if then fi (\n')
ctl=int(not parses(a))+int(not parses(b))
print(len(files),len(inbuild),len(red),ctl,len(left),len(stale),nret)
print(' '.join(os.path.basename(f) for f in stale) or '-')
print(' '.join(retired) or '-')
print(' '.join(red[:5]) or '-')
PYS
)
read -r sn snb sred sctl sleft sstale snret <<< "$(printf '%s\n' "${sweep:-}" | sed -n 1p)"
sstalenames=$(printf '%s\n' "${sweep:-}" | sed -n 2p); sretired=$(printf '%s\n' "${sweep:-}" | sed -n 3p); srednames=$(printf '%s\n' "${sweep:-}" | sed -n 4p)
if [ -z "$sweep" ]; then notok "scripts parse: sweep did not run (UNMEASURABLE)"
elif [ "${sctl:-0}" != 2 ]; then notok "scripts parse: control read $sctl of 2 planted unparsable files as red; the sweep is blind"
elif [ "${snb:-0}" = 0 ]; then notok "scripts parse: build-standalone.sh lists no source file to parse; the population lost the live program"
elif [ "${sred:-0}" != 0 ]; then notok "scripts parse: $sred of $sn files do not parse ($srednames)"
else ok "scripts parse: all $sn files parse (scripts/, build-standalone.sh and the $snb source files it reads); left out: $sleft ($sstale in the source folder the build does not read: $sstalenames; $snret in retired folders $sretired, kept until block E) (control: 2 planted unparsable files read red)"; fi

# ---- i. the ends-mode test runs on the source each fire -------------------
# Plain node, no dependency outside the tree; it counts its anchors (brief
# 12-23) and refuses with the anchor named when the source moves under it.
if ! command -v node >/dev/null 2>&1; then notok "ends-mode test: node not on PATH (UNMEASURABLE)"
elif em=$(node scripts/test_ends_mode.js dynamic-atlas-v8/moment.js 2>&1 | tail -1) && printf '%s' "$em" | grep -qE ' 0 failed$'; then ok "ends-mode test: $em"
else notok "ends-mode test: ${em:-no output}"; fi

# ---- j. nothing wrote into the tree -------------------------------------
st1=$(git status --porcelain -uall 2>/dev/null) || st1="UNREADABLE"
if [ "$st0" = "UNREADABLE" ] || [ "$st1" = "UNREADABLE" ]; then
  notok "tree: git status could not be read before or after the checks"
elif [ "$st0" = "$st1" ]; then
  ok "tree: status unchanged across the checks ($(printf '%s\n' "$st0" | grep -c .) path(s) before and after)"
else
  notok "tree: status changed while the checks ran (a child wrote into the tree)"
fi

# ---- k. provenance: the commit the SUMMARY names is the bytes the checks read
# (brief 12-27). st0 was read before any check ran; it compares every tracked
# file on disk with HEAD's blob and lists untracked names, so an empty st0 is
# the measurement that the disk the checks read is HEAD byte for byte.
grade() { if [ "$1" = "UNREADABLE" ]; then echo UNGRADED; elif [ -z "$1" ]; then echo CLEAN; else echo DIVERGED; fi; }
if [ "$(grade '?? planted')" != DIVERGED ] || [ "$(grade '')" != CLEAN ]; then
  notok "provenance: the grader's control failed (a planted status line read $(grade '?? planted'), an empty one read $(grade ''))"; named="the working tree (grader control failed; HEAD is ${head:0:7})"
elif [ "$(grade "$st0")" = UNGRADED ]; then
  notok "provenance: UNGRADED, git status could not be read at the start, so which commit the figures above belong to is unknown (HEAD is ${head:0:7})"; named="the working tree (UNGRADED against ${head:0:7})"
elif [ "$(grade "$st0")" = CLEAN ]; then
  ok "provenance: CLEAN, 0 modified tracked and 0 untracked paths at the start, so every byte the checks read is ${head:0:7}'s (control: a planted status line reads DIVERGED)"; named="${head:0:7}"
else
  pn=$(printf '%s\n' "$st0" | grep -c .)
  notok "provenance: DIVERGED, $pn path(s) differ from ${head:0:7} at the start ($(printf '%s\n' "$st0" | head -3 | sed 's/^ *//' | tr '\n' ';')) so the figures above are the disk's, not that commit's"; named="the working tree (DIVERGED from ${head:0:7} in $pn path(s))"
fi

if [ "$fails" -eq 0 ]; then echo "SUMMARY: all $checks checks OK for $named"; exit 0
else echo "SUMMARY: $fails NOT OK of $checks for $named"; exit 1; fi
