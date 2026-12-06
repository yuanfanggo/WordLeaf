#!/usr/bin/env bash
set -euo pipefail
: "${SIGNING_STORE:?Missing signing keystore}"
: "${SIGNING_PASS_FILE:?Missing signing password file}"
build=$(mktemp -d)
trap 'rm -rf "$build"' EXIT
cp -R assets "$build/assets"
python3 - "$build/assets/sentence-endpoint.txt" <<'PYTHON'
import os, sys
from urllib.parse import urlsplit
from pathlib import Path
url = os.environ.get("WORDLEAF_API_URL", "")
parsed = urlsplit(url)
if parsed.scheme != "https" or not parsed.hostname or parsed.username or parsed.password or parsed.query or parsed.fragment or any(c.isspace() for c in url):
    raise SystemExit("Set WORDLEAF_API_URL to the public HTTPS sentence endpoint")
Path(sys.argv[1]).write_text(url + "\n")
PYTHON
aapt package -f -M AndroidManifest.xml -I /usr/share/android-framework-res/framework-res.apk -S res -A "$build/assets" -F "$build/app.apk"
smali assemble smali -o "$build/classes.dex"
(cd "$build" && zip -q app.apk classes.dex)
apksigner sign --ks "$SIGNING_STORE" --ks-key-alias wordleaf --ks-pass "file:$SIGNING_PASS_FILE" --out "$build/WordLeaf.apk" "$build/app.apk"
apksigner verify --verbose --print-certs "$build/WordLeaf.apk" > "$build/certificate"
if [[ -n "${EXPECTED_SIGNER:-}" ]]; then
  grep -Fx "Signer #1 certificate SHA-256 digest: $EXPECTED_SIGNER" "$build/certificate"
fi
cp "$build/WordLeaf.apk" WordLeaf.apk
