#!/usr/bin/env bash
# From the repository root, against a fresh private PG17 cluster.
set -euo pipefail
umask 077
cd "$(dirname "$0")/../.."
pg=$(realpath "${1:?PostgreSQL 17 bin directory}")
out=$(realpath -m "${2:?new isolated directory}")
mkdir "$out"
log=logs/metadata/337_graph_execution.md
started=no
printf -- '- %s UTC — `bash %s %q %q` started, base %s.\n' "$(date -u '+%F %T')" "$0" "$pg" "$out" "$(git rev-parse HEAD)" >> "$log"
trap 'rc=$?; if [[ $started == yes ]]; then "$pg/pg_ctl" -D "$out/cluster" -m fast -w stop || rc=1; fi; printf -- "- %s UTC — validation exit %s. Reports retained in isolated scratch.\n" "$(date -u "+%F %T")" "$rc" >> "$log"; exit "$rc"' EXIT
unset PGHOSTADDR PGDATABASE PGSERVICE PGSERVICEFILE PGOPTIONS PGPASSWORD PGDATA
export PGHOST=127.0.0.1 PGPORT=55504 PGUSER=postgres PGTZ=UTC LC_ALL=C
root=$(realpath "$pg/../../../../..")
export LD_LIBRARY_PATH="$root/usr/lib/x86_64-linux-gnu:${LD_LIBRARY_PATH:-}"
base=agregation-enriched-2320-336
(cd dump && sha256sum -c "$base.dump.sha256")
"$pg/postgres" --version | tee "$out/version.txt" | grep ' 17\.'
password=$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')
share="$root/usr/share/postgresql/17"
"$pg/initdb" -D "$out/cluster" -L "$share" -U postgres --locale=C.utf8 --auth=scram-sha-256 --pwfile=/dev/stdin <<< "$password" > "$out/init.log"
"$pg/pg_ctl" -D "$out/cluster" -l "$out/server.log" -o "-h 127.0.0.1 -k '' -p $PGPORT -c jit=off" -w start
started=yes
export PGPASSWORD="$password"
"$pg/createdb" -T template0 graph337
"$pg/pg_restore" -1 --no-owner --no-acl -d graph337 "dump/$base.dump"
sql() { "$pg/psql" -XqAt -v ON_ERROR_STOP=1 -d graph337 "$@"; }
fp=sql/diagnostics/reviewed_catalogue_fingerprints.sql
apply=sql/data/337_study_paths.sql
undo=sql/data/337_study_paths_undo.sql
fixture=scripts/tests/337_graph_reject.sql
before="$out/before.txt"
after="$out/after.txt"
reject() {
    local label=$1 expected=$2 reference=$3 status=0
    shift 3
    sql -v undo_edited=off -v undo_missing=off -v old_note=off -v identity=off "$@" > "$out/$label.out" 2> "$out/$label.err" || status=$?
    [[ $status == 3 ]]
    grep -F "$expected" "$out/$label.err"
    sql -f "$fp" | cmp "$reference" -
}
sql -f "$fp" > "$before"
cmp "dump/$base.fingerprints.txt" "$before"
sql -f scripts/tests/336_dependency_cycles.sql | grep -Fx '209|6'
reject old_note '337 graph: expected 87 exact prior dependencies' "$before" -v old_note=on -f "$fixture"
reject identity '337 graph: catalogue or prerequisite edition mismatch' "$before" -v identity=on -f "$fixture"
reject premature_undo '337 graph: missing or edited dependency' "$before" -f "$undo"
sql -f sql/data/337_study_paths_preview.sql > "$out/preview.txt"
sql -f "$fp" | cmp "$before" -
sql -f "$apply" > "$out/applied.txt"
cmp "$out/preview.txt" "$out/applied.txt"
[[ $(wc -l < "$out/applied.txt") == 12 ]]
sql -f scripts/tests/337_dependency_cycles.sql | tee "$out/graph.txt" | grep -Fx '244|6'
sql -f sql/10_validate_database.sql | tee "$out/validate.txt"
sql -f "$fp" > "$after"
grep -v '^dependency|' "$before" > "$out/protected.txt"
[[ $(wc -l < "$out/protected.txt") == 22 ]]
grep -v '^dependency|' "$after" | cmp "$out/protected.txt" -
reject repeated '337 graph: expected 87 exact prior dependencies' "$after" -f "$apply"
reject edited '337 graph: missing or edited dependency' "$after" -v undo_edited=on -f "$fixture"
reject missing '337 graph: missing or edited dependency' "$after" -v undo_missing=on -f "$fixture"
sql -f "$undo"
sql -f "$fp" | cmp "$before" -
sql -f "$apply" | cmp "$out/applied.txt" -
sql -f "$fp" | cmp "$after" -
echo '337 graph: twelve additions, 22 protected fingerprints, six expected refusals, preview, undo, replay, and cycle cases all passed'
printf -- '- Success: PostgreSQL 17, 12 exact links, graph 99 (46 essential / 53 recommended), 244 reachable, depth 6; 22 protected fingerprints; 6 expected refusals; preview, undo, replay, study order, three cycle cases.\n' >> "$log"
