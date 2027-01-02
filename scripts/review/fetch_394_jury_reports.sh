#!/usr/bin/env bash
set -euo pipefail
out="${1:?isolated evidence directory}"
mkdir -p "$out"
for year in 2004 2006; do
  url="https://math.univ-angers.fr/documents/rapport$year.pdf"
  curl -fsSL --max-time 40 --retry 0 "$url" -o "$out/rapport$year.pdf"
  file "$out/rapport$year.pdf"
  sha256sum "$out/rapport$year.pdf"
  pdfinfo "$out/rapport$year.pdf" | grep '^Pages:'
  pdftotext -layout "$out/rapport$year.pdf" "$out/rapport$year.txt"
done
