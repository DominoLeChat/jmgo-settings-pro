#!/usr/bin/env bash
# Workbench setup (< 5 min). Delegates to the public setup (JDK 17, zipalign, apksigner, aapt, apktool, r8, android.jar; all SHA-256 verified).
# Network domains required: deb.debian.org (or archive.ubuntu.com), github.com, objects.githubusercontent.com,
#   release-assets.githubusercontent.com, dl.google.com, maven.google.com.
# Also pins JDK 17 as the system default: a JDK 21 decode breaks checkpoint 1 (see tools_env.sh).
set -euo pipefail
H="$(cd "$(dirname "$0")" && pwd)"
SUDO=""; [ "$(id -u)" -ne 0 ] && SUDO="sudo"
. "$H/tools_env.sh"
# public/setup.sh skips the JDK install when any javac (e.g. a preinstalled JDK 21) exists: install JDK 17 explicitly.
if ! jdk17_find >/dev/null; then
  $SUDO apt-get update -qq
  $SUDO apt-get install -y --no-install-recommends openjdk-17-jdk-headless
fi
J="$(jdk17_find)"
if command -v update-alternatives >/dev/null; then
  for b in java javac; do
    if update-alternatives --list "$b" 2>/dev/null | grep -qx "$J/bin/$b"; then $SUDO update-alternatives --set "$b" "$J/bin/$b" >/dev/null; fi
  done
fi
pin_env
(cd "$H/public" && ./setup.sh)
