#!/usr/bin/env bash
# Negative test: a deliberate change MUST make build.sh fail at the expected checkpoint, show the difference,
# and never print "RESULT: 1:1 reproduction confirmed". Works on a throw-away copy; the repository is never touched.
#   ./tools_test_negative.sh [cp1|cp2|cp3|all]   (default: all)
#   cp1: edit a layer-2 file (layer2/files)    -> checkpoint 1 must fail
#   cp2: edit a private overlay file           -> checkpoint 2 must fail
#   cp3: add a class to the MQTT Java sources (outside the tree, changes only the APK) -> checkpoint 3 must fail
set -euo pipefail
H="$(cd "$(dirname "$0")" && pwd)"
MODES=("${1:-all}"); [ "${MODES[0]}" = all ] && MODES=(cp1 cp2 cp3)
[ -f "$H/public/tools/apktool_3.0.3.jar" ] || { echo "run ./setup.sh first" >&2; exit 1; }
before="$(cd "$H" && git status --porcelain --untracked-files=no && git diff HEAD | sha256sum)"
RC=0
for m in "${MODES[@]}"; do
  W="$H/out/negtest_$m"; rm -rf "$W"; mkdir -p "$W"
  # working copy (out/ and .git excluded)
  (cd "$H" && tar --exclude=./out --exclude=./.git -cf - .) | (cd "$W" && tar -xf -)
  case "$m" in
    cp1) F=layer2/files/res/values/strings.xml; [ -f "$W/$F" ] || F="$(cd "$W" && find layer2/files -name '*.xml' | sort | head -1)"
         echo "<!-- negative test -->" >> "$W/$F"; EXP="checkpoint 1";;
    cp2) F=inputs/overlay/assets/lensAuto.json; echo " " >> "$W/$F"; EXP="checkpoint 2";;
    cp3) F=public/src/java/com/jmgo/setting/mqtt/Cmds.java; printf '\nclass NegativeTestMarker {}\n' >> "$W/$F"; EXP="checkpoint 3";;
    *) echo "unknown mode $m" >&2; exit 2;;
  esac
  echo "== [$m] modified $F, expecting failure at $EXP"
  set +e; "$W/build.sh" --out "$W/out" >"$W/build.out" 2>&1; rc=$?; set -e
  last_cp="$(grep -o '^\[checkpoint [0-9]' "$W/build.out" | tail -1 | tr -d '[')"
  if [ $rc -ne 0 ] && grep -q "FAIL: see" "$W/build.out" && [ "$last_cp" = "$EXP" ] \
     && ! grep -q "RESULT: 1:1 reproduction confirmed" "$W/build.out"; then
    echo "  PASS: build exit=$rc, failed at $last_cp; difference shown:"; sed -n '/FAIL: see/,$p' "$W/build.out" | head -8 | sed 's/^/    /'
  else
    echo "  NEGATIVE TEST FAILED: exit=$rc, last checkpoint='$last_cp' (expected '$EXP'). Output:" >&2; tail -15 "$W/build.out" >&2; RC=1
  fi
  rm -rf "$W"   # restore: discard the modified copy
done
after="$(cd "$H" && git status --porcelain --untracked-files=no && git diff HEAD | sha256sum)"
[ "$before" = "$after" ] && echo "repository untouched: OK" || { echo "ERROR: repository changed during the test" >&2; RC=1; }
[ $RC = 0 ] && echo "NEGATIVE TESTS: all passed" || echo "NEGATIVE TESTS: FAILED" >&2
exit $RC
