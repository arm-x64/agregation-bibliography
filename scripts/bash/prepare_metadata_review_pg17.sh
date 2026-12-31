#!/usr/bin/env bash
# Provision a private PostgreSQL 17 test cluster from the verified reviewed dump.
set -euo pipefail
repo=$(cd "$(dirname "$0")/../.." && pwd)
scratch=${1:?Provide a new scratch directory}
test ! -e "$scratch"
mkdir -p "$scratch/packages" "$scratch/root" "$scratch/socket"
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
"$bin/pg_ctl" -D "$scratch/cluster" -l "$scratch/server.log" -o "-h '' -k $scratch/socket -p 55439" start
"$bin/createdb" -h "$scratch/socket" -p 55439 metadata_review
"$bin/pg_restore" -h "$scratch/socket" -p 55439 --no-owner --no-acl --single-transaction -d metadata_review "$repo/dump/agregation-reviewed-2310.dump"
