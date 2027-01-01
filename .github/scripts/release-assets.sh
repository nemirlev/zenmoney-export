#!/usr/bin/env bash
# Keep existing assets intact. Upload the checksum file only after all archives.
set -euo pipefail

version=${TAG#v}
archives=(
  zenexport_"$version"_{darwin,linux}_{amd64,arm64}.tar.gz
  zenexport_"$version"_windows_{amd64,arm64}.zip
)
ci_dist="$PWD/dist"
stage="$PWD/assets"

restore() {
  mkdir "$stage"
  local existing file complete=true
  local patterns=()
  existing=$(gh release view "$TAG" --json assets --jq '.assets[].name')
  for file in "${archives[@]}" checksums.txt; do
    if grep -Fxq "$file" <<< "$existing"; then
      patterns+=(--pattern "$file")
    else
      complete=false
    fi
  done
  if (( ${#patterns[@]} )); then
    gh release download "$TAG" --dir "$stage" "${patterns[@]}"
  fi

  # A complete release is sufficient even after Actions artifacts expire.
  if [[ "$complete" == true ]]; then
    return
  fi

  local name="release-$TAG"
  if [[ "$GITHUB_EVENT_NAME" == workflow_dispatch ]]; then
    local count
    count=$(gh api "repos/$GH_REPO/actions/runs/$CI_RUN_ID/artifacts?name=$name" \
      --jq '[.artifacts[] | select(.expired == false)] | length')
    if [[ "$count" == 0 ]]; then
      git worktree add --detach source "refs/tags/$TAG"
      echo 'rebuild=true' >> "$GITHUB_OUTPUT"
      return
    fi
  fi
  gh run download "$CI_RUN_ID" --name "$name" --dir "$ci_dist"
}

upload() {
  local file dist="$ci_dist"
  local missing=()
  if [[ "${REBUILD:-}" == true ]]; then
    # In a recovery build, previously uploaded archives can differ (timestamps).
    dist="$PWD/source/dist"
    (cd "$dist" && sha256sum "${archives[@]}") | diff -u "$dist/checksums.txt" -
  fi
  for file in "${archives[@]}"; do
    if [[ ! -f "$stage/$file" ]]; then
      cp "$dist/$file" "$stage/$file"
      missing+=("$stage/$file")
    fi
  done

  # Hash only the six expected names. Verify the exact bytes that will be
  # published and packaged in Docker, including any previously uploaded files.
  (cd "$stage" && sha256sum "${archives[@]}") > "$stage/expected"
  if [[ -d "$ci_dist" ]]; then
    diff -u "$ci_dist/checksums.txt" "$stage/expected"
  fi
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
}

case "$1" in
  restore) restore ;;
  upload) upload ;;
  *) exit 1 ;;
esac
