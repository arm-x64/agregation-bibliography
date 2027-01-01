#!/bin/bash
set -euo pipefail
base=../bib-370-metadata/data/original
for p in "$base/pdf/agreg.skyost.eu__bibliographie.pdf" "$base/pdf/h-k.fr__antoine.barrier.pdf"; do
  echo "=== $p ==="; pdfinfo -url "$p" | grep -Ei 'isbn|/dp/|978[0-9-]{10,}' || true
  pdftotext -layout "$p" - | grep -Ei 'isbn|978[0-9-]{10,}' || true
done
printf '\n=== skyost archived HTML identifiers ===\n'
grep -Eoi 'ISBN[^<]{0,40}|978[0-9-]{10,}|/dp/[0-9X]{10}' "$base/html/agreg.skyost.eu__bibliographie.html" | sort -u || true
printf '\n=== source links for 1995/1998 ===\n'
pdfinfo -url "$base/pdf/les-livres.net__lagregation-de-mathematiques.pdf" | grep -E '2340120845|234009979X|9782340120846|9782340099791'
pdftotext -layout "$base/pdf/les-livres.net__lagregation-de-mathematiques.pdf" - | grep -A5 -B2 -E 'Léon Lévy|Mathieu Kieffer'
grep -n -C1 '88947406' "$base/html/cyu.libguides.com__c.php-questionmark-g=673239-ampersand-p=5093681.html" | cut -c1-350
