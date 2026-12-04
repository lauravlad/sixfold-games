#!/bin/sh
# Checks every game page before pushing: syntax check, then runs the page's script once
# with a tiny fake browser to catch load-time errors (a blank page) that a syntax check misses.
set -e
cd "$(dirname "$0")/.."
tmp="$(mktemp -d)"
for f in memory-lane.html sixfold.html tile-pile-sudoku.html; do
  python3 -c "import re,sys;s=open('$f').read();open('$tmp/$f.js','w').write('\n'.join(re.findall(r'<script>(.*?)</script>',s,re.S)))"
  node --check "$tmp/$f.js"
  printf '%s: ' "$f"; node tools/fake-dom-run.js "$tmp/$f.js"
done
rm -rf "$tmp"
