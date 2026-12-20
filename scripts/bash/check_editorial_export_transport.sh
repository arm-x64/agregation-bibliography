#!/usr/bin/env bash
# Try PostgreSQL on loopback only; do not allow external connections.
set -euo pipefail
pg=$(realpath "$1")
cluster=$(realpath "$2")
log=$3
"$pg/pg_ctl" -D "$cluster" -l "$log" -o "-h 127.0.0.1 -k '' -p 55439 -c jit=off" -w -t 5 start || { tail -12 "$log"; exit 1; }
trap '"$pg/pg_ctl" -D "$cluster" -m fast -w stop' EXIT
"$pg/pg_isready" -h 127.0.0.1 -p 55439 -U postgres -d postgres
