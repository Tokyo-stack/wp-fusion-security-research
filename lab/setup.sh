#!/bin/bash
# Builds a local WordPress site with WP Fusion Lite and two test administrators.
# Usage: ./setup.sh [plugin version]   (default: 3.48.3)
set -e
cd "$(dirname "$(readlink -f "$0")")"
[ -f .env ] || { echo "Run this first: cp .env.example .env"; exit 1; }
. ./.env
VERSION=${1:-3.48.3}

docker compose up -d
echo "Waiting for WordPress and the database..."
for i in $(seq 60); do
  docker compose exec -T db sh -c 'mariadb -uwp -p"$MARIADB_PASSWORD" wp -e "select 1"' >/dev/null 2>&1 \
    && curl -s -o /dev/null http://127.0.0.1:8097/ && break
  sleep 2
done

./wp.sh core is-installed || ./wp.sh core install --url=http://127.0.0.1:8097 --title="WPF Lab" \
  --admin_user=victimsiteowner --admin_password="$WP_ADMIN_PASS" \
  --admin_email=victimsiteowner@example.test --skip-email
./wp.sh plugin install wp-fusion-lite --version="$VERSION" --force --activate
./wp.sh user get victimadmin --field=ID 2>/dev/null || ./wp.sh user create victimadmin \
  victimadmin@example.test --role=administrator --user_pass="$VICTIM_PASS"
echo "Ready: http://127.0.0.1:8097/wp-admin/"
