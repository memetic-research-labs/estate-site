#!/bin/bash
# republish from the hub; run by whoever, deploys via git push (Pages serves main)
set -euo pipefail
HUB=/Users/Shared/mrl-hub                      # after PR #7 merges, this is canon
HERE=$(cd "$(dirname "$0")" && pwd)
sudo -u mrl-agent git -C "$HUB" pull --ff-only || true
SRC="$HUB/docs/manual"
cp "$SRC"/*.html "$SRC"/*.css "$SRC"/*.js "$SRC"/*.pdf "$HERE/" 2>/dev/null
cp -r "$SRC/svg" "$HERE/"
git -C "$HERE" add -A
git -C "$HERE" diff --cached --quiet || git -C "$HERE" commit -m "sync from hub $(git -C "$HUB" rev-parse --short HEAD)"
git -C "$HERE" push
