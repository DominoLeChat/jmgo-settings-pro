#!/usr/bin/env bash
# Workbench setup (< 5 min). Delegates to the public setup (JDK 17, zipalign, apksigner, aapt, apktool, r8, android.jar; all SHA-256 verified).
# Network domains required: deb.debian.org (or archive.ubuntu.com), github.com, objects.githubusercontent.com,
#   release-assets.githubusercontent.com, dl.google.com, maven.google.com.
# public/setup.sh installs JDK 17 even if another JDK exists, makes it the default (update-alternatives) and stops
# if java/javac are not 17: a JDK 21 decode breaks checkpoint 1 (see tools_env.sh).
set -euo pipefail
H="$(cd "$(dirname "$0")" && pwd)"
(cd "$H/public" && ./setup.sh)
. "$H/tools_env.sh"; pin_env
