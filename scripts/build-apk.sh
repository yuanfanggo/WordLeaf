#!/usr/bin/env bash
set -euo pipefail
: "${SIGNING_STORE:?Missing signing keystore}"
: "${SIGNING_PASS_FILE:?Missing signing password file}"
build=$(mktemp -d)
trap 'rm -rf "$build"' EXIT
aapt package -f -M AndroidManifest.xml -I /usr/share/android-framework-res/framework-res.apk -S res -A assets -F "$build/app.apk"
smali assemble smali -o "$build/classes.dex"
(cd "$build" && zip -q app.apk classes.dex)
apksigner sign --ks "$SIGNING_STORE" --ks-key-alias wordleaf --ks-pass "file:$SIGNING_PASS_FILE" --out "$build/WordLeaf.apk" "$build/app.apk"
apksigner verify --verbose --print-certs "$build/WordLeaf.apk" > "$build/certificate"
if [[ -n "${EXPECTED_SIGNER:-}" ]]; then
  grep -Fx "Signer #1 certificate SHA-256 digest: $EXPECTED_SIGNER" "$build/certificate"
fi
cp "$build/WordLeaf.apk" WordLeaf.apk
