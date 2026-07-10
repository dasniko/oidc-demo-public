#!/bin/sh
# Renders env-config.template.js -> env-config.js using values from the
# container's environment, so the browser JS sees them via window.__ENV__.
set -eu

: "${KEYCLOAK_URL:=}"
: "${KEYCLOAK_REALM:=}"
: "${KEYCLOAK_CLIENT_ID:=}"

envsubst '${KEYCLOAK_URL} ${KEYCLOAK_REALM} ${KEYCLOAK_CLIENT_ID}' \
  < /usr/share/nginx/html/env-config.template.js \
  > /usr/share/nginx/html/env-config.js
