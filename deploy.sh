#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"

docker compose pull
docker compose up -d

echo "waiting for portal to come up..."
sleep 5
docker compose logs --tail=40 portal
