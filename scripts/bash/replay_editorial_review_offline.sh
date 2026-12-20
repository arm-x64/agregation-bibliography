#!/usr/bin/env bash
# Run from the repository root with PostgreSQL 17 binaries and a new scratch path.
set -euo pipefail
pg=$(realpath "$1")
out=$(realpath -m "$2")
archive=dump/agregation-authors-1797767456.dump
test -f "$archive"
test ! -e "$out"
mkdir -p "$out"
"$pg/initdb" -D "$out/cluster" -U postgres -A trust --encoding=UTF8 --locale=C.utf8 >"$out/initdb.log"
runner=(python3 scripts/review/run_standalone_author_review.py "$pg" "$out/cluster")
diagnostic=sql/diagnostics/editorial_replay_fingerprints.sql
"${runner[@]}" "$out/before" "$archive" sql/migrations/006_authors.sql \
 sql/data/{08_people,09_remaining,10_ocr}.sql sql/data/fragments/[0-9]*.sql \
 sql/data/{11_credits35,12_credits17,13_credits11,14_credits08,15_authority_checks}.sql \
 sql/10_validate_database.sql "$diagnostic"
"${runner[@]}" "$out/after" \
 sql/diagnostics/verify_credit_599.sql \
 sql/data/16_delcourt_jury_preview.sql sql/data/16_delcourt_jury_apply.sql sql/diagnostics/verify_delcourt_jury_provenance.sql \
 sql/data/17_relink_arnaudies_fraysse_preview.sql sql/data/17_relink_arnaudies_fraysse_apply.sql sql/diagnostics/verify_arnaudies_fraysse_relink.sql \
 sql/data/18_ramis_two_editorial_links_preview.sql sql/data/18_ramis_two_editorial_links_apply.sql sql/diagnostics/verify_ramis_editorial_links.sql \
 sql/10_validate_database.sql "$diagnostic"
for phase in before after; do
 grep -E '(raw_hash|holdings_hash|dependencies_hash) = ' "$out/$phase/"*-editorial_replay_fingerprints.log >"$out/$phase.fingerprints"
 test "$(wc -l < "$out/$phase.fingerprints")" -eq 3
done
cmp "$out/before.fingerprints" "$out/after.fingerprints"
echo 'Verified: raw source content, holdings and dependency fingerprints unchanged.'
grep -E '(books|source_rows|source_links|holdings) = ' "$out/after/"*-editorial_replay_fingerprints.log
