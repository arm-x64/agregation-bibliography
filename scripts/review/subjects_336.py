"""Produce reviewed checkpoint 336 classifications from the exact 335 projection.
Each explicit ID has been reviewed against its title, subtitle and volume.
No inferred editions or ISBNs; the other fields are copied as identity guards.
"""
import csv
import hashlib
import json
import sys
from pathlib import Path

SOURCE_SHA256 = "4e89dbd789830102aa5479e6d61bf778c670473d0061fbca46e0386ba5b2f348"
FIELDS = ["book_id", "title", "subtitle", "authors", "publisher", "publication_year",
          "edition_label", "volume", "isbn", "subject", "proposed_subject", "evidence"]

# Generalist means known transverse content (not a fallback for unresolved identity).
GROUPS = {
    "Mathématiques générales": [
        3,172,252,336,342,372,375,376,403,410,411,413,415,440,464,491,492,499,
        535,571,573,574,584,609,610,620,621,633,634,635,636,657,708,737,746,747,
        806,866,867,868,869,871,924,926,957,1005,1015,1024,1029,1033,
        1542,1595,1603,1650,1651,1655,1656,1685,1698,1699,1700,1706,1707,
        1708,1709,1710,1711,1712,1713,1883,1884,1885,1925,1926,1927,1928,
        1930,1931,1934,1943,1945,1946,1947,1950,1952,1954,1955,1956,
        1989,1990,1991,1992,1993,1994,1995,1998,2001,2006,2009,2010,2011,
        2052,2053,2196,2380,2385,2386,2401,2411,2469,2498,2548,2575,2576,2614,
        2655,2656,2663,2664,2666,2732,2814,3044,3065,3086,3087,3147,3148,3149
    ],
    "Mathématiques; informatique": [341,1944,2387],
    "Mathématiques appliquées": [146,748,888,954],
    "Modélisation mathématique": [61],
    "Algèbre; géométrie": [2505],
    "Algèbre; analyse": [783,807,2051],
    "Théorie des nombres": [349],
    "Théorie des nombres; mathématiques appliquées": [572],
    "Didactique des mathématiques; TICE": [448],
    "Informatique": [181,2533,2847],
    "Informatique > Informatique théorique": [2569],
    "Équations différentielles": [1583],
    "Combinatoire; algèbre linéaire": [1584],
    "Analyse; optimisation": [438],
}
EXTRA_EVIDENCE = {}
def witness(ids, evidence):
    for book_id in ids:
        EXTRA_EVIDENCE[book_id] = evidence

witness([3,3147,3148], "Éditeur Springer, thèmes transversaux communs aux éditions, traduction et manifestation non inférées : https://link.springer.com/book/10.1007/978-3-662-04315-8 ; https://link.springer.com/book/10.1007/978-3-662-44205-0")
witness([172,924,2401], "Catalogue universitaire, cours complet de tous les thèmes du programme : https://bib.univ-adrar.edu.dz/opac_css/index.php?id=651&l_typdoc=&lvl=publisher_see&nb_per_page_custom=25&nbr_lignes=414&page=14")
witness([342], "Catalogues universitaires, mêmes auteurs et programme CPGE intégral : https://pmb.univ-guelma.dz/opac_css/index.php?id=32608&lvl=notice_display ; https://catalogue.univ-relizane.dz/bc/opac_css/index.php?id=11286&lvl=author_see")
witness([375,413,867,1700,2010], "Éditeur, série des licences couvrant plusieurs thèmes ; L2 explicite au titre, édition non déduite : https://www.dunod.com/sciences-techniques/mathematiques-tout-en-un-pour-licence-3")
witness([866,2009], "Éditeur, ensemble du programme L1 : https://www.dunod.com/sciences-techniques/mathematiques-tout-en-un-pour-licence-1-1")
witness([868,2011], "Éditeur, tronc commun L3 algèbre/géométrie/analyse/probabilités : https://www.dunod.com/sciences-techniques/mathematiques-tout-en-un-pour-licence-3")
witness([491,492,2575,2576], "Catalogues institutionnels, sommaires des tomes 1 et 2, différentes éditions sans attribution de manifestation : https://bibliotheque.ensma.fr/index.php?id=3158&lvl=author_see ; https://catalogue.univ-mosta.dz/fst/index.php?id=429&lvl=serie_see")
witness([620,2663], "Éditeur, programme première année : https://www.dunod.com/sciences-techniques/cours-mathematiques-du-premier-cycle-exercices-indications-solutions-reponses")
witness([621,2664], "Catalogue universitaire, deux années et thèmes de la seconde année : https://mediatheque.ifs.sn/index.php?id=50399&lvl=notice_display")
witness([633], "Éditeur, année de colles de mathématiques MP : https://www.calvage-et-mounet.fr/ouvrages/articles/le-jardin-d-eiden-une-annee-de-colles-en-math-spe-mp-jean-denis-eiden")
witness([635], "Éditeur, tome 1, problèmes olympiens : https://cassini.fr/50-solutions-d-expert.html")
witness([636], "Éditeur, tome 2, problèmes olympiens : https://cassini.fr/51-solutions-d-expert.html")
witness([657], "Présentation éditoriale, ISBN et exercices de concours Mines-Ponts : https://webusers.imj-prg.fr/~rached.mneimne/CM/IMG/pdf/rande-2009-07-press.pdf#page=1")
witness([957,3065], "Présentation éditoriale, algèbre/géométrie/analyse/probabilités, ISBN exact pour 957 : https://webusers.imj-prg.fr/~rached.mneimne/CM/IMG/pdf/max-2012-press.pdf#page=1")
witness([1542,1650,1994], "Éditeur et page auteur, thèmes du programme de mathématiques : https://www.h-k.fr/agreg.maths.001OA-ed2 ; https://www.gpeyre.com/objectifagregation/")
witness([2196,3149], "Éditeur, contre-exemples de tous domaines ; édition antérieure de 3149 non réattribuée : https://www.editions-ellipses.fr/fr/accueil/5328-les-contre-exemples-en-mathematiques-9782729834180.html")
witness([341,1944,2387], "Éditeur et page auteur, mathématiques et informatique, plusieurs disciplines : https://www.dunod.com/prepas-concours/131-developpements-pour-oral-agregation-externe-mathematiquesinformatique ; https://lesesvre.perso.math.cnrs.fr/agreg.html")
witness([1947], "Éditeur, ISBN et exposés de toutes matières : https://www.deboecksuperieur.com/livre/9782807321533-lecons-d-oral-pour-l-agregation-de-mathematiques")
witness([2505], "Catalogue universitaire de la 2e édition (1997), même œuvre, algèbre/géométrie sans déduire une manifestation : https://pmb.univ-batna2.dz/opac_css/index.php?dcote=&id=24&lcote=3&location=7&lvl=section_see&main=&nb_per_page_custom=200&nbr_lignes=1465&nc=0&page=4&plettreaut=&ssub=0")
witness([438], "Éditeur, titre et date exacts, analyse/optimisation (avec matrices) : https://link.springer.com/book/10.1007/978-3-319-68631-8")
witness([571,2614], "Notice du tome 1, recueil pluridisciplinaire de leçons de Bordeaux : https://mediatheque-ifm.org/index.php?id=35866&lvl=notice_display ; https://www.eyrolles.com/Sciences/Livre/lecons-de-mathematiques-d-aujourd-hui-tome-1-9782842251659/")
witness([573], "Librairie, volume et ISBN exacts, sommaire de sujets distincts : https://www.eyrolles.com/Sciences/Livre/lecons-de-mathematiques-d-aujourd-hui-volume-3--9782842250829/")
witness([336], "Fiche de référence originale, développements pour concours : https://agreg-maths.fr/ressources/references/336")
witness([349], "Page auteur et bibliothèque Lyon 1, arithmétique : https://www.math.univ-paris13.fr/~boyer/calvage2.html ; https://portaildoc.univ-lyon1.fr/les-collections/explorer-par-themes/petit-compagnon-des-nombres-et-de-leurs-applications")
witness([806,2814], "Librairie, volume 2 et ISBN, quinze chapitres ; rapport jury : https://www.decitre.fr/livres/agregation-interne-de-mathematiques-9782130489801.html ; https://www.devenirenseignant.gouv.fr/media/8945/download#page=84")
witness([807,2051], "Librairie, tome 3 et ISBN, chapitres algèbre et analyse ; catalogue BnF de la série : https://www.chasse-aux-livres.fr/prix/2130496369/agregation-interne-de-mathematiques-tome-3-pierre-meunier-9782130496366 ; https://catalogue.bnf.fr/affiner.do?afficheRegroup=false&critereRecherche=&index=SujConstr&listeAffinages=FacSujAutres_11932434%3BFacSujAutres_13587467%3BFacDat_1900.0%211999.9%3BAUT3_12447612&motRecherche=&nbResultParPage=100&numNotice=11932434_&triResultParPage=0&trouveDansFiltre=NoticePUB&typeNotice=")
witness([448], "Éditeur ENS, même matière dans éditions distinctes, sans déduire éditeur/année de cette notice : https://catalogue-editions.ens-lyon.fr/FR/livre/?GCOI=29021100684190 ; https://catalogue-editions.ens-lyon.fr/fr/livre/?GCOI=29021100107980&Person_ID=6309&fa=author")
witness([403,411,1698], "Éditeur, cours complet MP/MP*/MPI/MPI* et programme, édition non déduite : https://www.dunod.com/prepas-concours/maths-tout-en-un-mpmp-mpimpi-0 ; catalogue universitaire : https://documentation.univ-biskra.dz/opac_css/index.php?id=115977&lvl=notice_display")
witness([410], "Éditeur, série de maths MPSI, programme complet : https://www.dunod.com/prepas-concours/maths-mpsi-mp2i-tout-en-un-1")
witness([146,888], "Éditeur, titre et ISBN français exact pour 888, applications diverses (crédits existants inchangés) : https://link.springer.com/book/10.1007/978-0-387-69213-5")
witness([954], "Catalogue institutionnel et Publimath, mathématiques appliquées L3 et sommaire : https://catalogue-biblio.univ-setif.dz/opac/index.php?id=116578&lvl=notice_display ; https://publimath.fr/m1u09011/")
witness([572], "Éditeur, ISBN et tome 2, accent sur nombres et applications : https://cassini.fr/64-lecons-de-mathematiques-d-aujourd-hui-vol-2.html")
witness([574], "CIRM, ISBN et tome 4, matières multiples : https://bibli.cirm-math.fr/Record.htm?idlist=1&record=19391537124911197199")
witness([634], "Éditeur, ISBN exact et sommaire pluridisciplinaire : https://www.editions-ellipses.fr/fr/accueil/3925-14249-quelques-aspects-des-mathematiques-actuelles-9782729868352.html")
witness([869], "Librairie, ISBN exact et contenu mathématique des exercices de concours : https://www.mollat.com/livres/1417523/bernard-rande-les-clefs-pour-l-x-les-clefs-pour-l-x")
witness([783], "Éditeur, ISBN exact et méthodes mathématiques : https://www.dunod.com/sciences-techniques/maths-en-pratique-usage-etudiants ; sommaire : https://www.eyrolles.com/Sciences/Livre/maths-en-pratique-a-l-usage-des-etudiants-9782100496297/")
witness([2498], "Libraire, ISBN et contenu algèbre/analyse/probabilités/informatique : https://www.decitre.fr/livres/les-plus-grand-classiques-des-concours-9782842913953.html")
witness([2732], "Éditeur, recueil de problèmes variés : https://cassini.fr/gb/55-problemes-pour-mathematiciens-petits-et-grands.html")
witness([2386], "Page auteur, programme presque intégral de mathématiques : https://laurent.claessens-donadello.eu/blog/html/frido_presentation.html")
witness([3148], "Éditeur, titre français, domaines multiples et sans inférer une manifestation : https://link.springer.com/book/10.1007/978-2-8178-0400-2")

witness([1603,1651], "Éditeur, 3e édition 2004 et ISBN exact pour 1651 ; domaines variés : https://www.editions-ellipses.fr/fr/accueil/11159-mathematiques-pour-le-capes-et-l-agregation-interne-3e-edition-9782729818555.html ; https://publimath.fr/mcs04003/")

def main():
    raw = Path(sys.argv[1]).read_bytes()
    assert hashlib.sha256(raw).hexdigest() == SOURCE_SHA256, "not the exact verified projection of 335"
    catalogue = json.loads(raw)
    assert catalogue["version"] == 335
    assert len(catalogue["books"]) == 2320
    assert sum(b["subject"] is None for b in catalogue["books"]) == 254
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
                evidence="Titre/sous-titre/volume du catalogue 335 : " + witness +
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
