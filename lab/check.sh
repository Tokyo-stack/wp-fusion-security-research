#!/bin/bash
# Shows each user's role data and metadata row count. Read-only.
cd "$(dirname "$(readlink -f "$0")")" || exit 1
docker compose exec -T db sh -c 'mariadb -uwp -p"$MARIADB_PASSWORD" -t wp' <<'SQL'
SELECT u.ID, u.user_login, COUNT(m.umeta_id) AS usermeta_rows,
  COALESCE(MAX(CASE WHEN m.meta_key = 'wp_capabilities' THEN m.meta_value END), 'MISSING') AS wp_capabilities
FROM wp_users u LEFT JOIN wp_usermeta m ON m.user_id = u.ID
GROUP BY u.ID, u.user_login;
SQL
