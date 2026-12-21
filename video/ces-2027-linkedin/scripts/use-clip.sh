#!/usr/bin/env bash
# HyperFrames wants exactly one root index.html, so each clip's root lives in clips/
# and is copied into place before checking or rendering it.
#   scripts/use-clip.sh 01            -> index.html = clips/clip-01-*.html
#   scripts/use-clip.sh 01 render     -> also renders renders/<clip-name>.mp4
set -euo pipefail
cd "$(dirname "$0")/.."
src=$(ls clips/clip-"$1"-*.html)
cp "$src" index.html
name=$(basename "$src" .html)
echo "index.html <- $src"
if [ "${2:-}" = "render" ]; then
  npx --yes hyperframes@0.10.39 render -o "renders/ces-2027-${name}.mp4"
fi
