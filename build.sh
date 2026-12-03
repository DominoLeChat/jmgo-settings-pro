#!/usr/bin/env bash
# PRIVATE full pipeline: ORIGINAL stock APK -> layer 2 (community mod delta) -> layer 3 (maintainer work) -> signed APK identical 1:1 to L11.
#   ./build.sh [--stock APK] [--out DIR] [--tree-only] [--reference L11.apk]
# Checkpoints (hash lists) stop the build at the first deviation: no silent drift.
set -euo pipefail
H="$(cd "$(dirname "$0")" && pwd)"
. "$H/tools_env.sh"; pin_env   # JDK 17 + C.UTF-8 + file.encoding=UTF-8, stops if JDK 17 is absent (JDK 21 breaks checkpoint 1)
STOCK_SHA256=47ccbf02ca7f748c5b58c4da077cdd98eb33b021eeb21669007102708f8f4cc6   # JmGOSetting_OS8.0.apk 8.1.1158, firmware 1.1.52.6
STOCK="$H/inputs/stock/JmGOSetting_OS8.0.apk"; OUT="$H/out"; TREE_ONLY=0; REF=""
while [ $# -gt 0 ]; do case "$1" in --stock) STOCK="$2"; shift 2;; --out) OUT="$2"; shift 2;; --tree-only) TREE_ONLY=1; shift;; --reference) REF="$2"; shift 2;; *) echo "unknown $1" >&2; exit 2;; esac; done
GOT=$(sha256sum "$STOCK" | cut -d' ' -f1)
if [ "$GOT" != "$STOCK_SHA256" ]; then echo "STOCK MISMATCH: $GOT (expected $STOCK_SHA256). This pipeline is pinned to stock 8.1.1158 / firmware 1.1.52.6; see PIPELINE_FEASIBILITY.md section C." >&2; exit 1; fi
T="$H/public/tools"; [ -f "$T/apktool_3.0.3.jar" ] || { echo "run ./setup.sh first" >&2; exit 1; }
mkdir -p "$OUT/tmp"; AT="java -Dfile.encoding=UTF-8 -Djava.io.tmpdir=$OUT/tmp -jar $T/apktool_3.0.3.jar"; L2="$OUT/layer2_tree"; rm -rf "$L2"
echo "[L1] decode ORIGINAL stock (layer 1 = vendor code)"; $AT d -f --frame-path "$H/inputs/frameworks" -o "$L2" "$STOCK" >"$OUT/decode.log" 2>&1; rm -rf "$L2/build" "$L2/original"
echo "[L2] apply community-mod delta: delete $(wc -l < "$H/layer2/delete.txt") files, patch, copy added/binary"
while read -r f; do [ -n "$f" ] && rm -f "$L2/$f"; done < "$H/layer2/delete.txt"
( cd "$L2" && GIT_CEILING_DIRECTORIES="$OUT" git apply --unidiff-zero -p1 "$H/layer2/modify.patch" )
cp -a "$H/layer2/files/." "$L2/"
echo "[checkpoint 1] tree after layer 2 must equal the community mod's decoded tree"
"$H/tools_hashtree.sh" "$L2" | diff <(zcat "$H/checkpoints/layer2_output_tree.sha256.gz") - >"$OUT/cp1.diff" && echo "  OK: identical (17 517 files)" || { echo "  FAIL: see $OUT/cp1.diff" >&2; head "$OUT/cp1.diff" >&2; exit 1; }
echo "[L3] maintainer layer (public repo + private overlay)"
ARGS=(--from-tree "$L2" --overlay "$H/inputs/overlay" --frameworks "$H/inputs/frameworks" --out "$OUT/l3"); [ "$TREE_ONLY" = 1 ] && ARGS+=(--tree-only)
"$H/public/apply.sh" "${ARGS[@]}"
echo "[checkpoint 2] final tree must equal L11's source tree"
"$H/tools_hashtree.sh" "$OUT/l3/tree" | diff <(zcat "$H/checkpoints/L11_tree.sha256.gz") - >"$OUT/cp2.diff" && echo "  OK: identical (17 462 files)" || { echo "  FAIL: see $OUT/cp2.diff" >&2; head "$OUT/cp2.diff" >&2; exit 1; }
[ "$TREE_ONLY" = 1 ] && exit 0
APK="$(ls "$OUT"/l3/JMGO_SettingsPlus_*.apk)"
echo "[checkpoint 3] APK entries (signature aside) must equal L11's"
# exit status checked explicitly (no pipe): any differing/missing/extra entry fails the build
if python3 -I "$H/tools_compare_apk.py" "$APK" <(zcat "$H/checkpoints/L11_apk_entries.sha256.gz") >"$OUT/cp3.diff" 2>&1; then
  echo "  OK: identical ($(head -1 "$OUT/cp3.diff"))"
else echo "  FAIL: see $OUT/cp3.diff" >&2; head -25 "$OUT/cp3.diff" >&2; exit 1; fi
if [ -n "$REF" ]; then
  echo "[checkpoint 3b] APK entries must equal the reference APK $REF"
  if python3 -I "$H/tools_compare_apk.py" "$APK" "$REF" >"$OUT/cp3ref.diff" 2>&1; then echo "  OK: identical ($(head -1 "$OUT/cp3ref.diff"))"
  else echo "  FAIL: see $OUT/cp3ref.diff" >&2; head -25 "$OUT/cp3ref.diff" >&2; exit 1; fi
fi
# reached only if checkpoints 1, 2 and 3 (and 3b if --reference) all passed
echo "RESULT: 1:1 reproduction confirmed. APK: $APK"
