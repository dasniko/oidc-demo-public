#!/bin/sh
# Local dev server: renders env-config.js the same way the container's
# entrypoint does, then serves src/ directly (no Docker involved).
set -eu

cd "$(dirname "$0")"

if [ -f .env ]; then
  set -a
  . ./.env
  set +a
else
  echo "No .env found, copy .env.example to .env first." >&2
  exit 1
fi

: "${KEYCLOAK_URL:=}"
: "${KEYCLOAK_REALM:=}"
: "${KEYCLOAK_CLIENT_ID:=}"

envsubst '${KEYCLOAK_URL} ${KEYCLOAK_REALM} ${KEYCLOAK_CLIENT_ID}' \
  < src/env-config.template.js \
  > src/env-config.js

PORT="${DEV_PORT:-8080}"
echo "Serving src/ on http://localhost:${PORT}"
python3 -m http.server "$PORT" --directory src
