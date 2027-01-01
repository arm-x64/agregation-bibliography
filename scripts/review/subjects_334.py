"""Produce reviewed checkpoint 334 classifications from the exact 333 projection.
Each explicit ID has been reviewed against its title, subtitle and volume.
No inferred editions or ISBNs; the other fields are copied as identity guards.
"""
import csv
import hashlib
import json
import sys
from pathlib import Path

SOURCE_SHA256 = "f1bef812cfdc7c27a2272389045967a8831c978e7d62cc507fe48f58da1278e7"
FIELDS = ["book_id", "title", "subtitle", "authors", "publisher", "publication_year",
          "edition_label", "volume", "isbn", "subject", "proposed_subject", "evidence"]

GROUPS = {'Théorie des nombres': [17,
                         55,
                         714,
                         728,
                         730,
                         830,
                         922,
                         1068,
                         2736,
                         2749,
                         2837,
                         2902],
 'Algèbre; théorie de Galois': [1012, 3090],
 'Algèbre; formes quadratiques': [243, 1040],
 'Algèbre; polynômes': [9],
 'Algèbre; théorie des représentations': [80, 3104],
 'Algèbre linéaire': [812, 394],
 'Théorie des groupes': [3102],
 'Algèbre; théorie des corps': [2963],
 'Algèbre; calcul formel': [1055],
 'Algèbre': [2435],
 'Géométrie': [10, 99, 727, 759, 2518],
 'Analyse complexe': [1618, 1619, 3140],
 'Analyse; théorie des distributions': [29, 180, 580, 3056],
 'Analyse réelle': [522, 2591],
 'Calcul différentiel': [327, 768, 2780],
 'Analyse; calcul intégral': [2454],
 'Analyse numérique': [133, 143, 852, 956, 2927, 612, 2735, 851, 2492],
 'Analyse numérique; équations différentielles': [726],
 'Analyse; probabilités': [597],
 'Analyse; développements asymptotiques': [65],
 'Analyse; fonctions convexes': [141],
 'Analyse fonctionnelle; points fixes': [162],
 'Analyse; fonctions spéciales': [307, 366, 2973],
 "Analyse; théorie de l'approximation": [435],
 'Analyse': [371, 2455],
 'Topologie': [2452],
 'Topologie; analyse réelle': [2436],
 'Analyse fonctionnelle; calcul différentiel': [2437],
 'Analyse fonctionnelle': [2456],
 'Probabilités; processus stochastiques': [23,
                                           28,
                                           93,
                                           502,
                                           121,
                                           831,
                                           2838,
                                           383,
                                           585,
                                           780,
                                           781,
                                           829,
                                           3180,
                                           874,
                                           2864,
                                           2983,
                                           3184,
                                           3196],
 'Probabilités; simulation': [3192],
 'Probabilités': [975],
 'Systèmes dynamiques': [350, 890, 2638, 3014, 3047, 3145, 3146],
 'Économétrie': [711, 2724],
 'Théorie du contrôle': [356],
 'Informatique > Compilation': [182, 216, 217, 1565, 2545, 2546, 2547],
 'Informatique > Langages formels et automates': [188, 337, 1568, 2565, 2745],
 'Informatique > Langages formels et calculabilité': [200],
 'Informatique > Décidabilité et calculabilité': [161,
                                                  184,
                                                  212,
                                                  228,
                                                  304,
                                                  2564,
                                                  2647,
                                                  2909],
 'Informatique > Complexité': [183, 3160, 2216],
 'Informatique > Informatique théorique': [197],
 'Informatique > Langages de programmation': [218, 1585, 2925, 283, 2817],
 'Informatique > Programmation': [560, 971, 1646, 2531, 3161, 3162],
 'Informatique > Algorithmique': [741, 2757, 3156],
 'Informatique > Logique et théorie des preuves': [223, 301, 1561, 979],
 'Informatique > Réécriture': [186, 187],
 'Logique mathématique': [826],
 'Théorie des ensembles': [749],
 'Combinatoire; théorie des graphes': [2921],
 'Combinatoire; théorie des nombres': [310],
 'Combinatoire; calcul formel': [842],
 'Cryptographie': [494, 2577],
 'Histoire des mathématiques': [493, 1044, 681],
 'Traitement du signal': [520, 498, 2573],
 "Informatique > Traitement d'images": [563],
 'Mécanique': [541, 544],
 'Mathématiques de la musique': [454]}

EXTRA_EVIDENCE = {9: 'Éditeur, titre/ISBN et résultants : '
    'https://www.editions-hermann.fr/livre/elimination-le-cas-d-une-variable-francois-apery',
 28: 'Éditeur CUP, contenu thématique : '
     'https://www.cambridge.org/core/books/percolation/75F54872F9FE1DFDB2EE95B37E0BC382',
 29: "Éditeur, ouvrage de l'auteur (titre abrégé dans la notice ; "
     'manifestation non déduite) : '
     'https://portail.polytechnique.edu/editions/catalogue/sciences-fondamentales/mathematiques/cours-danalyse',
 65: 'Bibliothèque CICESE : '
     'https://biblioteca.cicese.mx/catalogo/libros/ficha.php?id=5396 ; contenu '
     ': https://www.iri.upc.edu/people/thomas/Collection/details/27634.html',
 80: 'Éditeur Springer, groupes et algèbres de Lie : '
     'https://link.springer.com/book/10.1007/978-1-4612-0979-9',
 93: 'Éditeur Springer, sujet commun aux éditions, sans attribuer une édition '
     ': https://link.springer.com/book/10.1007/978-3-662-03981-6',
 141: "Éditeur, même titre et premier auteur, sans déduire le crédit d'auteur "
      ': '
      'https://shop.elsevier.com/books/convex-functions/roberts/978-0-12-589740-2',
 143: 'Catalogue universitaire, titre et approximation : '
      'https://maktabati.univ-usto.dz/pmb_gm/index.php?id=5482&lvl=notice_display',
 162: 'Catalogue KAIST : '
      'https://library.kaist.ac.kr/search/ctlgSearch/posesn/view.do?bibctrlno=10016&se=b0&ty=B '
      '; compte rendu : '
      'https://acta.bibl.u-szeged.hu/14526/1/math_037_fasc_001_002_165-175.pdf#page=10',
 197: 'Éditeur Dunod : '
      'https://www.dunod.com/sciences-techniques/mathematiques-informatique-cours-et-exercices-corriges',
 200: 'Catalogue universitaire : '
      'https://catalogue1.biblio.enp.edu.dz/index.php?id=13092&lvl=notice_display',
 307: 'Éditeur Cépaduès : '
      'https://www.cepadues.com/livres/collections/pratiques-mathematiques/706-pratiques-mathematiques-les-fonctions-speciales-vues-par-les-problemes-9782854288988.html',
 310: "Bibliographie de l'auteur : https://math.colgate.edu/~aaron/ ; "
      'catalogue national : '
      'https://bibliotek.dk/materiale/ramsey-theory-on-the-integers_bruce-m-landman/work-of%3A820050-katalog%3A9920727470805762',
 350: 'Catalogue INRAE : '
      'https://belinrae.inrae.fr/index.php?id=213518&lvl=notice_display',
 356: 'Programme officiel Sorbonne : '
      'https://sciences.sorbonne-universite.fr/sites/default/files/media/2024-07/brochuremaster2425_4.pdf#page=24',
 366: 'Éditeur Wiley : '
      'https://www.wiley.com/en-gb/special-functions-an-introduction-to-the-classical-functions-of-mathematical-physics-p-9780471113133',
 371: 'Page auteur : https://math.univ-lyon1.fr/~caldero/ ; rapport IREM : '
      'https://math.univ-lyon1.fr/irem/IMG/pdf/2019_03_27_rapport_activites_2018.pdf#page=11',
 597: 'Rapport du jury, sous-titre et ISBN : '
      'https://media.devenirenseignant.gouv.fr/file/interne/97/8/Rj-2020-agregation-interne-mathematiques_1360978.pdf#page=51',
 726: 'Catalogue IRMA, tome et ISBN : '
      'https://bibmath.math.unistra.fr/Record.htm?idlist=625&record=19546735124913649179',
 842: 'Éditeur et ISBN : '
      'https://www.routledge.com/A-B/Petkovsek-Wilf-Zeilberger/p/book/9781568810638 '
      '; page auteur : https://www2.math.upenn.edu/~wilf/AeqB.html',
 1012: 'Éditeur, 2e édition et ISBN : '
       'https://www.editions-ellipses.fr/fr/accueil/4897-theorie-de-galois-niveau-l3-m1-2e-edition-9782729842772.html',
 2435: 'Catalogue IRMA (ISBN et tome) : '
       'https://bibmath.math.unistra.fr/Record.htm?idlist=196&record=19505147157913233299 '
       '; librairie universitaire, titre : '
       'https://shop.pub-ulb.be/product/show/9782130458357/cours-de-mathematiques-speciales-tome-1-algebre',
 2436: 'Catalogue IRMA (ISBN et tome) : '
       'https://bibmath.math.unistra.fr/Record.htm?idlist=196&record=19505147157913233299 '
       '; jury : '
       'https://interne.agreg.org/data/uploads/rapports/ai2018.pdf#page=82',
 2437: 'Catalogue IRMA (ISBN et tome) : '
       'https://bibmath.math.unistra.fr/Record.htm?idlist=196&record=19505147157913233299 '
       '; jury : '
       'https://interne.agreg.org/data/uploads/rapports/ai2018.pdf#page=82',
 2452: 'Catalogue bibliothèque Liège, sous-titre et ISBN : '
       'https://mabibli.be/node/1056015?page=3',
 2454: 'Rapport du jury, sous-titre et ISBN : '
       'https://www.devenirenseignant.gouv.fr/media/8945/download#page=83',
 2455: 'Catalogue bibliothèque Liège, sous-titre et ISBN : '
       'https://mabibli.be/node/10867389',
 2456: 'Rapport du jury, sous-titre et ISBN : '
       'https://media.devenirenseignant.gouv.fr/file/interne/97/8/Rj-2020-agregation-interne-mathematiques_1360978.pdf#page=58'}

# Additional individually verified records, not inferred from generic titles.
GROUPS["Analyse numérique"].append(725)
GROUPS["Analyse; théorie des distributions"].append(523)
GROUPS["Combinatoire; fonctions génératrices"] = [1086]
EXTRA_EVIDENCE.update({
    725: "Catalogue universitaire, tome 1 et ISBN : https://repository.univ-setif.dz/1/pmb-science/opac_css/index.php?id=49&lvl=indexint_see&main=",
    1086: "Bibliographie NIST (2e, ISBN papier) : https://dlmf.nist.gov/bib/W ; éditeur, sommaire de la version électronique sans attribuer son ISBN : https://www.sciencedirect.com/book/9780080571515/generatingfunctionology",
    523: "Éditeur et ISBN : https://www.editions-ellipses.fr/fr/accueil/1629-distributions-9782729847791.html ; catalogue universitaire, distributions de Schwartz : https://catalogue.univ-mosta.dz/bc/index.php?id=702&lvl=indexint_see&main=0",
})

def main():
    raw = Path(sys.argv[1]).read_bytes()
    assert hashlib.sha256(raw).hexdigest() == SOURCE_SHA256, "not the exact verified projection of 333"
    catalogue = json.loads(raw)
    assert catalogue["version"] == 333
    assert len(catalogue["books"]) == 2320
    assert sum(b["subject"] is None for b in catalogue["books"]) == 512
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
                evidence="Titre/sous-titre/volume du catalogue 333 : " + witness +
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
