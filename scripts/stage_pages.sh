#!/usr/bin/env bash
# Build the folder GitHub Pages uploads: every tracked file except the paths
# in .pages-exclude, with index.html MATERIALISED (the repo tracks it as a
# symlink to the carried build; `cp` follows it, so the artifact holds a real
# file and the live site does not depend on symlink handling in the upload).
# Then the gate: the staged index.html must be byte-identical to the tracked
# build the symlink names, or the stage is refused.
# A3 of the atlas scout report (2026-12-10), the globe's stage_pages.sh cut
# to this repo. bash 3.2 (Amber) and 5 (runner): no arrays, no mapfile.
# Usage: scripts/stage_pages.sh <dest>    (dest is created; must not exist)
set -euo pipefail
dest=${1:?dest folder}
cd "$(dirname "$0")/.."
[ -e "$dest" ] && { echo "stage_pages: $dest exists — refusing to stage over it" >&2; exit 2; }
excl=.pages-exclude
[ -f "$excl" ] || { echo "stage_pages: $excl is missing — the exclusion gate itself is gone (NOT OK)" >&2; exit 2; }
rules=$(grep -vE '^[[:space:]]*(#|$)' "$excl" 2>/dev/null || true)
nrules=$(printf '%s\n' "$rules" | grep -c . || true)
ntracked=$(git ls-files | wc -l | tr -d ' ')
[ "$ntracked" -gt 0 ] || { echo "stage_pages: git ls-files printed nothing — not a checkout? (NOT OK)" >&2; exit 2; }
mkdir -p "$dest"
kept=0; dropped=0; used=$'\n'
while IFS= read -r -d '' f; do
  skip=
  while IFS= read -r r; do
    [ -n "$r" ] || continue
    if [ "$f" = "$r" ] || { [ "${r%/}" != "$r" ] && [ "${f#"$r"}" != "$f" ]; }; then used="$used$r"$'\n'; skip=1; break; fi
  done <<< "$rules"
  if [ -n "$skip" ]; then dropped=$((dropped+1)); continue; fi
  mkdir -p "$dest/$(dirname "$f")"
  cp -L -p "$f" "$dest/$f"      # -L: a symlink becomes the file it names
  kept=$((kept+1))
done < <(git ls-files -z)
stale=0
while IFS= read -r r; do
  [ -n "$r" ] || continue
  case "$used" in *$'\n'"$r"$'\n'*) ;; *) echo "stage_pages: $excl entry '$r' matches no tracked file — stale entry (NOT OK)" >&2; stale=1 ;; esac
done <<< "$rules"
[ "$stale" = 0 ] || exit 1
echo "stage_pages: $kept files staged, $dropped excluded by $nrules rule(s); $(du -sm "$dest" | cut -f1) MB in $dest"
# the gate: the staged index is a real file identical to the tracked build it stands for
if [ -L index.html ]; then target=$(readlink index.html); else target=index.html; fi
[ -f "$dest/index.html" ] && [ ! -L "$dest/index.html" ] || { echo "stage_pages: $dest/index.html is missing or still a symlink (NOT OK)" >&2; exit 1; }
cmp -s "$dest/index.html" "$target" || { echo "stage_pages: $dest/index.html differs from $target (NOT OK)" >&2; exit 1; }
echo "stage_pages: index.html is $target, $(wc -c < "$target" | tr -d ' ') bytes, byte-identical in the stage"
