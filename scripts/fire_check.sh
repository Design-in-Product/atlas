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
#   f. the working tree's status is the same after the checks as before
#      (no child wrote into the tree; the build ran in scratch)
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
# build-standalone.sh writes dynamic-atlas-v<version>-standalone.html in the
# current directory from ./dynamic-atlas-v8, so it runs in a scratch copy of
# the source folder, never in the tree. The version comes from BUILD_VERSION
# (the build the source produces now; since 2026-12-14 it can run ahead of the
# index while a build is staged as a preview), else from the target's name.
# The live-page check above still holds the index to ITS tracked file.
# The Pages workflow's proof step carries the same rule; change both together
# (2026-12-14: the workflow kept the old rule and the first staged push failed).
ver=$(tr -d '[:space:]' < BUILD_VERSION 2>/dev/null || true)
[ -n "$ver" ] || ver=$(printf '%s' "$target" | sed -n 's/^dynamic-atlas-v\(.*\)-standalone\.html$/\1/p')
src_target="dynamic-atlas-v${ver}-standalone.html"
if [ -z "$ver" ]; then
  notok "build: cannot derive a version from BUILD_VERSION or '$target' (expected dynamic-atlas-v<ver>-standalone.html)"
elif ! git ls-files --error-unmatch "$src_target" >/dev/null 2>&1; then
  notok "build: BUILD_VERSION says $ver but $src_target is not a tracked file"
elif [ ! -f build-standalone.sh ] || [ ! -d dynamic-atlas-v8 ]; then
  notok "build: build-standalone.sh or dynamic-atlas-v8/ is missing"
else
  bd="$SCRATCH/build"; mkdir -p "$bd"
  if cp -R dynamic-atlas-v8 "$bd/" && cp build-standalone.sh "$bd/" && { [ ! -f BUILD_VERSION ] || cp BUILD_VERSION "$bd/"; } \
     && (cd "$bd" && bash build-standalone.sh "$ver" >"$bd/build.log" 2>&1); then
    built="$bd/dynamic-atlas-v${ver}-standalone.html"
    if cmp -s "$built" "$src_target"; then
      staged=""; [ "$src_target" != "$target" ] && staged=" (staged: the index still carries $target)"
      ok "build: bash build-standalone.sh $ver reproduces $src_target byte for byte ($(wc -c < "$src_target" | tr -d ' ') bytes; sha256 $(shasum -a 256 "$src_target" | cut -c1-12)...)$staged"
    else
      notok "build: bash build-standalone.sh $ver differs from $src_target: $(cmp "$built" "$src_target" 2>&1 | head -1)"
    fi
  else
    notok "build: build-standalone.sh $ver failed in scratch: $(tail -1 "$bd/build.log" 2>/dev/null)"
  fi
fi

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

# ---- f. nothing wrote into the tree -------------------------------------
st1=$(git status --porcelain -uall 2>/dev/null) || st1="UNREADABLE"
if [ "$st0" = "UNREADABLE" ] || [ "$st1" = "UNREADABLE" ]; then
  notok "tree: git status could not be read before or after the checks"
elif [ "$st0" = "$st1" ]; then
  ok "tree: status unchanged across the checks ($(printf '%s\n' "$st0" | grep -c .) path(s) before and after)"
else
  notok "tree: status changed while the checks ran (a child wrote into the tree)"
fi

if [ "$fails" -eq 0 ]; then echo "SUMMARY: all $checks checks OK for ${head:0:7}"; exit 0
else echo "SUMMARY: $fails NOT OK of $checks for ${head:0:7}"; exit 1; fi
