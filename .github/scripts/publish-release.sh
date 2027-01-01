#!/usr/bin/env bash
# Called under the repository-wide publication lock.
set -euo pipefail

docker buildx imagetools inspect --raw "$IMAGE:$TAG" |
  jq -e '[.manifests[].platform | select(.os == "linux") | .architecture] |
    contains(["amd64", "arm64"])'
[[ "$(git rev-parse "refs/tags/$TAG^{commit}")" == "$(gh api "repos/$GH_REPO/commits/$TAG" --jq .sha)" ]]

# Compare versions, not publication dates. Repairing an older release must
# leave both GitHub's latest release and Docker's latest tag alone.
stable=$(gh api --paginate "repos/$GH_REPO/releases?per_page=100" --jq '
  .[] | select(.draft == false and .prerelease == false) | .tag_name |
  select(test("^v[0-9]+[.][0-9]+[.][0-9]+$"))')
newest=$(printf '%s\n' "$TAG" "$stable" | sort -V | tail -1)
latest=false
if [[ "$TAG" == "$newest" ]]; then
  latest=true
fi
draft=$(gh release view "$TAG" --json isDraft --jq .isDraft)
if [[ "$draft" == true ]]; then
  gh release edit "$TAG" --verify-tag --draft=false --latest="$latest"
fi
if [[ "$latest" == true ]]; then
  docker buildx imagetools create --tag "$IMAGE:latest" "$IMAGE:$TAG"
fi
