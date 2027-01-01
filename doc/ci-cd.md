# CI and release runbook

## Repository setup

1. Under **Settings → Rules → Rulesets**, apply an active branch ruleset to `main`.
   Require a pull request, zero mandatory approving reviews for a solo maintainer,
   and the `ci-required` status check from GitHub Actions. Require branches to be
   up to date. A new repository must run CI once before the check appears in the picker.
2. Under **Settings → Actions → General → Workflow permissions**, allow GitHub Actions
   to create pull requests. The workflows declare their own permissions. The release
   workflow accepts successful push CI from this repository's `main` branch only.
   It never builds a pull request with release credentials.
3. Under **Settings → Secrets and variables → Actions**, configure
   `DOCKER_HUB_USERNAME` and `DOCKER_HUB_ACCESS_TOKEN` with push access to
   `nemirlev/zenexport`. Set `CODECOV_TOKEN` for coverage uploads. Codecov upload
   failures do not block tests.
4. Release Please uses `GITHUB_TOKEN` by default. For a bot-created PR, inspect
   the diff, then use **Approve workflows to run** if GitHub requests approval.
   Repeat after bot updates if necessary. For unattended runs, a maintainer can
   set `RELEASE_PLEASE_TOKEN` to a fine-grained token limited to this repository
   with read/write access to contents, issues and pull requests.
   See [GitHub's trigger rules](https://docs.github.com/en/actions/concepts/security/github_token#when-github_token-triggers-workflow-runs).

## Local checks

Use Go from `go.mod`, golangci-lint 2.16.0, GoReleaser 2.20.7, Docker with
Compose v2, Bash, jq and OpenSSL. Run from the repository root.

```bash
go mod verify
go vet ./...
golangci-lint run ./...
go test -race -count=1 ./...
bash .github/scripts/smoke-compose.sh
bash .github/scripts/test-publication.sh
goreleaser check
goreleaser release --snapshot
```

The snapshot writes to `dist/`. Use an empty output directory. The Compose test
uses a random project name, the example file, a generated token and a temporary
database. It runs the exporter with `--help` and never starts a real sync.

If Testcontainers cannot find a running local Docker context on macOS, set
these variables in the test shell and repeat the Go commands.

```bash
export DOCKER_HOST="$(docker context inspect --format '{{.Endpoints.docker.Host}}')"
export TESTCONTAINERS_DOCKER_SOCKET_OVERRIDE=/var/run/docker.sock
```

## Publish a version

1. Merge changes through PRs. CI requires lint, race tests including PostgreSQL 18 integration,
   three OS builds, the Compose smoke test and all six archives. CI also starts
   the release image with the Linux binary from the archive and checks `--help`.
   A failed, cancelled or skipped required job blocks `ci-required`.
2. After successful main CI, review the Release Please PR, including the version
   and changelog. Approve the workflow if prompted. Merge only when ready to release.
3. Monitor **Actions → CI** for the merge SHA and then **Actions → Release Please**.
   When the manifest names a new version, push CI on `main` tags the commit
   locally and builds the final archives once. It saves the six archives and
   `checksums.txt` as `release-vX.Y.Z`. Other builds produce snapshots.
4. Release Please creates the remote tag and draft after CI succeeds. Publication
   verifies the tag, manifest and commit, then downloads the artifact from
   the successful `main` push run for that SHA. It verifies checksums and uploads
   missing files. The Docker `release` target packages the Linux executables from
   those same archives. The default Docker target still builds from source.
   Both image platforms must be present before the draft is published. Only the
   highest stable version can update `latest`.

## Recover an interrupted publication

1. Open the failed job and address its cause. If the tag or draft was never created,
   use **Re-run failed jobs** on the original run. If CI failed, fix CI first.
2. For an existing draft or release with a matching tag, open **Actions → Release
   Please → Run workflow**. Choose branch `main`, enter the exact tag such as
   `v2.2.3` and run it. The CLI equivalent is below. This command can publish
   a draft and update Docker Hub.

   ```bash
   gh workflow run release.yml --ref main -f tag=v2.2.3
   ```
3. The workflow reuses existing assets and the versioned image. If files are
   missing and the CI artifact has expired or predates this workflow, only a
   manual retry can rebuild from the verified tag. A download error or checksum
   mismatch stops publication. Compare the original build logs and restore the
   matching archive from a trusted copy. If the published bytes cannot be
   reproduced, issue a new patch release. Do not move the tag or rewrite a
   published checksum.
4. Verify six archives plus `checksums.txt`. Inspect the image index for
   `linux/amd64` and `linux/arm64`. For the newest stable release, confirm
   that the digest agrees with `latest`. Retrying an older version must leave
   `latest` unchanged.

   ```bash
   gh release view v2.2.3 --json isDraft,assets --jq '{isDraft,files:[.assets[].name]}'
   docker buildx imagetools inspect nemirlev/zenexport:v2.2.3
   docker buildx imagetools inspect nemirlev/zenexport:latest
   ```
