#!/bin/bash
# Static checks on an APK (default: the shipped L13). Decodes it, then runs the link/type/manifest/switch/res/asset verifiers.
# usage: scripts/check.sh [apk]
set -uo pipefail
. "$(dirname "$0")/env.sh"
APK="${1:-$ROOT/out/JMGO_SettingsPlus_L13.apk}"; S="$ROOT/scripts"; C="$WORK/chk"
rm -rf "$C"; mkdir -p "$C"
java -Djava.io.tmpdir="$JTMP" -jar "$APKTOOL" d -f --frame-path "$FRAME_PATH" -o "$C/dec" "$APK" > "$C/decode.log" 2>&1 || { tail -5 "$C/decode.log"; exit 1; }
cd "$C"
python3 -I $S/K4/verify.py dec 100000 > link.txt 2>&1; head -1 link.txt
python3 -I $S/K4/verify_types.py dec 100000 > types.txt 2>&1; head -1 types.txt
echo -n "new link errors vs L4 baseline: "; diff <(tail -n +2 $ROOT/baselines/L4_link.txt|sort) <(tail -n +2 link.txt|sort) | grep -c '^>' || true
echo -n "new type errors vs L4 baseline: "; diff <(grep -v "^classes" $ROOT/baselines/L4_types.txt|sort -u) <(grep -v "^classes" types.txt|sort -u) | grep -c '^>' || true
python3 -I $S/L1/verify_manifest.py dec | sed -n 1p
# switch audit needs a reference tree (decoded L2 APK, not shipped): optional
if [ -n "${SWITCH_REF:-}" ] && [ -d "$SWITCH_REF" ]; then python3 -I $S/L1/verify_switch2.py dec "$SWITCH_REF" 2>&1 | tail -1; else echo "switch audit skipped (set SWITCH_REF=<decoded L2 tree>)"; fi
python3 -I $S/L1/verify_res.py dec | head -1
python3 -I $S/L1/verify_assets.py dec | head -1
