#!/usr/bin/env bash
# Rebuild from 213 in a new private cluster. Leave all artefacts for inspection.
set -euo pipefail
umask 077
cd "$(dirname "$0")/../.."
log=logs/execution_log.md
base=$(git rev-parse HEAD)
scratch=$(mktemp -d /tmp/catalogue320.XXXXXXXX)
echo "Private work directory: $scratch"
started=no
phase=preflight
finish() {
    rc=$?
    trap - EXIT
    if [[ $started == yes ]]; then
        "$pg/pg_ctl" -D "$scratch/cluster" -m fast -w stop || rc=1
    fi
    if (( rc == 0 )); then
        result="SUCCESS (exit 0): 107 migrations, 58 previews, step 320 assertions, protected rows and full restore fingerprints matched. $digest"
    else
        result="FAILURE (exit $rc) during $phase. No release. Inspect private logs in $scratch."
    fi
    printf -- '- %s UTC — %s\n' "$(date -u '+%F %T')" "$result" >> "$log"
    exit "$rc"
}
printf '\n## %s UTC — Rebuild and restore metadata checkpoint 320\n\n' "$(date -u '+%F %T')" >> "$log"
printf -- '- Isolated PostgreSQL test, base %s. Command: `bash scripts/bash/export_metadata_checkpoint_320.sh %q %q`. Private logs in %s.\n' "$base" "${1-}" "${2-}" "$scratch" >> "$log"
trap finish EXIT
pg=$(realpath "${1:?PostgreSQL 17 bin directory}")
out=${2:?New output directory relative to repository root or absolute}
[[ ! -e $out && ! -L $out && $EUID != 0 ]]
for tool in initdb postgres pg_ctl createdb pg_restore psql pg_dump; do
    version=$("$pg/$tool" --version)
    [[ $version == *" 17."* ]]
done
printf -- '- Tools: %s. Input: dump/agregation-reviewed-2310.dump (213).\n' "$version" >> "$log"
(cd dump && sha256sum -c agregation-reviewed-2310.dump.sha256)
shopt -s nullglob
for n in {214..320}; do
    files=()
    for file in sql/data/"${n}"_*.sql; do
        [[ $file == *preview.sql ]] || files+=("$file")
    done
    [[ ${#files[@]} == 1 ]] || { echo "Expected exactly one migration for $n" >&2; exit 1; }
    migration[n]=${files[0]}
    if (( n >= 263 )); then
        preview[n]=${files[0]%.sql}_preview.sql
        grep -qx 'ROLLBACK;' "${preview[n]}"
    fi
done

phase=initialization
unset PGHOSTADDR PGDATABASE PGSERVICE PGSERVICEFILE PGOPTIONS PGPASSWORD PGDATA
export PGHOST=127.0.0.1 PGPORT=55439 PGUSER=postgres PGTZ=UTC
# Standalone containers may forbid Unix sockets. Only listen on loopback.
password=$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')
"$pg/initdb" -D "$scratch/cluster" -U postgres --locale=C.utf8 \
    --auth=scram-sha-256 --pwfile=/dev/stdin <<< "$password" > "$scratch/init.log"
"$pg/pg_ctl" -D "$scratch/cluster" -l "$scratch/server.log" \
    -o "-h 127.0.0.1 -k '' -p $PGPORT -c jit=off" -w start
started=yes
export PGPASSWORD="$password"
unset password

# Record every restore, SQL execution and dump, including failures.
run() {
    local rc=0
    printf -v phase '%q ' "$@"
    "$@" || rc=$?
    local status=SUCCESS
    if (( rc )); then status=FAILURE; fi
    printf -- '- %s UTC — %s (exit %d) `%s`\n' "$(date -u '+%F %T')" "$status" "$rc" "${phase% }" >> "$log"
    return "$rc"
}
restore() {
    run "$pg/createdb" -T template0 "$1"
    run "$pg/pg_restore" -1 --no-owner --no-acl -d "$1" "$2"
}
sql() {
    run "$pg/psql" -XqAt -v ON_ERROR_STOP=1 -d "$1" -f "$2" > "$scratch/$3.txt"
}
fingerprint() {
    sql "$1" sql/diagnostics/reviewed_catalogue_fingerprints.sql "$2"
    grep -E '^(import_row|book_source|book_availability)\|' "$scratch/$2.txt" > "$scratch/$2.protected"
    [[ $(wc -l < "$scratch/$2.protected") == 3 ]]
}
verify() {
    sql "$1" sql/diagnostics/verify_320_catalogue.sql "$1.guard"
    sql "$1" sql/10_validate_database.sql "$1.validation"
    sql "$1" sql/diagnostics/audit_metadata_final_checkpoint.sql "$1.audit"
    sql "$1" sql/diagnostics/audit_reviewed_metadata.sql "$1.metadata"
    fingerprint "$1" "$1"
    phase="protected data comparison for $1"
    cmp "$scratch/baseline.protected" "$scratch/$1.protected"
}

restore enriched dump/agregation-reviewed-2310.dump
sql enriched sql/diagnostics/verify_213_lelong.sql baseline.guard
fingerprint enriched baseline
for n in {214..320}; do
    # Match the logged rebuild through 262, then the original review order.
    # ROLLBACK does not rewind author IDs. Step 287 checks Ligier's ID.
    if (( n >= 263 )); then
        sql enriched "${preview[n]}" "$n.preview"
    fi
    sql enriched "${migration[n]}" "$n"
done
verify enriched
phase="comparison with the recorded step-320 catalogue"
cmp dump/agregation-enriched-2310-320.fingerprints.txt "$scratch/enriched.txt"
name=agregation-enriched-2310-320.dump
run "$pg/pg_dump" -Fc --no-owner --no-acl -d enriched -f "$scratch/$name"
restore restored "$scratch/$name"
verify restored
phase="round-trip comparison"
cmp "$scratch/enriched.txt" "$scratch/restored.txt"
cmp "$scratch/enriched.audit.txt" "$scratch/restored.audit.txt"
cmp "$scratch/enriched.metadata.txt" "$scratch/restored.metadata.txt"
cmp "$scratch/enriched.validation.txt" "$scratch/restored.validation.txt"
cat "$scratch/restored.audit.txt"
phase="checksum and delivery"
(cd "$scratch" && sha256sum "$name" > "$name.sha256" && sha256sum -c "$name.sha256")
mkdir -- "$out"
cp "$scratch/$name" "$scratch/$name.sha256" "$out/"
(cd "$out" && sha256sum -c "$name.sha256")
digest=$(cat "$out/$name.sha256")
