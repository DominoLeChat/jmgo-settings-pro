#!/bin/bash
# Rebuild JMGO Settings+ L13 from src/ + java/. Output: $WORK/L13_aligned.apk (zipaligned, UNSIGNED)
# then run scripts/sign.sh to sign it. Requires: java 17, javac, zip, zipalign (see docs/DEPENDENCIES.md)
set -euo pipefail
. "$(dirname "$0")/env.sh"
rm -f "$WORK/L13_aligned.apk" "$WORK/L13_unsigned.apk"
B="$WORK/build"; rm -rf "$B"; mkdir -p "$B/cls" "$B/dex" "$B/pk" "$B/src"
# 1) Java sources (MQTT + GamingDbl) -> classes7.dex   (javac Java 8 target -> D8, min-api 21)
mapfile -d "" files < <(find "$ROOT/java" -name "*.java" -print0 | sort -z)
javac -encoding UTF-8 -source 8 -target 8 -Xlint:-options -cp "$ANDROID_JAR" -d "$B/cls" "${files[@]}"
(cd "$B/cls" && jar cf ../app.jar .)
java -cp "$R8" com.android.tools.r8.D8 --release --min-api 21 --lib "$ANDROID_JAR" --output "$B/dex" "$B/app.jar"
# 2) smali/resources -> APK. apktool works on a copy so src/ stays untouched.
cp -a "$ROOT/src/." "$B/src/"
cp -a "$ROOT/overrides/." "$B/src/"
rm -f "$B/src/.gitkeep"
java -Djava.io.tmpdir="$JTMP" -jar "$APKTOOL" b --frame-path "$FRAME_PATH" -o "$WORK/L13_unsigned.apk" "$B/src"
# 3) add the javac/D8 dex as classes7.dex, STORED (as in the original build), then align
cp "$B/dex/classes.dex" "$B/pk/classes7.dex"
(cd "$B/pk" && zip -q -0 "$WORK/L13_unsigned.apk" classes7.dex)
zipalign -f -p 4 "$WORK/L13_unsigned.apk" "$WORK/L13_aligned.apk"
zipalign -c -p 4 "$WORK/L13_aligned.apk"
echo "built: $WORK/L13_aligned.apk (unsigned)"
