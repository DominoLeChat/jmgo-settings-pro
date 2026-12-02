#!/usr/bin/env bash
# Workbench setup (< 5 min). Delegates to the public setup (JDK 17, zipalign, apksigner, aapt, apktool, r8, android.jar; all SHA-256 verified).
# Network domains required: deb.debian.org (or archive.ubuntu.com), github.com, objects.githubusercontent.com,
#   release-assets.githubusercontent.com, dl.google.com, maven.google.com.
set -euo pipefail
cd "$(dirname "$0")/public" && ./setup.sh
