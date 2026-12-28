#!/bin/bash
# Run WP-CLI in the lab, for example: ./wp.sh user list
cd "$(dirname "$(readlink -f "$0")")" || exit 1
exec docker compose --profile tools run --rm --no-deps -T cli php -d memory_limit=512M /usr/local/bin/wp "$@"
