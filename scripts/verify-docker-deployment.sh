#!/usr/bin/env bash
set -euo pipefail

container="${1:-medicore-hms}"
url="${2:-http://127.0.0.1:3000/}"

running="$(docker inspect --format '{{.State.Running}}' "$container")"
if [[ "$running" != "true" ]]; then
  printf 'Container %s is not running\n' "$container" >&2
  exit 1
fi

runtime_uid="$(docker exec "$container" id -u)"
if [[ "$runtime_uid" == "0" ]]; then
  printf 'Container %s is running as root\n' "$container" >&2
  exit 1
fi

http_status="$(curl --silent --show-error --output /dev/null --write-out '%{http_code}' "$url")"
if [[ "$http_status" != "200" ]]; then
  printf 'Unexpected HTTP status %s from %s\n' "$http_status" "$url" >&2
  exit 1
fi

printf 'PASS container=%s runtime_uid=%s HTTP=%s url=%s\n' \
  "$container" "$runtime_uid" "$http_status" "$url"
