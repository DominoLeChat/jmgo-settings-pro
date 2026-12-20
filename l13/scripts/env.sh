# Sourced by the other scripts. Paths are relative to the archive root; override with env vars.
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export ROOT
export APKTOOL="${APKTOOL:-$ROOT/tools/apktool_3.0.3.jar}"
export R8="${R8:-$ROOT/tools/r8-8.0.40.jar}"
export ANDROID_JAR="${ANDROID_JAR:-$ROOT/tools/android-34.jar}"
export FRAME_PATH="${FRAME_PATH:-$ROOT/frameworks}"      # contains 1.apk (firmware framework-res)
export WORK="${WORK:-$ROOT/work}"                         # scratch/build output (created on demand)
mkdir -p "$WORK/tmp"
export JTMP="$WORK/tmp"                                   # java.io.tmpdir for apktool
