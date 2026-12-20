#!/usr/bin/env bash
# Verify one Android signing certificate locally. No network, no key export.
set -euo pipefail
file=${1:?Usage: bash check-key.sh file.jks [alias]}
[[ -f "$file" ]] || { echo "Keystore not found" >&2; exit 1; }
args=(-alias settingsplus)
if [[ $# -ge 2 ]]; then args=(-alias "$2"); fi
expected=b05da421ac41ef786545c18fc7bacf2337115906a72cd42ad82122a8f96f543e
cert=$(keytool -exportcert -keystore "$file" "${args[@]}" | openssl x509 -inform der -noout -fingerprint -sha256)
fp=$(printf '%s' "${cert#*=}" | tr -d ':' | tr A-F a-f)
printf 'SHA-256 %s\n' "$fp"
if [[ "$fp" == "$expected" ]]; then echo "Certificat compatible avec la L13"; else echo "Certificat différent de la L13"; exit 1; fi
