#!/usr/bin/env bash
# Exercise retries offline. The fake clients reject unexpected calls.
set -euo pipefail

scripts="$PWD/.github/scripts"
root=$(mktemp -d)
trap 'rm -rf "$root"' EXIT
cd "$root"
export TAG=v2.2.3 IMAGE=test/zenexport GH_REPO=test/zenexport
export SHA GITHUB_OUTPUT="$root/outputs" GITHUB_EVENT_NAME=workflow_run
git init -q
echo '{".":"2.2.3"}' > .release-please-manifest.json
git add .release-please-manifest.json
git -c user.name=test -c user.email=test@example.com commit -qm release
git tag "$TAG"
git update-ref refs/remotes/origin/main HEAD
SHA=$(git rev-parse HEAD)
mkdir artifact uploaded
for file in zenexport_2.2.3_{darwin,linux}_{amd64,arm64}.tar.gz zenexport_2.2.3_windows_{amd64,arm64}.zip; do
  echo "$file" > "artifact/$file"
done
(cd artifact && sha256sum zenexport* >checksums.txt)

gh() {
  case "$1 $2" in
    "release view")
      local field=$5
      case "$field" in
        assets) ls -1 uploaded ;;
        isDraft) echo true ;;
        tagName,*) echo "{\"tagName\":\"$TAG\",\"targetCommitish\":\"$SHA\",\"isPrerelease\":false}" ;;
        *) return 1 ;;
      esac ;;
    "release download")
      local destination=$5
      shift 5
      while (( $# )); do
        [[ "$1" == --pattern ]] || return 1
        cp "uploaded/$2" "$destination"
        shift 2
      done ;;
    "release upload")
      shift 3
      for file; do
        [[ ! -e "uploaded/${file##*/}" ]] || return 1
        cp "$file" uploaded/
      done ;;
    "release edit") echo "$*" >>events ;;
    "api repos/$GH_REPO/actions/workflows/ci.yml/runs?branch=main&event=push&head_sha=$SHA")
      jq -n --arg sha "${CI_SHA:-$SHA}" --arg repo "${CI_REPO:-$GH_REPO}" \
        '{workflow_runs:[{id:42, head_sha:$sha, head_repository:{full_name:$repo},
          head_branch:"main", event:"push", conclusion:"success"}]}' ;;
    "api repos/$GH_REPO/actions/runs/42/artifacts?name=release-$TAG") echo 0 ;;
    "run download")
      [[ "$3 $4 $5 $6" == "42 --name release-$TAG --dir" ]] || return 1
      cp -r artifact "$7" ;;
    "api repos/$GH_REPO/commits/$TAG") echo "$SHA" ;;
    "api --paginate") echo "$STABLE" ;;
    *) return 1 ;;
  esac
}
docker() {
  case "$3" in
    inspect) echo '{"manifests":[{"platform":{"os":"linux","architecture":"amd64"}},{"platform":{"os":"linux","architecture":"arm64"}}]}' ;;
    create) echo "$*" >>events ;;
    *) return 1 ;;
  esac
}
export -f gh docker

# Only a successful main run of the tagged commit from our own repository qualifies.
if CI_SHA=wrong bash "$scripts/verify-release.sh" >/dev/null 2>&1 ||
   CI_REPO=other/fork bash "$scripts/verify-release.sh" >/dev/null 2>&1; then
  echo 'Accepted unrelated CI artifacts' >&2
  exit 1
fi
bash "$scripts/verify-release.sh"
export CI_RUN_ID
CI_RUN_ID=$(sed -n 's/^run_id=//p' "$GITHUB_OUTPUT")
[[ "$CI_RUN_ID" == 42 ]]

# Corrupted CI artifacts must fail before uploading anything.
bash "$scripts/release-assets.sh" restore
echo broken >>dist/zenexport_2.2.3_linux_amd64.tar.gz
if bash "$scripts/release-assets.sh" upload >/dev/null 2>&1; then
  echo 'Accepted an altered CI archive' >&2
  exit 1
fi
[[ -z $(ls -A uploaded) ]]
rm -rf assets dist

# Resume a partial release, then retry with no CI artifact or compiler.
cp artifact/*_linux_amd64.tar.gz uploaded/
bash "$scripts/release-assets.sh" restore
bash "$scripts/release-assets.sh" upload
diff -r artifact uploaded
rm -rf assets dist
mv artifact expired
export GITHUB_EVENT_NAME=workflow_dispatch
bash "$scripts/release-assets.sh" restore
[[ ! -d dist ]]
if grep -q '^rebuild=' "$GITHUB_OUTPUT"; then
  echo 'Requested a rebuild despite a complete release' >&2
  exit 1
fi
bash "$scripts/release-assets.sh" upload
echo broken >>assets/zenexport_2.2.3_linux_amd64.tar.gz
if bash "$scripts/release-assets.sh" upload >/dev/null 2>&1; then
  echo 'Accepted an altered release archive' >&2
  exit 1
fi

# Only a manual retry may rebuild after expiry.
rm -rf assets
rm uploaded/zenexport_2.2.3_linux_arm64.tar.gz
if GITHUB_EVENT_NAME=workflow_run bash "$scripts/release-assets.sh" restore >/dev/null 2>&1; then
  echo 'Missing CI artifact did not block automatic publication' >&2
  exit 1
fi
rm -rf assets
bash "$scripts/release-assets.sh" restore
grep -qx 'rebuild=true' "$GITHUB_OUTPUT"
[[ $(git -C source rev-parse HEAD) == "$SHA" ]]
cp -r expired source/dist
REBUILD=true bash "$scripts/release-assets.sh" upload
diff -r expired uploaded

STABLE=v2.10.0 bash "$scripts/publish-release.sh"
grep -q -- '--latest=false' events
[[ $(wc -l <events) -eq 1 ]]
STABLE=v2.2.2 bash "$scripts/publish-release.sh"
grep -q -- '--latest=true' events
grep -q -- '--tag test/zenexport:latest test/zenexport:v2.2.3' events
