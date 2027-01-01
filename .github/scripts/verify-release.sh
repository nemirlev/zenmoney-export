#!/usr/bin/env bash
# The publication code comes from main. Build only a tagged commit that passed main CI.
set -euo pipefail

[[ "$TAG" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]
sha=$(git rev-parse --verify "refs/tags/$TAG^{commit}")
if [[ -n "${EXPECTED_SHA:-}" && "$sha" != "$EXPECTED_SHA" ]]; then
  echo "Release Please and $TAG point to different commits" >&2
  exit 1
fi
git merge-base --is-ancestor "$sha" origin/main
git show "$sha:.release-please-manifest.json" |
  jq -e --arg version "${TAG#v}" '.["."] == $version'
gh release view "$TAG" --json tagName,isPrerelease,targetCommitish |
  jq -e --arg tag "$TAG" --arg sha "$sha" '
    .tagName == $tag and (.isPrerelease | not) and
    (.targetCommitish == $sha or .targetCommitish == "main")'

run_id=$(gh api "repos/$GH_REPO/actions/workflows/ci.yml/runs?branch=main&event=push&head_sha=$sha" |
  jq -er --arg sha "$sha" --arg repo "$GH_REPO" '.workflow_runs[0] |
    select(.head_sha == $sha and .head_repository.full_name == $repo and
           .event == "push" and .head_branch == "main" and .conclusion == "success") |
    .id') || {
      echo "Missing successful main CI for $TAG ($sha)" >&2
      exit 1
    }
echo "run_id=$run_id" >> "$GITHUB_OUTPUT"
