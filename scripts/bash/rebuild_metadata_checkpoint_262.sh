#!/usr/bin/env bash
# Rebuild the protected 2310-record baseline and its reviewed metadata in a fresh offline PostgreSQL 17 cluster.
set -euo pipefail
repo=$(cd "$(dirname "$0")/../.." && pwd)
cd "$repo"
scratch=${1:?Provide a new scratch directory}
test ! -e "$scratch"
mkdir -p "$scratch/packages" "$scratch/root"
scratch=$(realpath "$scratch")
base=https://deb.debian.org/debian/pool/main/p/postgresql-17
for package in postgresql-17 postgresql-client-17; do
    filename="${package}_17.12-0+deb13u1_amd64.deb"
    curl -fsSL --retry 2 "$base/$filename" -o "$scratch/packages/$filename"
    dpkg-deb -x "$scratch/packages/$filename" "$scratch/root"
done
bin="$scratch/root/usr/lib/postgresql/17/bin"
share="$scratch/root/usr/share/postgresql/17"
export LD_LIBRARY_PATH="$scratch/root/usr/lib/x86_64-linux-gnu:${LD_LIBRARY_PATH:-}"
(cd "$repo/dump" && sha256sum -c agregation-reviewed-2310.dump.sha256)
"$bin/initdb" -D "$scratch/cluster" -L "$share" --locale=C.utf8 --auth=trust
inputs=(dump/agregation-reviewed-2310.dump)
for i in $(seq 214 262); do
    mapfile -t matched < <(find sql/data -maxdepth 1 -name "${i}_*.sql" ! -name '*preview.sql' | sort)
    test "${#matched[@]}" = 1
    inputs+=("${matched[0]}")
done
python3 scripts/review/run_standalone_author_review.py "$bin" "$scratch/cluster" "$scratch/replay" "${inputs[@]}" sql/10_validate_database.sql sql/diagnostics/audit_metadata_final_checkpoint.sql sql/diagnostics/audit_reviewed_metadata.sql
