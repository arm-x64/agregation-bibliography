#!/usr/bin/env bash
# Extract Debian 13 packages locally; no administrative privileges required.
set -euo pipefail
out=$(realpath -m "${1:?new package directory}")
mkdir "$out"
base=https://deb.debian.org/debian/pool/main/p/postgresql-17
for package in postgresql-17 postgresql-client-17; do
    file="${package}_17.12-0+deb13u1_amd64.deb"
    curl -fsSL --retry 2 "$base/$file" -o "$out/$file"
    dpkg-deb -x "$out/$file" "$out"
done
ldd "$out/usr/lib/postgresql/17/bin/postgres"
ldd "$out/usr/lib/postgresql/17/bin/psql"
