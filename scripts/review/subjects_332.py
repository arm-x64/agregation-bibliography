"""Produce reviewed checkpoint 332 subject decisions, using an exact 331 JSON.
Every ID below was manually reviewed against its title/subtitle/volume.
Only classifications are edited; existing metadata is copied as identity guards.
"""
import csv
import hashlib
import json
import sys
from pathlib import Path

SOURCE_SHA256 = "282a4e6a6886103aa25881895c5011c56724c462e5ba71585369a929614198fb"
FIELDS = ["book_id", "title", "subtitle", "authors", "publisher", "publication_year",
          "edition_label", "volume", "isbn", "subject", "proposed_subject", "evidence"]

GROUPS = {
    "Algèbre": [12,109,235,253,262,281,298,330,373,377,418,459,469,473,474,483,490,
                513,575,583,629,638,644,658,659,660,661,666,682,687,691,699,352,521,731,732,745,755,772,782,784],
    "Algèbre linéaire": [81,158,159,267,318,404,417,447,516,673,674,705,706,753],
    "Algèbre; géométrie": [79,234,256,305,362,468,472,481,482,615,668,709,773],
    "Théorie des groupes": [247,329,369,514,536,590,598,617],
    "Algèbre; anneaux": [33,399],
    "Algèbre; anneaux et modules": [268],
    "Algèbre; théorie des corps": [263,264,553,566],
    "Algèbre; groupes de Lie": [360],
    "Algèbre; calcul formel": [255,308,656],
    "Géométrie": [25,85,103,118,168,315,322,423,446,485,504,505,506,507,508,509,510,511,
                 579,595,604,628,632,683,694,695,760,765,777],
    "Géométrie différentielle": [37,512,736,752],
    "Géométrie algébrique": [101,129],
    "Géométrie projective": [102,738],
    "Géométrie; topologie": [766],
    "Théorie des nombres": [47,97,119,170,213,293,309,338,345,380,462,647,721,757],
    "Théorie des nombres; cryptographie": [486,742],
    "Analyse": [41,42,43,108,111,114,151,171,178,244,332,348,381,385,402,409,437,
                467,470,471,475,527,551,567,568,569,576,577,600,618,619,623,624,
                637,662,663,664,665,680,684,685,686,700,724,774,775,778,456,457,770],
    "Analyse réelle": [148,532,533],
    "Analyse complexe": [38,238,240,241,296,392,398,558,565,717,718,719,720],
    "Analyse fonctionnelle": [30,58,98,150,165,274,378,384,401,443,771],
    "Analyse numérique": [96,320,368,379,390,391,488],
    "Analyse numérique; optimisation": [5,450],
    "Analyse numérique; équations différentielles": [56,605],
    "Équations aux dérivées partielles; analyse numérique": [60],
    "Équations aux dérivées partielles": [339,480,640],
    "Équations différentielles ordinaires": [444,478,479],
    "Équations différentielles": [90,145],
    "Analyse complexe; équations différentielles": [20],
    "Mesure et intégration": [48,358,500,534,540,601,697,769],
    "Mesure et intégration; probabilités": [27,672],
    "Mesure et intégration; analyse fonctionnelle": [422],
    "Calcul différentiel; calcul intégral": [106,363,625,654],
    "Calcul différentiel": [289,405,555,556,690],
    "Calcul différentiel; équations différentielles": [430,501],
    "Calcul différentiel; géométrie": [764],
    "Analyse; géométrie différentielle": [451],
    "Analyse de Fourier": [63,130,260,357,735],
    "Mesure et intégration; analyse de Fourier": [751],
    "Topologie": [94,220,531,578,643,670,767],
    "Topologie différentielle": [3115],
    "Topologie; analyse fonctionnelle": [87,173,280,347],
    "Topologie; analyse réelle": [374,692],
    "Topologie; analyse": [239,323],
    "Analyse fonctionnelle; calcul différentiel": [693],
    "Probabilités": [19,62,273,291,311,408,421,429,463,489,591,596,648,649,707,713,716],
    "Probabilités; processus stochastiques": [340],
    "Probabilités; statistique mathématique": [333],
    "Statistique mathématique": [257,626],
    "Algèbre; probabilités": [361,698],
    "Analyse; probabilités": [412],
    "Combinatoire": [24,387,750,785],
    "Combinatoire; théorie des graphes": [26,582],
    "Mathématiques discrètes": [518,734],
    "Informatique > Algorithmique": [154,192,195,201,205,207,208,209,221,222,225,230,231,302,704,739,740],
    "Informatique > Algorithmique du texte": [194,226],
    "Informatique > Logique et théorie des preuves": [189,229],
    "Logique mathématique": [190,191],
    "Logique": [196,224],
    "Informatique > Lambda-calcul": [275],
    "Cryptographie": [177,627],
    "Optimisation": [211],
}

EXTRA_EVIDENCE = {
    102: "Auteur, manuscrit (manifestation incertaine): https://perso.math.u-pem.fr/kloeckner.benoit/cours/Livre-geoproj2009.pdf#page=7",
    738: "Auteur, manuscrit: https://perso.math.u-pem.fr/kloeckner.benoit/cours/Livre-geoproj2009.pdf#page=7",
    3115: "Éditeur Princeton: https://press.princeton.edu/books/paperback/9780691048338/topology-from-the-differentiable-viewpoint",
}

def main():
    raw = Path(sys.argv[1]).read_bytes()
    assert hashlib.sha256(raw).hexdigest() == SOURCE_SHA256, "not the exact verified projection of 331"
    catalogue = json.loads(raw)
    assert catalogue["version"] == 331
    assert len(catalogue["books"]) == 2320
    assert sum(b["subject"] is None for b in catalogue["books"]) == 1572
    candidates = {b["book_id"]: b for b in catalogue["books"]}
    decisions = {}
    for subject, ids in GROUPS.items():
        for book_id in ids:
            assert book_id not in decisions, book_id
            row = candidates[book_id]
            assert row["subject"] is None and row["authors"], (book_id, row)
            witness = " — ".join(str(row[k]) for k in ("title", "subtitle", "volume") if row[k])
            decisions[book_id] = dict(
                {k: row[k] for k in FIELDS[:-2]}, proposed_subject=subject,
                evidence="Titre/sous-titre/volume du catalogue 331 : " + witness +
                         (" ; " + EXTRA_EVIDENCE[book_id] if book_id in EXTRA_EVIDENCE else ""))
    rows = [decisions[i] for i in sorted(decisions)]
    with Path(sys.argv[2]).open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=FIELDS, lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)
    data = "\n".join("\t".join("" if r[k] is None else str(r[k]) for k in FIELDS) for r in rows).encode()
    print(len(rows), hashlib.sha256(data).hexdigest())
    print("ISBN absents :", sum(r["isbn"] is None for r in rows))
    for subject, ids in GROUPS.items():
        print(len(ids), subject)

if __name__ == "__main__":
    main()
