#!/usr/bin/env bash
set -euo pipefail
p=data/original/pdf/les-livres.net__lagregation-de-mathematiques.pdf
pdftotext -layout -f 3 -l 4 "$p" -
pdfinfo -url "$p" | grep -E '2100804553|2807315623|9782100804559|9782807315624' | cut -d'?' -f1 | sort -u
