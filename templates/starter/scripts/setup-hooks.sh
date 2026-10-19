#!/usr/bin/env sh
# Point git at this repo's hooks. Run once per clone.
set -eu
root="$(cd "$(dirname "$0")/.." && pwd)"
git -C "$root" config core.hooksPath .githooks
echo "hooks on: $root/.githooks"
