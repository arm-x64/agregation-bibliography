import csv

columns = ["title", "author", "publisher", "year",
           "ISBN", "edition", "subject", "number_of_copies"]

rows = [
    ["E. Ramis, C. Deschamps, J. Odoux",
        "Cours de mathématiques spéciales, tomes 3 et 4", "", "", ""],
    ["Cl. Zuily, H. Queffélec", "Éléments d'analyse pour l'agrégation", "", "", ""],
    ["X. Gourdon", "Les maths en tête : Analyse", "", "", ""],
    ["J.-P. Demailly", "Analyse numérique et équations différentielles", "", "", ""],
    ["H. Brézis", "Analyse fonctionnelle", "", "", ""],
    ["W. Rudin", "Principes d'analyse mathématique", "", "", ""],
    ["W. Rudin", "Analyse réelle et complexe", "", "", ""],
]
path = "agregmaths.free.fr__doc__divers__malle-lyon.csv"
with open(path, "w", newline="", encoding="utf-8-sig") as f:
    w = csv.writer(f)
    w.writerow(["author", "title", "publisher", "year", "edition"])
    w.writerows(rows)
print(path, len(rows), "entries")
