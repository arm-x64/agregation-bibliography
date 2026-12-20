#!/usr/bin/env bash
set -euo pipefail
pg=$1
cluster=$2
output=$3
mkdir -p "$output"
bash scripts/bash/audit_remaining_duplicates.sh "$pg" "$cluster" inventory > "$output/inventory.txt"
bash scripts/bash/audit_remaining_duplicates.sh "$pg" "$cluster" inspect > "$output/isbn.txt"
python3 scripts/python/summarize_duplicate_inventory.py "$output/inventory.txt" "$output/isbn.txt"
