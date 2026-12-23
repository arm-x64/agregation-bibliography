#!/bin/sh
set -eu
dest="${1:?output directory required}"
mkdir -p "$dest"
pdftotext -layout data/original/pdf/perso.ens-rennes.fr__pierre.le-barbenchon__ref.pdf "$dest/rennes-ref.txt"
pdftotext -layout data/original/pdf/github.com__Naereen__Bibliographie-agregation-maths-option-info__blob__main__references.pdf "$dest/naereen-ref.txt"
pdftotext -layout data/original/pdf/nicolas.patrois.free.fr__maths__agregation__index.pdf "$dest/patrois-ref.txt"
