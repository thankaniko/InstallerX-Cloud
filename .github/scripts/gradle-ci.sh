#!/usr/bin/env bash
# Retry only explicit Maven Central rate limiting during dependency resolution.
set -euo pipefail
log=$(mktemp "${RUNNER_TEMP:-${TMPDIR:-/tmp}}/installerx-gradle.XXXXXX")
trap 'rm -f -- "$log"' EXIT
for attempt in 1 2 3; do
  set +e
  ./gradlew "$@" 2>&1 | tee "$log"
  statuses=("${PIPESTATUS[@]}")
  set -e
  if (( statuses[1] != 0 )); then
    exit "${statuses[1]}"
  fi
  if (( statuses[0] == 0 )); then
    exit 0
  fi
  if (( attempt == 3 )) || ! grep -Fq 'Received status code 429 from server' "$log" || ! grep -Fq 'https://repo.maven.apache.org/maven2/' "$log"; then
    exit "${statuses[0]}"
  fi
  delay=$((45 * 2 ** (attempt - 1)))
  echo "::warning::Maven Central HTTP 429; retry $((attempt + 1))/3 after ${delay}s."
  sleep "$delay"
done
