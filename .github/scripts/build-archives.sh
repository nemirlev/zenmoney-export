#!/usr/bin/env bash
# Build the final archives before Release Please creates the remote tag.
set -euo pipefail

goreleaser check
version=$(jq -er '.["."]' .release-please-manifest.json)
tag="v$version"
[[ "$tag" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]
tag_sha=$(git rev-parse --verify --quiet "refs/tags/$tag^{commit}" || true)
if [[ "$GITHUB_EVENT_NAME" == push && "$GITHUB_REF" == refs/heads/main &&
      ( -z "$tag_sha" || "$tag_sha" == "$GITHUB_SHA" ) ]]; then
  # Only the disposable CI checkout sees this tag. Reruns may already have it.
  if [[ -z "$tag_sha" ]]; then
    git tag "$tag" "$GITHUB_SHA"
  fi
  GORELEASER_CURRENT_TAG="$tag" goreleaser release --clean --skip=publish
  echo "tag=$tag" >> "$GITHUB_OUTPUT"
else
  goreleaser release --snapshot --clean
fi

cd dist
test "$(wc -l < checksums.txt)" -eq 6
sha256sum --check checksums.txt
