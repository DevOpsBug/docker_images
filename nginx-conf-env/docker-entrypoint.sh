#!/bin/bash
set -e

if [ -z "$NGINX_CONF" ]; then
  echo "ERROR: NGINX_CONF env variable is not set."
  exit 1
fi

echo "Writing NGINX config from SSM parameter..."
echo "$NGINX_CONF" > /etc/nginx/nginx.conf

echo "Starting NGINX..."
exec "$@"

