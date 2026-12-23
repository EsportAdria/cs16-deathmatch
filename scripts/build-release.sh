#!/usr/bin/env bash
# Compiles the plugins and builds the release zip a CS 1.6 server installs from the panel.
# Usage: scripts/build-release.sh <game server image> <version> <output dir>
# The image brings AMX Mod X, ReAPI's includes and the 32-bit libraries the compiler needs.
set -euo pipefail
image=$1 version=$2; mkdir -p "$3"; out=$(realpath "$3")
root=$(realpath "$(dirname "$0")/..")
stage=$(mktemp -d); trap 'rm -rf "$stage"' EXIT
cp -r "$root/cstrike/addons" "$stage/"
base=$stage/addons/amxmodx
cp "$root/LICENSE" "$base/scripting/ReDeathmatch/"
mkdir -p "$base/plugins"
docker run --rm --user "$(id -u):$(id -g)" -v "$base:/plugin" --entrypoint /bin/bash "$image" -ec '
  cp -r /opt/cs16-addons/addons/amxmodx/scripting /tmp/compiler
  cp -r /plugin/scripting/. /tmp/compiler/
  cd /tmp/compiler
  for plugin in ReDeathmatch redm_spawns; do
    ./amxxpc "$plugin.sma" "-o/plugin/plugins/$plugin.amxx"
    [ -s "/plugin/plugins/$plugin.amxx" ]
  done'
find "$stage" -exec touch -d "@$(git -C "$root" log -1 --format=%ct)" {} +
zip=$out/cs16-deathmatch-$version.zip; rm -f "$zip"
cd "$stage" && find addons -type f | LC_ALL=C sort | zip -q -X "$zip" -@
sha256sum "$zip"; stat -c %s "$zip"
