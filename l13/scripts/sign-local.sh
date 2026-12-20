#!/usr/bin/env bash
# Run only on a trusted local machine with Android build-tools on PATH.
set -euo pipefail
: "${KEYSTORE:?Set KEYSTORE to the original JKS path}"
in=${1:?Pass the unsigned APK path}
out=${2:?Pass a new signed APK path}
[[ ! -e "$out" && -f "$in" ]] || exit 1
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
zipalign -c -p 4 "$in"
apksigner sign --ks "$KEYSTORE" --out "$scratch/app.apk" "$in"
apksigner verify --verbose --print-certs "$scratch/app.apk" > "$scratch/verify"
grep -Fx 'Signer #1 certificate SHA-256 digest: b05da421ac41ef786545c18fc7bacf2337115906a72cd42ad82122a8f96f543e' "$scratch/verify"
cp -n "$scratch/app.apk" "$out"
shasum -a 256 "$out"
