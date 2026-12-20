#!/bin/bash
# usage: KEYSTORE=/path/key.jks KS_PASS=... [KEY_PASS=...] scripts/sign.sh [out.apk]
# The signing key is NOT in this archive. Updating over the installed L13 requires the ORIGINAL test key
# (certificate SHA-256 b05da421ac41ef786545c18fc7bacf2337115906a72cd42ad82122a8f96f543e, CN=TEST ONLY).
# With any other key the APK installs only after uninstalling the old one.
set -euo pipefail
. "$(dirname "$0")/env.sh"
: "${KEYSTORE:?set KEYSTORE}"; : "${KS_PASS:?set KS_PASS}"
OUT="${1:-$WORK/JMGO_SettingsPlus_L13_signed.apk}"
export KEY_PASS="${KEY_PASS:-$KS_PASS}"
apksigner sign --ks "$KEYSTORE" --ks-pass env:KS_PASS --key-pass env:KEY_PASS --out "$OUT" "$WORK/L13_aligned.apk"
apksigner verify -v --print-certs "$OUT" | grep -E "^Verifies|v[123] scheme.*true|certificate SHA-256"
sha256sum "$OUT"
