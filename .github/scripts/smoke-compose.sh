#!/usr/bin/env bash
# Run from the repository root. Never use a developer's Compose project or credentials.
set -euo pipefail

project="zenexport-test-$(openssl rand -hex 6)"
compose() {
  env -i HOME="$HOME" PATH="$PATH" \
    ZENMCP_BEARER_TOKEN="$token" ZENMCP_USER_IDS=12345 ZENMCP_PORT=0 \
    ZENEXPORT_IMAGE="$project-export:local" ZENMCP_IMAGE="$project-mcp:local" \
    ZENEXPORT_PULL_POLICY=never ZENMCP_PULL_POLICY=never \
    docker compose -p "$project" --env-file docker/.env.example \
    -f docker/docker-compose.postgres.yml -f docker/docker-compose.mcp.yml "$@"
}

token=''
if compose config -q 2>/dev/null; then
  echo 'Compose accepted an empty bearer token' >&2
  exit 1
fi

token=$(openssl rand -hex 32)
compose config --format json | jq -e '
  (.services.postgres.ports // [] | length == 0) and
  (.services.mcp.ports[0].host_ip == "127.0.0.1") and
  (.services.mcp.environment.ZENMCP_USER_IDS == "12345") and
  (.services.mcp.environment.ZENMCP_REPORT_TIMEZONE == "Europe/Moscow")'
compose -f docker/docker-compose.local-db.yml config --format json |
  jq -e '.services.postgres.ports[0].host_ip == "127.0.0.1"'

cleanup() {
  compose down --volumes --remove-orphans
  docker image rm "$project-export:local" "$project-mcp:local" >/dev/null 2>&1 || true
}
trap cleanup EXIT
compose build app mcp
compose run --rm --no-deps app --help
compose up -d --wait --wait-timeout 90 postgres
compose run --rm --no-deps migrations
compose up -d --no-build --wait --wait-timeout 90 mcp
for endpoint in healthz readyz; do
  compose exec -T mcp wget -q -O - "http://127.0.0.1:8080/$endpoint"
done
