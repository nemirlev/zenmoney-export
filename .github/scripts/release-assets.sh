#!/usr/bin/env bash
# Keep existing assets intact. Upload the checksum file only after all archives.
set -euo pipefail

version=${TAG#v}
archives=(
  zenexport_"$version"_{darwin,linux}_{amd64,arm64}.tar.gz
  zenexport_"$version"_windows_{amd64,arm64}.zip
)
dist="$PWD/source/dist"
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT

(cd "$dist" && sha256sum --check checksums.txt)
existing=$(gh release view "$TAG" --json assets --jq '.assets[].name')
missing=()
for file in "${archives[@]}" checksums.txt; do
  if grep -Fxq "$file" <<< "$existing"; then
    gh release download "$TAG" --pattern "$file" --dir "$stage"
  elif [[ "$file" != checksums.txt ]]; then
    cp "$dist/$file" "$stage/$file"
    missing+=("$stage/$file")
  fi
done

# A retry can combine previously uploaded files with newly built ones. Never
# silently change a published checksum, even if the build environment changed.
(cd "$stage" && sha256sum "${archives[@]}") > "$stage/expected"
if [[ -f "$stage/checksums.txt" ]]; then
  diff -u "$stage/checksums.txt" "$stage/expected"
fi
if (( ${#missing[@]} )); then
  gh release upload "$TAG" "${missing[@]}"
fi
if [[ ! -f "$stage/checksums.txt" ]]; then
  mv "$stage/expected" "$stage/checksums.txt"
  gh release upload "$TAG" "$stage/checksums.txt"
fi
