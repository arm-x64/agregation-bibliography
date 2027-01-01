#!/usr/bin/env bash
set -euo pipefail
for source in data/original/pdf/github.com__Naereen__Bibliographie-agregation-maths-option-info__blob__main__references.pdf data/original/pdf/jill-jenn.net___static__dog.pdf data/original/pdf/maths.ac-noumea.nc__IMG__pdf__bibliographie-agreg-int-maths.pdf; do
 echo "=== $source ==="
 pdfinfo -url "$source"
 pdftotext -layout "$source" -
done
