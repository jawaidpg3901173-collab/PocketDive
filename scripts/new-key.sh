#!/bin/sh
# Create the release signing key that scripts/release.sh expects.
# Back up the whole key folder: updates must be signed with the same key.
set -eu
keydir=${POCKETDIVE_KEY_DIR:-"$HOME/.local/share/pocketdive"}
store="$keydir/release.p12"
if [ -e "$store" ]; then
    echo "$store already exists. Keep using it, or move it away first." >&2
    exit 1
fi
mkdir -p "$keydir"
chmod 700 "$keydir"
umask 077
password=$(od -An -N24 -tx1 /dev/urandom | tr -d ' \n')
printf '%s\n' "$password" > "$keydir/password"
keytool -genkeypair -storetype PKCS12 -keystore "$store" -alias pocketdive \
    -keyalg RSA -keysize 4096 -validity 10000 \
    -storepass "$password" -keypass "$password" -dname "CN=Axiroid, O=Axiroid"
echo "Created $store and $keydir/password. Back up both somewhere safe."
