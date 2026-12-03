# Sourced by setup.sh and build.sh: pin the build environment (JDK 17, UTF-8 locale and file encoding).
# Single source of truth: public/tools/jdk17.sh (see public/README.md "Why JDK 17").
# Why: decoding the stock APK with JDK 21 writes "# 3.3229018E9f" instead of "# 3.32290176E9f" in
# smali/com/jmgo/setting/SettingService.smali (Float.toString changed in JDK 19) => checkpoint 1 fails.
. "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/public/tools/jdk17.sh"
pin_env() { pin_jdk17; }
