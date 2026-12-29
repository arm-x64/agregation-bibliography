#!/usr/bin/env bash
# Compare the two real provisioning entry points on their historical checkpoints.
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
    (cd "$code" && bash scripts/bash/prepare_metadata_review_pg17.sh "$prepared") > "$out/$kind-prepare.log" 2>&1
    bin=$prepared/root/usr/lib/postgresql/17/bin
    "$bin/psql" -XqAt -v ON_ERROR_STOP=1 -h "$prepared/socket" -p 55439 -U "$user" -d metadata_review \
        -f sql/diagnostics/reviewed_catalogue_fingerprints.sql > "$out/$kind-213.fingerprints"
    "$bin/pg_ctl" -D "$prepared/cluster" -m fast -w stop
    rebuilt=$out/$kind-rebuilt
    (cd "$code" && bash scripts/bash/rebuild_metadata_checkpoint_262.sh "$rebuilt") > "$out/$kind-rebuild.log" 2>&1
    bin=$rebuilt/root/usr/lib/postgresql/17/bin
    mkdir "$rebuilt/socket"
    "$bin/pg_ctl" -D "$rebuilt/cluster" -l "$rebuilt/verify-server.log" \
        -o "-h '' -k $rebuilt/socket -p 55439" -w start
    trap '"$bin/pg_ctl" -D "$rebuilt/cluster" -m fast -w stop' EXIT
    "$bin/psql" -XqAt -v ON_ERROR_STOP=1 -h "$rebuilt/socket" -p 55439 -U "$user" -d postgres \
        -f sql/diagnostics/reviewed_catalogue_fingerprints.sql > "$out/$kind-262.fingerprints"
    "$bin/pg_ctl" -D "$rebuilt/cluster" -m fast -w stop
    trap - EXIT
    echo "$kind: provisioning 213 and offline replay through 262 both successful"
done
for step in 213 262; do
    cmp "$out/before-$step.fingerprints" "$out/after-$step.fingerprints"
    [[ $(wc -l < "$out/after-$step.fingerprints") == 23 ]]
    echo "$step: all 23 before/after fingerprints identical"
done
