#!/usr/bin/env bash
# Builds the Codebude releases: one zip per game in dist/, which Codebude imports directly.
#
#   tools/release.sh [version] [game ...]     (default: dev, all games)
#
# The paths in a zip are those of this repository (boing/Game.java, boing/assets/...). README.md
# and LICENSE have to be beside the folder of the game: Codebude removes a folder that holds
# everything, and the games would not find their assets anymore.
set -euo pipefail
cd "$(dirname "$0")/.."

VERSION="${1:-dev}"
shift || true
[ $# -gt 0 ] || set -- $(git ls-files '*/Game.java' | cut -d/ -f1)

title() {
  case "$1" in
    beatstreets) echo "Beat Streets" ;;
    bunner) echo "Infinite Bunner" ;;
    leadingedge) echo "Leading Edge" ;;
    soccer) echo "Substitute Soccer" ;;
    *) echo "${1^}" ;;
  esac
}

mkdir -p dist
STAGING=$(mktemp -d)
trap 'rm -rf "$STAGING"' EXIT

for GAME in "$@"; do
  [ -f "$GAME/Game.java" ] || { echo "There is no game $GAME" >&2; exit 1; }
  OUT="dist/$GAME-codebude-$VERSION.zip"
  rm -f "$OUT"
  cat > "$STAGING/README.md" <<EOF
# $(title "$GAME")

A game from *Code the Classics* by Raspberry Pi Press, reimplemented with
[Scratch for Java](https://scratch4j.openpatch.org/).

Run it: open \`$GAME/Game.java\` and press Run.

The sounds and images are adapted from *Code the Classics Volume 1* and *Volume 2* by Russell
Barnes, Raspberry Pi Press. License: CC BY-NC-SA 3.0, see LICENSE. Not for commercial use.

Source: https://github.com/openpatch/scratch-for-java-code-the-classics
EOF
  git ls-files "$GAME" LICENSE | zip -q "$OUT" -@
  zip -qj "$OUT" "$STAGING/README.md"
  echo "Built $OUT ($(du -h "$OUT" | cut -f1))"
done
