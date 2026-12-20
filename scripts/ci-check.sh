#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "$0")/env.sh"
C="$WORK/ci"; S="$ROOT/scripts"
mkdir -p "$C"
java -Djava.io.tmpdir="$JTMP" -jar "$APKTOOL" d -f --frame-path "$FRAME_PATH" -o "$C/dec" "$WORK/JMGO-Setting-Pro.apk"
cd "$C"
python3 -I "$S/K4/verify.py" dec 100000 > link.txt
python3 -I "$S/K4/verify_types.py" dec 100000 > types.txt
for k in link types; do
  head -1 "$k.txt"
  LC_ALL=C comm -13 <(tail -n +2 "$ROOT/baselines/$k.txt" | LC_ALL=C sort -u) <(tail -n +2 "$k.txt" | LC_ALL=C sort -u) > "$k.new"
  if [[ -s "$k.new" ]]; then head "$k.new"; exit 1; fi
done
python3 -I "$S/L1/verify_manifest.py" dec > manifest.txt
grep -F 'classes missing: []' manifest.txt
python3 -I "$S/L1/verify_res.py" dec
python3 -I "$S/L1/verify_assets.py" dec
