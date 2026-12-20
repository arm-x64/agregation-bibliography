#!/usr/bin/env bash
# Run from repository root with the private cluster created by finish_rennes.sh.
set -euo pipefail
export PGHOST=$(realpath "$1")
export PGDATA="$PGHOST/cluster" PGPORT=5432 PGUSER=postgres PGDATABASE=catalog
unset PGHOSTADDR PGSERVICE
pg_ctl -l "$PGHOST/server.log" -o "-k '$PGHOST' -h '' -c jit=off" -w start
trap 'pg_ctl -m fast -w stop' EXIT
psql -X -v ON_ERROR_STOP=1 --csv -F $'\t' -P csv_fieldsep=$'\t' -f sql/diagnostics/author_evidence.sql > "$PGHOST/evidence${2:-}.tsv"
wc -l "$PGHOST/evidence${2:-}.tsv"
# Optional batch: preview, apply and retain a separate checkpoint.
if [[ $# == 2 ]]; then
    batch="$2"
    sql=sql/data/07_reviewed_authors.sql
    review="data/review/authors/$batch.tsv"
    dump="$PGHOST/authors-$batch.dump"
    test ! -e "$dump"
    psql -X -f "$sql" < "$review"
    psql -X -v apply=1 -f "$sql" < "$review"
    pg_dump -Fc -f "$dump" catalog
    sha256sum "$dump"
fi
