#!/bin/bash
# scripts/prove_build.sh SCRATCH_DIR
#
# THE rule for "the source rebuilds the tracked build byte for byte", in one
# place. Two callers run it: scripts/fire_check.sh (block d, each fire) and
# .github/workflows/pages.yml (the proof step before the stage). Until
# 2026-12-15 each carried its own copy of the rule; on 12-14 the fire check
# learned BUILD_VERSION and the workflow did not, and the first staged push
# failed its deploy (brief 12-15, Piper Morgan: when a rule changes how work
# lands, every tool that reads landed work is audited; better, one mechanism).
#
# The version comes from BUILD_VERSION (the build the source produces now; it
# can run ahead of index.html while a build is staged as a preview at its own
# root URL), else from the index target's name. The build runs in SCRATCH_DIR,
# never in the tree. Prints one line, the proof or the failure, and exits 0
# only on a byte-identical rebuild of a tracked file.
#
# bash 3.2 (macOS /bin/bash) and the ubuntu runner: no arrays, no ${var,,}.
set -u
cd "$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)" || { echo "prove_build: cannot find the repo root"; exit 1; }
bd="${1:?usage: prove_build.sh SCRATCH_DIR}"

if [ -L index.html ]; then target=$(readlink index.html); else target=index.html; fi
ver=$([ -f BUILD_VERSION ] && tr -d '[:space:]' < BUILD_VERSION)
[ -n "$ver" ] || ver=$(printf '%s' "$target" | sed -n 's/^dynamic-atlas-v\(.*\)-standalone\.html$/\1/p')
src_target="dynamic-atlas-v${ver}-standalone.html"

[ -n "$ver" ] || { echo "cannot derive a version from BUILD_VERSION or '$target' (expected dynamic-atlas-v<ver>-standalone.html)"; exit 1; }
git ls-files --error-unmatch "$src_target" >/dev/null 2>&1 || { echo "BUILD_VERSION says $ver but $src_target is not a tracked file"; exit 1; }
[ -f build-standalone.sh ] && [ -d dynamic-atlas-v8 ] || { echo "build-standalone.sh or dynamic-atlas-v8/ is missing"; exit 1; }

mkdir -p "$bd" || { echo "cannot create scratch dir $bd"; exit 1; }
if ! { cp -R dynamic-atlas-v8 "$bd/" && cp build-standalone.sh "$bd/" && { [ ! -f BUILD_VERSION ] || cp BUILD_VERSION "$bd/"; } \
       && (cd "$bd" && bash build-standalone.sh "$ver" >"$bd/build.log" 2>&1); }; then
  echo "build-standalone.sh $ver failed in scratch: $(tail -1 "$bd/build.log" 2>/dev/null)"; exit 1
fi
built="$bd/dynamic-atlas-v${ver}-standalone.html"
if cmp -s "$built" "$src_target"; then
  staged=""; [ "$src_target" != "$target" ] && staged=" (staged: the index still carries $target)"
  echo "bash build-standalone.sh $ver reproduces $src_target byte for byte ($(wc -c < "$src_target" | tr -d ' ') bytes; sha256 $(shasum -a 256 "$src_target" | cut -c1-12)...)$staged"
else
  echo "bash build-standalone.sh $ver differs from $src_target: $(cmp "$built" "$src_target" 2>&1 | head -1)"; exit 1
fi
