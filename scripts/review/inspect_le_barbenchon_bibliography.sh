#!/usr/bin/env bash
set -euo pipefail
out="${1:?scratch output path}"
mkdir -p "$out"
curl --fail --location --max-time 60 --silent --show-error 'https://perso.ens-rennes.fr/pierre.le-barbenchon/Agregation.pdf' -o "$out/Agregation.pdf"
sha256sum "$out/Agregation.pdf"
pdfinfo "$out/Agregation.pdf" | grep -E '^Pages:'
pdftotext -layout -f 524 "$out/Agregation.pdf" "$out/bibliography.txt"
grep -E -A 2 '\[(BG10|EA08|FGN03|FGN13b|FGN14|FGN12|FGN18|FGN09|FGN13a|GJ79|HAU07|JOL16|LES12|LS15|NN07|QSS07|ROU09|ST15|DNR04)\]' "$out/bibliography.txt"
