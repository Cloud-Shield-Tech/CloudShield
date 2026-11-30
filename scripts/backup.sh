#!/bin/bash
set -euo pipefail
umask 077
cd "$(dirname "$0")/.."
D="backups/$(date -u +%Y%m%dT%H%M%SZ)"
mkdir -p "$D"
# Run only against the integrated lab, with all three sites running.
docker compose stop wordpress moodle student-system
trap 'docker compose start wordpress moodle student-system' EXIT
for pair in wp-db:wordpress_db sis-db:sis_db moodle-db:moodle_db; do
  svc=${pair%:*}; db=${pair#*:}
  docker compose exec -T "$svc" sh -c 'exec mysqldump -uroot -p"$MYSQL_ROOT_PASSWORD" --single-transaction --no-tablespaces "$1"' sh "$db" > "$D/$db.sql"
  test -s "$D/$db.sql"
done
for pair in wordpress:/var/www/html moodle:/var/www/html moodle:/var/moodledata; do
  svc=${pair%%:*}; path=${pair#*:}; cid=$(docker compose ps -aq "$svc")
  docker cp "$cid:$path/." - | gzip > "$D/${svc}_${path##*/}.tar.gz"
done
(cd "$D"; sha256sum *.sql *.tar.gz > SHA256SUMS; sha256sum -c SHA256SUMS)
echo "Backup complete: $D"
