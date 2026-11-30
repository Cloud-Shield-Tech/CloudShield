#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
file=${1:?Supply path to sis_db.sql}
test -s "$file"
docker compose exec -T sis-db sh -c 'mysql -uroot -p"$MYSQL_ROOT_PASSWORD" -e "CREATE DATABASE sis_recovery"'
docker compose exec -T sis-db sh -c 'mysql -uroot -p"$MYSQL_ROOT_PASSWORD" sis_recovery' < "$file"
docker compose exec -T sis-db sh -c 'mysql -uroot -p"$MYSQL_ROOT_PASSWORD" -e "SELECT COUNT(*) FROM sis_recovery.students"'
