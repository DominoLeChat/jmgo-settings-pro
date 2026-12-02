# Sourced by setup.sh and build.sh: pin the build environment (JDK 17, UTF-8 locale and file encoding).
# Why: apktool writes float constants as smali comments using Java's Float.toString, whose output changed
# in JDK 19 (JDK-4511638). Decoding the stock APK with JDK 21 gives, in smali/com/jmgo/setting/SettingService.smali,
#   "# 3.3229018E9f" instead of "# 3.32290176E9f"  => checkpoint 1 fails (the dex is unchanged).
# The checkpoints were produced with JDK 17. Locale (C.UTF-8 vs POSIX) was tested and makes no difference.
jdk17_find() {
  local d
  for d in "${JDK17_HOME:-}" /usr/lib/jvm/java-17-openjdk-* /usr/lib/jvm/temurin-17* /usr/lib/jvm/jdk-17*; do
    [ -n "$d" ] && [ -x "$d/bin/java" ] && [ -x "$d/bin/javac" ] && { echo "$d"; return 0; }
  done
  return 1
}
jdk_major() { # prints the major version of the java binary given as $1
  "$1" -version 2>&1 | sed -n -e 's/.*version "\([0-9]*\)[."].*/\1/p' -e 's/^javac \([0-9]*\)[.].*/\1/p' | head -1
}
pin_env() {
  local j
  j="$(jdk17_find)" || { echo "ERROR: JDK 17 not found (/usr/lib/jvm/java-17-openjdk-*). Run ./setup.sh (installs openjdk-17-jdk-headless). JDK 21+ is NOT accepted: it changes the decoded smali and breaks the 1:1 checkpoints." >&2; return 1; }
  export JAVA_HOME="$j" PATH="$j/bin:$PATH" LC_ALL=C.UTF-8 LANG=C.UTF-8
  case " ${JAVA_TOOL_OPTIONS:-} " in *" -Dfile.encoding=UTF-8 "*) ;; *) export JAVA_TOOL_OPTIONS="${JAVA_TOOL_OPTIONS:+$JAVA_TOOL_OPTIONS }-Dfile.encoding=UTF-8";; esac
  hash -r
  local b v
  for b in java javac; do
    v="$(jdk_major "$(command -v $b)")"
    [ "$v" = 17 ] || { echo "ERROR: '$b' on PATH is $(command -v $b) (JDK $v), JDK 17 required." >&2; return 1; }
  done
  echo "env: JDK 17 ($JAVA_HOME), LC_ALL=$LC_ALL, file.encoding=UTF-8"
}
