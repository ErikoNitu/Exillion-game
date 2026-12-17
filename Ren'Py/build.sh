#!/bin/sh
# Builds the Ren'Py ending (Windows, Mac and Linux) from Ren'Py/project into
# Ren'Py/END_GAME-1.0-pc/END_GAME-1.0-pc, the folder Scenes/bear.gd launches.
# Downloads the Ren'Py SDK into a temporary folder and deletes it afterwards.
set -e

RENPY_VERSION="8.3.7"
ROOT="$(cd "$(dirname "$0")" && pwd)"
PROJECT="$ROOT/project"
OUT="$ROOT/END_GAME-1.0-pc/END_GAME-1.0-pc"

WORK="$(mktemp -d)"
trap 'hdiutil detach "$WORK/mnt" -quiet 2>/dev/null || true; rm -rf "$WORK"' EXIT

echo "Downloading Ren'Py $RENPY_VERSION SDK..."
case "$(uname -s)" in
    Darwin)
        curl -fL# -o "$WORK/sdk.dmg" "https://www.renpy.org/dl/$RENPY_VERSION/renpy-$RENPY_VERSION-sdk.dmg"
        hdiutil attach -nobrowse -readonly -quiet -mountpoint "$WORK/mnt" "$WORK/sdk.dmg"
        ditto "$WORK/mnt/renpy-$RENPY_VERSION-sdk" "$WORK/sdk"
        hdiutil detach "$WORK/mnt" -quiet
        RENPY="$WORK/sdk/renpy.app/Contents/MacOS/renpy"
        ;;
    Linux)
        curl -fL# -o "$WORK/sdk.tar.bz2" "https://www.renpy.org/dl/$RENPY_VERSION/renpy-$RENPY_VERSION-sdk.tar.bz2"
        tar -xjf "$WORK/sdk.tar.bz2" -C "$WORK"
        mv "$WORK/renpy-$RENPY_VERSION-sdk" "$WORK/sdk"
        RENPY="$WORK/sdk/renpy.sh"
        ;;
    *)
        echo "Unsupported OS. On Windows, build with the Ren'Py Launcher (see Ren'Py/README.md)."
        exit 1
        ;;
esac

echo "Building..."
"$RENPY" "$WORK/sdk/launcher" distribute "$PROJECT" \
    --package market --format directory --no-update --destination "$WORK/dists" > "$WORK/build.log" 2>&1 \
    || { tail -20 "$WORK/build.log"; exit 1; }

rm -rf "$OUT"
mkdir -p "$(dirname "$OUT")"
ditto "$WORK/dists/END_GAME-1.0-market" "$OUT" 2>/dev/null || cp -R "$WORK/dists/END_GAME-1.0-market" "$OUT"

# The build compiles files into the project folder; they are not sources.
rm -rf "$PROJECT/game/cache" "$PROJECT/game/saves"

echo "Done: $OUT"
