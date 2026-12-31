#!/usr/bin/env bash
# Provision a private PostgreSQL 17 test cluster from the verified reviewed dump.
set -euo pipefail
repo=$(cd "$(dirname "$0")/../.." && pwd)
source "$repo/scripts/bash/metadata_review_pg17.sh"
prepare_metadata_pg17 "${1:?Provide a new scratch directory}" socket
"$bin/pg_ctl" -D "$scratch/cluster" -l "$scratch/server.log" -o "-h '' -k $scratch/socket -p 55439" start
"$bin/createdb" -h "$scratch/socket" -p 55439 metadata_review
"$bin/pg_restore" -h "$scratch/socket" -p 55439 --no-owner --no-acl --single-transaction -d metadata_review "$repo/dump/agregation-reviewed-2310.dump"
