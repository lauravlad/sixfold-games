#!/bin/sh
# Copies the latest game pages into the iPhone app. Run this after changing the games, before building.
set -e
here="$(cd "$(dirname "$0")" && pwd)"
cp "$here/../memory-lane.html" "$here/../sixfold.html" "$here/MemoryLane/Web/"
echo "Copied memory-lane.html and sixfold.html into the app."
