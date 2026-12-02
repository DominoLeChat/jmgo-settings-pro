#!/usr/bin/env bash
# Refresh ./public from a checkout of the public repo:  ./sync_public.sh ../jmgo-settings-plus-kd11cn
set -euo pipefail; SRC="${1:?path to public repo}"; rm -rf "$(dirname "$0")/public"; mkdir "$(dirname "$0")/public"
(cd "$SRC" && tar cf - --exclude=.git --exclude=out --exclude=keys --exclude='tools/*.jar' .) | (cd "$(dirname "$0")/public" && tar xf -)
echo "public/ refreshed from $SRC"
