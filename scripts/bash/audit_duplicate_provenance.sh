#!/usr/bin/env bash
# Continue the isolated rehearsal after the Zuily merge.
set -euo pipefail
pg=$(realpath "$1"); cluster=$(realpath "$2"); mode="$3"
export PGHOST=127.0.0.1 PGPORT=55439 PGUSER=postgres PGDATABASE=zuily_merge_test
unset PGSERVICE PGHOSTADDR
"$pg/pg_ctl" -D "$cluster" -l "$cluster/rouviere-server.log" -o "-h 127.0.0.1 -k '' -p $PGPORT -c jit=off" -w -t 10 start
trap '"$pg/pg_ctl" -D "$cluster" -m fast -w stop' EXIT
PSQL=("$pg/psql" -X -v ON_ERROR_STOP=1)
case "$mode" in
 inspect) "${PSQL[@]}" -f sql/diagnostics/find_equivalent_isbn_pairs.sql ;;
 metadata) "${PSQL[@]}" -f sql/diagnostics/find_missing_isbn_duplicates.sql ;;
 broader) "${PSQL[@]}" -f sql/diagnostics/find_metadata_duplicate_pairs.sql ;;
 editions) "${PSQL[@]}" -f sql/diagnostics/inspect_next_edition_candidates.sql ;;
 inventory) "${PSQL[@]}" -f sql/diagnostics/inventory_unresolved_duplicate_candidates.sql ;;
 provenance) "${PSQL[@]}" -f sql/diagnostics/audit_candidate_source_provenance.sql ;;
 *) exit 2 ;;
esac
