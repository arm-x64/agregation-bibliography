#!/bin/bash
set -euo pipefail
dir=../bib-pg17-20261224/patrois-documents
src="$dir/système-fonctions-itérées-Hamzaoui.pdf"
sha256sum "$src"
gs -q -dSAFER -dBATCH -dNOPAUSE -sDEVICE=pdfwrite -sOutputFile="$dir/Hamzaoui-converted.pdf" "$src"
pdftotext -f 1 -l 1 -layout "$dir/Hamzaoui-converted.pdf" -
