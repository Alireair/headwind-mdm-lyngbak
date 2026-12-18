#!/bin/sh
# Lyngbak assigns the public hostname after the app is created.
# Hold the container until BASE_DOMAIN is set on the app (and the app is
# restarted), so Headwind MDM's first-time database initialization writes the
# real public URLs into the database.
if [ -z "$BASE_DOMAIN" ] || [ "$BASE_DOMAIN" = "pending.invalid" ]; then
  echo "[lyngbak-guard] BASE_DOMAIN is not set yet."
  echo "[lyngbak-guard] Set BASE_DOMAIN on the hmdm app to its Lyngbak public hostname, then restart the app."
  while true; do sleep 30; done
fi

exec /docker-entrypoint.sh
