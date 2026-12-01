#!/usr/bin/env bash
# Build APK J-TV. Output -> ../release/
# Dung: bash packages/build-apk.sh [debug|release]   (mac dinh debug)
set -euo pipefail

VARIANT="${1:-debug}"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APP_DIR="$ROOT/app"
OUT_DIR="$ROOT/release"
JDK17="/c/Program Files/Eclipse Adoptium/jdk-17"

mkdir -p "$OUT_DIR"

if [ -d "$JDK17" ]; then
  export JAVA_HOME="$JDK17"
fi

case "$VARIANT" in
  debug)   TASK="assembleDebug";   SRC="$APP_DIR/app/build/outputs/apk/debug/app-debug.apk" ;;
  release) TASK="assembleRelease"; SRC="$APP_DIR/app/build/outputs/apk/release/app-release-unsigned.apk" ;;
  *) echo "variant khong hop le: $VARIANT (debug|release)"; exit 1 ;;
esac

echo "[build] variant=$VARIANT  JAVA_HOME=${JAVA_HOME:-he-thong}"
( cd "$APP_DIR" && ./gradlew "$TASK" )

STAMP="$(date +%Y%m%d-%H%M%S)"
DEST="$OUT_DIR/jtv-$VARIANT-$STAMP.apk"
cp "$SRC" "$DEST"
cp "$SRC" "$OUT_DIR/jtv-$VARIANT-latest.apk"

echo "[ok] APK -> $DEST"
echo "[ok] copy -> $OUT_DIR/jtv-$VARIANT-latest.apk"
