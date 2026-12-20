#!/bin/bash
# Rebuild JMGO Setting Pro from src/ + java/. Output: $WORK/JMGO-Setting-Pro.apk (zipaligned, UNSIGNED)
# Sign locally with scripts/sign-local.sh. Requires JDK 17, zip and Android build-tools.
set -euo pipefail
. "$(dirname "$0")/env.sh"
rm -f "$WORK/JMGO-Setting-Pro.apk" "$WORK/unaligned.apk"
[[ "$WORK" == "$ROOT/work" ]] || { echo "Use the default work directory"; exit 1; }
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
python3 -I "$ROOT/scripts/brand.py" "$B/src"
java -Djava.io.tmpdir="$JTMP" -jar "$APKTOOL" b --frame-path "$FRAME_PATH" -o "$WORK/unaligned.apk" "$B/src"
# 3) add the javac/D8 dex as classes7.dex, STORED (as in the original build), then align
cp "$B/dex/classes.dex" "$B/pk/classes7.dex"
(cd "$B/pk" && zip -q -0 "$WORK/unaligned.apk" classes7.dex)
zipalign -f -p 4 "$WORK/unaligned.apk" "$WORK/JMGO-Setting-Pro.apk"
zipalign -c -p 4 "$WORK/JMGO-Setting-Pro.apk"
echo "built: $WORK/JMGO-Setting-Pro.apk (unsigned)"
