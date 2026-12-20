#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
sha256sum --quiet -c inputs.sha256
for name in apktool_3.0.3.jar android-34.jar r8-8.0.40.jar; do
  cat chunks/"$name".?? > "tools/$name.tmp"
  mv "tools/$name.tmp" "tools/$name"
done
if [[ ! -e src ]]; then
  temp=$(mktemp -d .unpack.XXXXXXXX)
  trap 'rm -rf "$temp"' EXIT
  cat chunks/source.tar.xz.?? | tar -xJf - -C "$temp"
  mv "$temp/src" src
fi
echo "Source available in src/. Commit changes in overrides/ or use the expanded Git bundle."
