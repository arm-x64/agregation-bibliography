"""Flag broad domain decisions lacking an obvious word in bibliographic titles.
Heuristic for manual review only; never edits a catalogue or CSV.
"""
import csv
import re
import sys
import unicodedata


def norm(s):
    return "".join(c for c in unicodedata.normalize("NFD", s.lower())
                   if unicodedata.category(c) != "Mn")


rules = {
    "Algèbre": r"algeb|ring|field|polynom|group|module|matri",
    "Analyse": r"analys|suite|seri|fonction|integr|deriv|calcul|equation|converg|limit|differen|Fourier",
    "Géométrie": r"geometr|eucl|affin|project|conic|courb|surface|fractal|triangle|polyhed|polygon",
    "Probabilités": r"probab|random|hasard|chance|aleatoir|stochast|martingal|brownian",
    "Statistique mathématique": r"statisti|estimat|regression|infer|data",
    "Informatique > Algorithmique": r"algorith|computer programming|\bcomplexit|\btri\b|\bsearch",
}
with open(sys.argv[1], newline="", encoding="utf-8") as f:
    for row in csv.DictReader(f):
        subject = row["proposed_subject"]
        witness = " — ".join(row[k] for k in ("title", "subtitle", "volume") if row[k])
        if subject in rules and not re.search(rules[subject], norm(witness), re.I):
            print(row["book_id"], subject, witness, sep=" | ")
