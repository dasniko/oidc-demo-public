#!/bin/sh
# If BASE_PATH is set, additionally serve the app under that URL prefix,
# aliased to the same files served at "/". This makes the container work
# whether a reverse proxy in front of it strips the prefix before
# forwarding or passes the original path straight through -- without
# needing to know which.
set -eu

: "${BASE_PATH:=}"
BASE_PATH="${BASE_PATH%/}"

[ -z "$BASE_PATH" ] && exit 0

cat > /etc/nginx/extra-locations/base-path.conf <<EOF
location = ${BASE_PATH}/env-config.js {
    alias /usr/share/nginx/html/env-config.js;
    add_header Cache-Control "no-store";
}

location ${BASE_PATH}/ {
    alias /usr/share/nginx/html/;
    try_files \$uri \$uri/ =404;
}
EOF
