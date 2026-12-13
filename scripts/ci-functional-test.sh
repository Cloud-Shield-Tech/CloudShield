#!/usr/bin/env bash
set -euo pipefail

export WP_DB_PASSWORD=CiWordPress123
export WP_ROOT_PASSWORD=CiWordPressRoot123
export SIS_DB_PASSWORD=CiSis123
export SIS_ROOT_PASSWORD=CiSisRoot123
export REPORT_DB_PASSWORD=CiReport123
export MOODLE_DB_PASSWORD=CiMoodle123
export MOODLE_ROOT_PASSWORD=CiMoodleRoot123
export SIS_ADMIN_PASSWORD=CiAdmin123

PROJECT="cloudshield-functional-$(date +%s)-$$"

compose() {
    docker compose -p "$PROJECT" --profile jobs "$@"
}

wait_db() { for i in {1..60}; do compose exec -T "$1" sh -c 'mysql -h 127.0.0.1 -u "$MYSQL_USER" -p"$MYSQL_PASSWORD" "$MYSQL_DATABASE" -e "SELECT 1;"' >/dev/null 2>&1 && return 0; sleep 3; done; echo "FAIL: Database $1 not ready"; return 1; }
cleanup() { status=$?; if [ "$status" -ne 0 ]; then compose logs --tail=50 || true; fi; compose down --volumes --remove-orphans; }
if ss -ltn | grep -E ":(8081|8082|8083)[[:space:]]" >/dev/null; then echo "FAIL: Required port already in use"; exit 1; fi
trap cleanup EXIT
echo "Starting CloudShield functional tests"
compose up -d --wait --wait-timeout 180 sis-db
wait_db sis-db
echo "Testing SIS database authentication"
compose exec -T sis-db sh -c 'mysql -h 127.0.0.1 -u "$MYSQL_USER" -p"$MYSQL_PASSWORD" "$MYSQL_DATABASE" -e "SHOW TABLES;"'
COUNT=$(compose exec -T sis-db mysql -h 127.0.0.1 -u report_user -p"$REPORT_DB_PASSWORD" sis_db -N -e "SELECT COUNT(*) FROM students;")
test "$COUNT" = "3"
echo "PASS: Database functional tests"
compose up -d --build student-system
curl --fail --silent --show-error --retry 20 --retry-all-errors --retry-delay 3 --max-time 15 http://127.0.0.1:8081 -o /dev/null
echo "PASS: SIS HTTP smoke test"
compose build reporting
compose run --rm reporting
compose run --rm --no-deps --entrypoint ls reporting -lh /app/reports
compose run --rm --no-deps --entrypoint python reporting -c "import csv, pathlib; files=list(pathlib.Path(\"/app/reports\").glob(\"report_*.csv\")); assert len(files)==1; rows=list(csv.reader(files[0].open())); assert rows==[[\"metric\",\"value\"],[\"Total students\",\"3\"],[\"Active students\",\"2\"],[\"Inactive students\",\"1\"],[\"Cloud Computing\",\"2\"],[\"DevOps\",\"1\"]], rows"
echo "PASS: Reporting CSV contents and persistence"
compose stop student-system sis-db
compose up -d --build --wait --wait-timeout 300 wordpress
wait_db wp-db
compose exec -T wp-db sh -c 'mysql -h 127.0.0.1 -u "$MYSQL_USER" -p"$MYSQL_PASSWORD" "$MYSQL_DATABASE" -e "SELECT 1;"'
curl -fLsS --retry 60 --retry-all-errors --retry-delay 5 --max-time 30 http://127.0.0.1:8082 -o /dev/null
compose exec -T wordpress apache2ctl -t
echo "PASS: WordPress functional smoke tests"
compose stop wordpress wp-db
compose up -d --build --wait --wait-timeout 300 moodle
wait_db moodle-db
compose exec -T moodle-db sh -c 'mysql -h 127.0.0.1 -u "$MYSQL_USER" -p"$MYSQL_PASSWORD" "$MYSQL_DATABASE" -e "SELECT 1;"'
curl -fLsS --retry 20 --retry-all-errors --retry-delay 3 --max-time 60 http://127.0.0.1:8083 -o /dev/null
compose exec -T moodle apache2ctl -t
echo "PASS: Moodle functional smoke tests"
compose stop moodle moodle-db
echo "PASS: All CloudShield functional smoke tests completed"
