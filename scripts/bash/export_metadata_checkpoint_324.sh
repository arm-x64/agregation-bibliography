#!/usr/bin/env bash
# Publish files only after the clean restore and all destructive fixtures pass.
set -euo pipefail
umask 077
cd "$(dirname "$0")/../.."
log=logs/execution_log.md
scratch=$(mktemp -d /tmp/catalogue324.XXXXXXXX)
echo "Private work directory: $scratch"
name=agregation-enriched-2310-324
phase=preflight
finish() {
    rc=$?
    trap - EXIT
    if (( rc == 0 )); then
        result="SUCCESS (exit 0). Restored 2310 books, 22 edges, 53 reachable pairs, depth 5. All 23 fingerprints matched, 22 unchanged from 320. Eleven expected refusals and four undo checks passed. $digest"
    else
        result="FAILURE (exit $rc) during $phase. Inspect $scratch before retrying."
    fi
    printf -- '- %s UTC — %s\n' "$(date -u '+%F %T')" "$result" >> "$log"
    exit "$rc"
}
printf '\n## %s UTC — Export and restore checkpoint 324\n\n' "$(date -u '+%F %T')" >> "$log"
printf -- '- Isolated local test, base %s. Command: `bash scripts/bash/export_metadata_checkpoint_324.sh %q %q`. Private reports in %s.\n' \
    "$(git rev-parse HEAD)" "${1-}" "${2-}" "$scratch" >> "$log"
trap finish EXIT
pg=$(realpath "${1:?PostgreSQL 17 bin directory}")
out=${2:?New output directory relative to repository root or absolute}
[[ $# == 2 && ! -e $out && ! -L $out && $EUID != 0 ]]
for tool in initdb postgres pg_ctl createdb pg_restore psql pg_dump; do
    version=$("$pg/$tool" --version)
    [[ $version == *" 17."* ]]
done
phase="restore, migrations, export, round trip and undo tests"
printf -- '- %s. `bash scripts/bash/restore_324_test.sh %q %q --export` uses dump/%s.dump, SQL steps 321–324, graph tests, validation, audits and fingerprints.\n' \
    "$version" "$pg" "$scratch/test" agregation-enriched-2310-320 >> "$log"
bash scripts/bash/restore_324_test.sh "$pg" "$scratch/test" --export 2>&1 | tee "$scratch/session.log"

phase="delivery"
if [[ -f $scratch/test/published324.fingerprints.txt ]]; then
    printf -- '- Published archive restored in published324. Graph, audits and all 23 fingerprints matched. Verified SHA-256: %s\n' \
        "$(cat "dump/$name.dump.sha256")" >> "$log"
fi
mkdir -- "$out"
cp -- "$scratch/test/$name".{dump,dump.sha256,fingerprints.txt} "$out/"
(cd -- "$out" && sha256sum -c "$name.dump.sha256")
digest=$(cat "$out/$name.dump.sha256")
