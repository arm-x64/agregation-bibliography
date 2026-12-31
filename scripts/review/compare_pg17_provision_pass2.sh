#!/usr/bin/env bash
# Compare historical preparation and offline rebuild, even in a socket-restricted sandbox.
# Usage: bash scripts/review/compare_pg17_provision_pass2.sh BASE OLD_CHECKOUT NEW_DIR
set -euo pipefail
umask 077
cd "$(dirname "$0")/../.."
root=$PWD
base=${1:?baseline commit}
old=$(realpath "${2:?baseline checkout}")
out=$(realpath -m "${3:?new comparison directory}")
[[ $(git -C "$old" rev-parse 'HEAD^{tree}') == $(git rev-parse "$base^{tree}") ]]
mkdir "$out"
unset PGHOST PGHOSTADDR PGPORT PGUSER PGDATABASE PGSERVICE PGSERVICEFILE PGOPTIONS PGPASSWORD PGDATA
user=$(id -un)
for kind in before after; do
    code=$root
    if [[ $kind == before ]]; then code=$old; fi
    prepared=$out/$kind-prepared
    rc=0
    (cd "$code" && bash scripts/bash/prepare_metadata_review_pg17.sh "$prepared") > "$out/$kind-prepare.log" 2>&1 || rc=$?
    bin=$prepared/root/usr/lib/postgresql/17/bin
    host=$prepared/socket port=55439
    if (( rc )); then
        [[ $rc == 1 ]]
        grep -F 'could not create any Unix-domain sockets' "$prepared/server.log"
        grep -F 'Operation not permitted' "$prepared/server.log"
        echo "$kind: original Unix-domain transport unavailable; test-only loopback completion"
        host=127.0.0.1 port=55449
        "$bin/pg_ctl" -D "$prepared/cluster" -l "$prepared/verify-server.log" \
            -o "-h $host -k '' -p $port" -w start
        trap '"$bin/pg_ctl" -D "$prepared/cluster" -m fast -w stop' EXIT
        "$bin/createdb" -h "$host" -p "$port" metadata_review
        "$bin/pg_restore" -h "$host" -p "$port" --no-owner --no-acl --single-transaction \
            -d metadata_review dump/agregation-reviewed-2310.dump
    fi
    trap '"$bin/pg_ctl" -D "$prepared/cluster" -m fast -w stop' EXIT
    "$bin/psql" -XqAt -v ON_ERROR_STOP=1 -h "$host" -p "$port" -U "$user" -d metadata_review \
        -f sql/diagnostics/reviewed_catalogue_fingerprints.sql > "$out/$kind-213.fingerprints"
    "$bin/pg_ctl" -D "$prepared/cluster" -m fast -w stop
    trap - EXIT
    rebuilt=$out/$kind-rebuilt
    (cd "$code" && bash scripts/bash/rebuild_metadata_checkpoint_262.sh "$rebuilt") > "$out/$kind-rebuild.log" 2>&1
    bin=$rebuilt/root/usr/lib/postgresql/17/bin
    "$bin/pg_ctl" -D "$rebuilt/cluster" -l "$rebuilt/verify-server.log" \
        -o "-h 127.0.0.1 -k '' -p 55449" -w start
    trap '"$bin/pg_ctl" -D "$rebuilt/cluster" -m fast -w stop' EXIT
    "$bin/psql" -XqAt -v ON_ERROR_STOP=1 -h 127.0.0.1 -p 55449 -U "$user" -d postgres \
        -f sql/diagnostics/reviewed_catalogue_fingerprints.sql > "$out/$kind-262.fingerprints"
    "$bin/pg_ctl" -D "$rebuilt/cluster" -m fast -w stop
    trap - EXIT
    echo "$kind: offline replay through 262 successful"
done
for step in 213 262; do
    cmp "$out/before-$step.fingerprints" "$out/after-$step.fingerprints"
    [[ $(wc -l < "$out/after-$step.fingerprints") == 23 ]]
    echo "$step: all 23 before/after fingerprints identical"
done
