#!/usr/bin/env bash
# Build opto_customizations:local from apps.json + ../opto_customizations, then start pwd.local.yml.
set -euo pipefail

cd "$(dirname "$0")"

if [[ ! -d ../opto_customizations ]]; then
  echo "Missing sibling app at ../opto_customizations" >&2
  exit 1
fi

if [[ ! -f apps.json ]]; then
  echo "Missing apps.json" >&2
  exit 1
fi

# macOS base64 has no -w 0; strip newlines for both platforms
export APPS_JSON_BASE64
APPS_JSON_BASE64="$(base64 < apps.json | tr -d '\n')"

echo "Exported APPS_JSON_BASE64 from apps.json ($(echo -n "$APPS_JSON_BASE64" | wc -c | tr -d ' ') bytes)"
echo "Decoded apps.json:"
echo "$APPS_JSON_BASE64" | base64 -d
echo
echo "Building and starting stack (pwd.local.yml)..."
docker compose -f pwd.local.yml up -d --build "$@"
