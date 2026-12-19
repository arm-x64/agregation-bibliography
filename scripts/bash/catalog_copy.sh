#!/bin/bash
set -eu
export DATABASE_URL="host=/tmp/bibsock user=postgres dbname=catalog"
py=/tmp/bibenv/bin/python
log=logs/execution_log.md
head_id=$(git rev-parse --short HEAD)
run() {
  local rc=0 status=SUCCESS
  "$@" >tmp/catalog_step.txt 2>&1 || rc=$?
  if ((rc)); then status=FAILURE; fi
  {
    printf '\n- %s UTC | test catalog PostgreSQL 16 | %s | bash scripts/bash/catalog_copy.sh %s | %s exit %s | ' "$(date -u '+%F %T')" "$head_id" "$phase" "$status" "$rc"
    printf '%q ' "$@"
    printf '\n'
    tail -3 tmp/catalog_step.txt
    grep -Ei 'warning:|error:' tmp/catalog_step.txt || true
  } >> "$log"
  cat tmp/catalog_step.txt
  return "$rc"
}
phase=$1
if [[ "$phase" == replay* ]]; then
  if [[ "$phase" == replay ]]; then export DATABASE_URL="host=/tmp/bibsock user=postgres dbname=replay"; else
  export DATABASE_URL="host=/tmp/bibsock user=postgres dbname=replay_sorted"
  fi
fi
sql() {
  run docker exec -i catalog16 psql -U postgres -d catalog -v ON_ERROR_STOP=1 -f "/tmp/$1"
}
case "$phase" in
replay|replay_sorted)
  run docker exec catalog16 createdb -U postgres "$phase"
  docker cp sql catalog16:/tmp/replay
  replay_sql() { run docker exec catalog16 psql -U postgres -d "$phase" -v ON_ERROR_STOP=1 -f "/tmp/replay/${1#sql/}"; }
  for f in sql/0[1-8]*sql sql/data/01*sql; do replay_sql "$f"; done
  for f in data/csv/agreg-maths.fr__livres.csv data/csv/agreg.skyhost.eu*csv data/csv/agreg.org__*rapport_2026*csv; do
    run "$py" scripts/python/import_csv.py "$f"
  done
  replay_sql sql/09_load_books_from_import.sql
  for f in sql/data/0[23]*sql; do
    docker cp "tmp/${f##*/}" "catalog16:/tmp/replay/${f#sql/}"
    replay_sql "$f"
  done
  if [[ "$phase" == replay_sorted ]]; then
    sed 's/ORDER BY c.source_filename,/ORDER BY c.source_filename COLLATE "C",/' sql/09_load_books_from_import.sql > tmp/09_sorted.sql
    docker cp tmp/09_sorted.sql catalog16:/tmp/replay/09_load_books_from_import.sql
  fi
  for f in data/csv/*.csv; do
    case "$f" in *InformationsRentree2.csv|*/agreg-maths.fr__livres.csv|*/agreg.skyhost.eu*csv|*/agreg.org__*rapport_2026*csv) continue;; esac
    repaired=data/csv_repaired/${f##*/}
    if [[ -f "$repaired" ]]; then f=$repaired; fi
    run "$py" scripts/python/import_csv.py "$f"
  done
  replay_sql sql/09_load_books_from_import.sql
  run "$py" scripts/python/find_duplicate_books.py --output-dir tmp/replay
  ;;
load)
  docker cp sql catalog16:/tmp/sql
  for f in sql/0[1-8]*sql sql/data/01*sql; do sql "$f"; done
  for f in data/csv/*.csv; do
    [[ "$f" == *InformationsRentree2.csv ]] && continue
    repaired=data/csv_repaired/${f##*/}
    if [[ -f "$repaired" ]]; then f=$repaired; fi
    run "$py" scripts/python/import_csv.py "$f"
  done
  sql sql/09_load_books_from_import.sql
  ;;
fix)
  for f in sql/data/0[23]*sql; do
    sed 's/bibliographie_agregation_2026.csv/agreg.org__data__uploads__rapports__rapport_2026.csv/g' "$f" > "tmp/${f##*/}"
    docker cp "tmp/${f##*/}" "catalog16:/tmp/$f"
    sql "$f"
  done
  sql sql/10_validate_database.sql
  run "$py" scripts/python/find_duplicate_books.py --output-dir tmp/catalog
  ;;
plan|replayplan)
  run "$py" scripts/python/remap_catalog.py
  run "$py" scripts/python/merge_duplicate_books.py --csv tmp/catalog/mapped.csv
  ;;
replayapply)
  run "$py" scripts/python/remap_catalog.py
  [[ $(wc -l < tmp/catalog/mapped.csv) -eq 689 ]] || exit 1
  run "$py" scripts/python/merge_duplicate_books.py --csv tmp/catalog/mapped.csv
  run docker exec catalog16 pg_dump -U postgres -Fc -f /tmp/before.dump replay_sorted
  run "$py" scripts/python/merge_duplicate_books.py --csv tmp/catalog/mapped.csv --apply
  run docker exec catalog16 psql -U postgres -d replay_sorted -v ON_ERROR_STOP=1 -f /tmp/sql/10_validate_database.sql
  run docker exec catalog16 pg_dump -U postgres -Fc -f /tmp/merged.dump replay_sorted
  docker cp catalog16:/tmp/merged.dump /workspace/merged.dump
  run docker exec catalog16 createdb -U postgres verified
  run docker exec catalog16 pg_restore -U postgres -e -d verified /tmp/merged.dump
  run docker exec catalog16 psql -U postgres -d verified -v ON_ERROR_STOP=1 -f /tmp/sql/10_validate_database.sql
  ;;
esac
