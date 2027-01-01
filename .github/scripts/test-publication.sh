#!/usr/bin/env bash
# Exercise retries offline. The fake clients reject unexpected calls.
set -euo pipefail

scripts="$PWD/.github/scripts"
root=$(mktemp -d)
trap 'rm -rf "$root"' EXIT
cd "$root"
export TAG=v2.2.3 IMAGE=test/zenexport GH_REPO=test/zenexport
export SHA
git clone -q --no-checkout --no-hardlinks "$scripts/../.." source
SHA=$(git -C source rev-parse HEAD)
mkdir -p source/dist uploaded
for file in zenexport_2.2.3_{darwin,linux}_{amd64,arm64}.tar.gz zenexport_2.2.3_windows_{amd64,arm64}.zip; do
  echo "$file" > "source/dist/$file"
done
(cd source/dist && sha256sum zenexport* >checksums.txt)

gh() {
  case "$1 $2" in
    "release view")
      local field=$5
      if [[ "$field" == assets ]]; then
        ls -1 uploaded
      else
        echo true
      fi ;;
    "release download")
      local asset=$5 destination=$7
      cp "uploaded/$asset" "$destination" ;;
    "release upload")
      shift 3
      for file; do
        [[ ! -e "uploaded/${file##*/}" ]] || return 1
        cp "$file" uploaded/
      done ;;
    "release edit") echo "$*" >>events ;;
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

# Simulate an interrupted upload, a complete retry and a checksum mismatch.
cp source/dist/*_linux_amd64.tar.gz uploaded/
bash "$scripts/release-assets.sh"
bash "$scripts/release-assets.sh"
diff -r source/dist uploaded
echo broken >>uploaded/zenexport_2.2.3_linux_amd64.tar.gz
if bash "$scripts/release-assets.sh" >/dev/null 2>&1; then
  echo 'Accepted an altered archive' >&2
  exit 1
fi

STABLE=v2.10.0 bash "$scripts/publish-release.sh"
grep -q -- '--latest=false' events
[[ $(wc -l <events) -eq 1 ]]
STABLE=v2.2.2 bash "$scripts/publish-release.sh"
grep -q -- '--latest=true' events
grep -q -- '--tag test/zenexport:latest test/zenexport:v2.2.3' events
