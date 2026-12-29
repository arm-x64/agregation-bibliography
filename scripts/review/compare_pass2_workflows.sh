#!/usr/bin/env bash
# Reproduce before/after behavior of the second refactor on private databases.
# Usage: bash scripts/review/compare_pass2_workflows.sh BASE PG_BIN PYTHON NEW_DIR
set -euo pipefail
umask 077
cd "$(dirname "$0")/../.."
root=$PWD
base=${1:?baseline commit}
pg=$(realpath "${2:?PostgreSQL 17 bin directory}")
python=$(realpath -s "${3:?Python executable}")
out=$(realpath -m "${4:?new report directory}")
mkdir "$out" "$out/base"
git archive "$base" scripts/bash scripts/review sql/data sql/diagnostics data/review/metadata/004_cyu_credits.md | tar -x -C "$out/base"
cp -a "$out/base" "$out/candidate"
cp scripts/review/{metadata_sql,build_metadata_004,build_metadata_006,build_metadata_007}.py "$out/candidate/scripts/review/"
# Reconstruct the original evidence at 216, 218 and 219 in an offline scratch database.
"$pg/initdb" -D "$out/author_cluster" -U postgres --locale=C.utf8 --auth=trust > "$out/author-init.log"
inputs=(dump/agregation-reviewed-2310.dump)
for n in {214..219}; do
    matches=(sql/data/"${n}"_*.sql)
    for file in "${matches[@]}"; do [[ $file == *preview.sql ]] || inputs+=("$file"); done
    case $n in 216|218|219) inputs+=(sql/diagnostics/audit_reviewed_metadata.sql);; esac
done
"$python" scripts/review/run_standalone_author_review.py "$pg" "$out/author_cluster" "$out/author_replay" "${inputs[@]}"
mkdir -p "$out/evidence"/batch{003,005,006}
cp "$out/author_replay/04-audit_reviewed_metadata.log" "$out/evidence/batch003/03-audit_reviewed_metadata.log"
cp "$out/author_replay/07-audit_reviewed_metadata.log" "$out/evidence/batch005/03-audit_reviewed_metadata.log"
cp "$out/author_replay/09-audit_reviewed_metadata.log" "$out/evidence/batch006/03-audit_reviewed_metadata.log"
html=data/original/html/cyu.libguides.com__c.php-questionmark-g=673239-ampersand-p=5093681.html
"$python" scripts/review/extract_cyu_cover_evidence.py "$html" > "$out/evidence/cyu-cover-evidence.jsonl"
"$python" scripts/review/extract_cyu_ebook_evidence.py "$html" > "$out/evidence/cyu-ebook-evidence.jsonl"
for n in 004 006 007; do
    script=scripts/review/build_metadata_$n.py
    (cd "$out/base" && "$python" "$script" "$out/evidence") > "$out/builder-$n.before"
    (cd "$out/candidate" && "$python" "$script" "$out/evidence") > "$out/builder-$n.after"
    cmp "$out/builder-$n.before" "$out/builder-$n.after"
    diff -ru "$out/base/sql/data" "$out/candidate/sql/data"
    cmp "$out/base/data/review/metadata/004_cyu_credits.md" "$out/candidate/data/review/metadata/004_cyu_credits.md"
    echo "$script: generated SQL, report and output identical"
done
# Test the shared ISBN inspection statements under the actual single-user runner.
reports=(sql/diagnostics/inspect_{312,313,315,317,318}_existing_isbn.sql)
(cd "$out/base" && "$python" scripts/review/run_standalone_author_review.py "$pg" "$out/author_cluster" "$out/standalone-before" "${reports[@]}")
"$python" scripts/review/run_standalone_author_review.py "$pg" "$out/author_cluster" "$out/standalone-after" "${reports[@]}"
for f in "$out/standalone-before/"*.sql; do cmp "$f" "$out/standalone-after/${f##*/}"; done
# Prepare a disposable published catalogue to compare the Bash audit interfaces.
unset PGHOSTADDR PGDATABASE PGSERVICE PGSERVICEFILE PGOPTIONS PGPASSWORD PGDATA
export PGHOST=127.0.0.1 PGPORT=55439 PGUSER=postgres PGTZ=UTC LC_ALL=C
password=$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')
"$pg/initdb" -D "$out/audit_cluster" -U postgres --locale=C.utf8 --auth=scram-sha-256 \
    --pwfile=/dev/stdin <<< "$password" > "$out/audit-init.log"
"$pg/pg_ctl" -D "$out/audit_cluster" -l "$out/audit-server.log" \
    -o "-h 127.0.0.1 -k '' -p $PGPORT -c jit=off" -w start
trap 'if "$pg/pg_ctl" -D "$out/audit_cluster" status >/dev/null 2>&1; then "$pg/pg_ctl" -D "$out/audit_cluster" -m fast -w stop; fi' EXIT
export PGPASSWORD="$password"
unset password
"$pg/createdb" -T template0 zuily_merge_test
"$pg/pg_restore" -1 --no-owner --no-acl -d zuily_merge_test dump/agregation-enriched-2310-324.dump
psql=("$pg/psql" -XqAt -v ON_ERROR_STOP=1 -d zuily_merge_test)
for report in "${reports[@]}"; do
    name=${report##*/}
    "${psql[@]}" -e -f "$out/base/$report" > "$out/$name.before"
    (cd "$out" && "${psql[@]}" -e -f "$root/$report") > "$out/$name.after"
    cmp "$out/$name.before" "$out/$name.after"
done
"${psql[@]}" -f sql/diagnostics/reviewed_catalogue_fingerprints.sql > "$out/fingerprints-before.txt"
"$pg/pg_ctl" -D "$out/audit_cluster" -m fast -w stop
for script in audit_equivalent_isbn_pairs audit_metadata_duplicate_pairs audit_edition_candidates audit_remaining_duplicates audit_duplicate_provenance; do
    for mode in inspect metadata broader editions inventory provenance invalid; do
        a=0 b=0
        (cd "$out/base" && bash "scripts/bash/$script.sh" "$pg" "$out/audit_cluster" "$mode") > "$out/$script-$mode.before" 2>&1 || a=$?
        bash "scripts/bash/$script.sh" "$pg" "$out/audit_cluster" "$mode" > "$out/$script-$mode.after" 2>&1 || b=$?
        [[ $a == "$b" && ( $a == 0 || $a == 2 ) ]]
        cmp "$out/$script-$mode.before" "$out/$script-$mode.after"
        echo "$script $mode: exact output, exit $a"
    done
done
"$pg/pg_ctl" -D "$out/audit_cluster" -l "$out/audit-server.log" \
    -o "-h 127.0.0.1 -k '' -p $PGPORT -c jit=off" -w start
"${psql[@]}" -f sql/diagnostics/reviewed_catalogue_fingerprints.sql > "$out/fingerprints-after.txt"
cmp "$out/fingerprints-before.txt" "$out/fingerprints-after.txt"
cmp dump/agregation-enriched-2310-324.fingerprints.txt "$out/fingerprints-after.txt"
echo 'All 23 published catalogue fingerprints preserved.'
