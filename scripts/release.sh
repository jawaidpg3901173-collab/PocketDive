#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
: "${ANDROID_HOME:?Set ANDROID_HOME to the Android SDK}"
tools="$ANDROID_HOME/build-tools/37.0.0"
if [ ! -d "$tools" ]; then
    tools="$ANDROID_HOME/build-tools/36.0.0"
fi
if [ ! -x "$tools/zipalign" ] || [ ! -x "$tools/apksigner" ]; then
    echo "Install Android Build Tools 37.0.0 or 36.0.0" >&2
    exit 1
fi
keydir=${POCKETDIVE_KEY_DIR:-"$HOME/.local/share/pocketdive"}
export POCKETDIVE_STORE="$keydir/release.p12"
test -r "$keydir/password" && test -r "$POCKETDIVE_STORE" || {
    echo "Missing signing files in $keydir. Run ./scripts/new-key.sh first." >&2
    exit 1
}
POCKETDIVE_PASSWORD=$(cat "$keydir/password")
export POCKETDIVE_PASSWORD
node --test tests/*.test.mjs
./gradlew testDebugUnitTest lintRelease assembleRelease
out=app/build/outputs/apk/release
apk="$out/app-release.apk"
"$tools/zipalign" -c -P 16 4 "$apk"
"$tools/apksigner" verify --verbose --print-certs "$apk"
cd "$out"
cp app-release.apk pocketdive.apk
shasum -a 256 pocketdive.apk > pocketdive.apk.sha256
shasum -a 256 -c pocketdive.apk.sha256
