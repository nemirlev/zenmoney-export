#!/usr/bin/env bash
# Copy just the executable for each platform into a minimal BuildKit context.
set -euo pipefail

for arch in amd64 arm64; do
  mkdir -p "image/$arch"
  tar -xOzf "$1"/zenexport_*_linux_"$arch".tar.gz zenexport > "image/$arch/zenexport"
  test -s "image/$arch/zenexport"
done
