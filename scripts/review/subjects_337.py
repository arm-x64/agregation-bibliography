"""Produce reviewed checkpoint 337 classifications from the exact 336 projection.
Each explicit ID has been reviewed against its title, subtitle and volume.
No inferred editions or ISBNs; the other fields are copied as identity guards.
"""
import csv
import hashlib
import json
import sys
from pathlib import Path

SOURCE_SHA256 = "c67d9e2e65ee8b33b403f65b9607c0c1be544bf91889a6515e2cb27a59df1fc4"
FIELDS = ["book_id", "title", "subtitle", "authors", "publisher", "publication_year",
          "edition_label", "volume", "isbn", "subject", "proposed_subject", "evidence"]

from importlib import import_module

original_rows = import_module("337_original_citations").original_rows
GROUPS = {
    "Analyse complexe": [242],
    "Algèbre; géométrie": [343,710],
    "Analyse; suites et séries": [397],
    "Combinatoire; probabilités discrètes": [400],
    "Algèbre; algèbre linéaire; combinatoire": [426],
    "Algèbre linéaire": [427],
    "Algèbre linéaire; équations différentielles ordinaires; calcul différentiel": [433],
    "Analyse numérique": [487],
    "Optimisation; moindres carrés": [2077],
    "Modélisation mathématique; systèmes dynamiques": [561,562],
    "Algèbre": [613,2442],
    "Calcul différentiel": [2453],
    "Algèbre; systèmes de nombres": [631,2669],
    "Mathématiques générales": [645,795,1929,1951,1953,1959,1962,2072,2678,2805],
    "Analyse numérique; algèbre linéaire": [758],
    "Électronique; simulation numérique": [912],
    "Géométrie; arithmétique": [1058,1890],
    "Géométrie; applications des mathématiques": [1065],
    "Topologie; analyse; équations différentielles": [1721],
    "Analyse réelle; théorie des nombres": [1897],
    "Cryptographie": [2078],
    "Mathématiques; informatique": [2603],
    "Informatique > Logiciels scientifiques": [2802,2803],
    "Statistique; logiciels scientifiques": [2804],
}
EXTRA_EVIDENCE = {}
def witness(ids, evidence):
    for book_id in ids:
        EXTRA_EVIDENCE[book_id] = evidence

witness([242], "Catalogue IAS, titre/auteurs exacts : https://library.hs.ias.edu/ipac20/ipac.jsp?aspect=basic_search&menu=search&profile=hslib&session=1782F7143U878.1086439&source=~%21horizon&term=Lax%2C+Peter+D.&uindex=BAW ; notice éditoriale AMS (sommaire) : https://books.google.com/books/about/Complex_Proofs_of_Real_Theorems.html?id=OZhwAAAAQBAJ")
witness([343], "Éditeur, tome 4 de la série et contenu : https://www.editions-ellipses.fr/fr/accueil/3215-13537-manuel-de-mathematiques-volume-4-algebre-et-geometrie-2e-annee-des-prepas-scientifiques-mp-mp-9782729828950.html ; citation : https://www.agreg-maths.fr/livres/343")
witness([397], "Éditeur, nouveau volume 3 : https://cassini.fr/103-oraux-x-ens-mathematiques-nouvelle-serie-vol-3.html")
witness([400], "Éditeur, nouveau volume 6 : https://cassini.fr/137-oraux-x-ens-nouvelle-serie-vol-6.html")
witness([426], "Éditeur, nouveau volume 1 : https://cassini.fr/98-oraux-x-ens-mathematiques-nouvelle-serie-vol-1.html")
witness([427], "Éditeur, nouveau volume 2 : https://cassini.fr/111-oraux-x-ens-mathematiques-nouvelle-serie-vol-2.html")
witness([433], "Éditeur, nouveau volume 7 : https://cassini.fr/149-oraux-x-ens-mathematiques-nouvelle-serie-vol-7.html")
witness([487], "Catalogue universitaire, titre complet, Mir 1976 et méthodes numériques ; plusieurs éditions, aucune nouvelle date/édition déduite : https://documentation.univ-biskra.dz/bibsenv/opac_css/index.php?id=5058&lvl=notice_display")
witness([561], "Éditeur Wiley, tome 1 de Reality Rules et contenu (réédition 1997, année courante 1992 préservée) : https://www.wiley.com/en-us/reality-rules-picturing-the-world-in-mathematics-volume-1-the-fundamentals-p-9780471184355")
witness([562], "Éditeur Wiley, tome 2 de Reality Rules et contenu (réédition, année courante 1992 préservée) : https://uat.store.wiley.com/en-gb/shop/general-introductory-mathematics/reality-rules-picturing-the-world-in-mathematics-volume-2-the-frontier-p-9780471184362")
witness([613], "Éditeur, tome 2 algèbre et ISBN exact : https://www.editions-ellipses.fr/fr/accueil/11556-22207-excomath-ensi-t2-algeb81-84-9782729888398.html")
witness([631,2669], "Original allemand, auteurs et sommaire de systèmes de nombres : https://link.springer.com/book/10.1007/978-3-642-58155-7 ; BnF répertorie la traduction française Vuibert, aucune manifestation inférée : https://catalogue.bnf.fr/affiner.do?afficheRegroup=false&critereRecherche=&index=&listeAffinages=FacPays_fr%3BFacLocal_Lcl1CRdj%3BFacLocal_Lcl1BHdj%3BFacLocal_Lcl2EHdjSalC&motRecherche=&nbResultParPage=100&numNotice=&triResultParPage=0&trouveDansFiltre=NoticePUB&typeNotice=")
witness([645,2678], "Éditeur, POX Math petit oral X, auteurs, ISBN 9782729888039 pour 645, autre manifestation non inférée : https://www.editions-ellipses.fr/fr/74-prepas-scientifiques?page=12&resultsPerPage=100 ; catalogue universitaire : https://adminbuc.univ-saida.dz/opac_css/index.php?id=597&l_typdoc=&lvl=publisher_see&nbr_lignes=1691&page=86")
witness([710], "Citation OCR précise Algèbre-Géométrie MPSI — MP ; Publimath, ouvrage MP et contenu : https://publimath.fr/m1u00024/")
witness([758], "Catalogue INRAE identifie les deux tomes ensemble et matière commune : https://belinrae.inrae.fr/index.php?id=244258&lvl=notice_display ; éditeur : https://www.dunod.com/sciences-techniques/analyse-numerique-matricielle-appliquee-art-ingenieur ; déclaration de stock combinée inchangée")
witness([795], "Page auteur, titre avec coauteur : https://www.rogermansuy.fr/pub1.html ; libraire, tome 2 et exercices variés : https://www.mollat.com/livres/1417522/roger-mansuy-les-clefs-pour-l-x-vol-2")
witness([912], "Éditeur, actes SISDEP 1993, ISBN exact et simulation numérique : https://link.springer.com/book/10.1007/978-3-7091-6657-4")
witness([1058,1890], "Éditeur, titre et sous-titre réunis, géométrie et nombres premiers : https://cassini.fr/39-mathematiques-d-ecole-nombres-mesures-et-geometrie.html")
witness([1065], "Éditeur, ISBN exact, méthodes géométriques et applications : https://www.editions-ellipses.fr/fr/accueil/8651-newton-implique-kepler-methodes-geometriques-elementaires-pour-l-enseignement-superieur-en-mathematiques-9782340022041.html")
witness([1721], "Rapport du jury et éditeur, t3 Topologie/Analyse et t4 Séries/équations différentielles, matière des deux tomes : https://www.devenirenseignant.gouv.fr/media/7064/download#page=62 ; https://www.dunod.com/sciences-techniques/cours-mathematiques-t3-topologie-et-elements-d-analyse-0 ; https://www.dunod.com/sciences-techniques/cours-mathematiques-series-et-equations-differentielles")
witness([1897], "Catalogue universitaire, titre/auteurs et nombres réels : https://pmb.univ-batna2.dz/opac_css/index.php?dcote=&id=24&lcote=3&location=7&lvl=section_see&main=&nb_per_page_custom=50&nbr_lignes=1479&nc=0&page=19&plettreaut=&ssub=0 ; sommaire : https://www.decitre.fr/livres/la-planete-r-9782100059409.html")
witness([1929], "Catalogue universitaire, ISBN exact, deux épreuves de mathématiques de la session interne 2013 : https://bu.univ-chlef.dz/index.php?id=2918&lvl=indexint_see&main=0")
witness([1951,1953], "Éditeur et cotes IREM 03.5 MEU 18-2/18.2, tome 2 et plusieurs thèmes : https://www.cepadues.com/livres/collections/pierre-meunier-series-maths/1182-agregation-interne-de-mathematiques-tome-2-lecons-de-la-seconde-epreuve-orale-9782364936201.html")
witness([1959], "Librairie, même titre, tome 2 de 1998, cote IREM 02.3 MEU 98-2 : https://www.decitre.fr/livres/agregation-interne-de-mathematiques-9782130489801.html")
witness([1962], "Catalogue universitaire, titre/auteur/année 1997, 16 thèmes : https://www.ummto.dz/fgei/opac-fgei/index.php?id=12540&lvl=notice_display")
witness([2072], "Catalogue universitaire, même titre/1er auteur, ensemble du programme MP ; autres crédits non déduits : https://repository.univ-setif.dz/1/pmb/opac_css/index.php?id=115887&lvl=notice_display")
witness([2078], "Publimath, titre long et auteur, cryptographie historique/mathématique : https://publimath.fr/avm14104/")
witness([2603], "Cambridge UP, titre/auteurs/1990 et thèmes mathématiques avec microordinateur : https://www.cambridge.org/core/books/microcomputers-and-mathematics/EF5961B5F5E0FAFA4F7EFEF902B2BFED")
witness([2802], "Manuel MathWorks, version 5, exemplaire universitaire : https://user.eng.umd.edu/~nsw/chbe250/using_ml5.pdf#page=1")
witness([2803], "Manuel MathWorks, version 6, exemplaire universitaire : https://user.eng.umd.edu/~nsw/chbe250/using_ml6.pdf#page=1")
witness([2804], "Manuel MathWorks Statistics Toolbox, exemplaire universitaire sans attribuer la version : https://halweb.uc3m.es/esp/personal/personas/nunez/esp/infii/stats_tb.pdf#page=2")
witness([2442], "Librairie, volume 2 Algèbre 2, année 1993 et mêmes auteurs : https://www.recyclivre.com/boutique/produit/livre/9782853947251-precis-de-mathematiques-cours-et-exercices-resolus-classes-preparatoires-premier-cycle-universitaire-vol-2-algebre-2-2e-annee/86522a26-ce58-4f22-8840-ddd148d69c65 ; https://www.ammareal.fr/livre/1892032-precis-de-mathematiques-tome-2-algebre-2 ; aucune édition ou ISBN attribués")
witness([2453], "Rapport du jury et bibliothèque Liège, tome Dérivation et ISBN exact, année discutée 1986/1987, ne pas corriger : https://www.devenirenseignant.gouv.fr/media/7064/download#page=58 ; https://mabibli.be/node/14559956")
witness([631,2669], "Original, auteurs et sommaire de systèmes de nombres : https://link.springer.com/book/10.1007/978-3-642-58155-7 ; recension française détaillée : https://publimath.fr/avm98017/ ; bibliographie auteur : https://www.emeriti-of-excellence.tum.de/eoe/tum-emeriti-of-excellence-eoe/portraits-a-z/klaus-mainzer/books-as-coauthorco-editor/")
witness([2805], "Catalogue universitaire, titre complet, mêmes auteurs et exercices de concours mathématiques : https://catalogue.univ-orleans.fr/Search/Results?filter%5B%5D=language%3A%22Arabe%22&filter%5B%5D=publisher%3A%22ellipses%22&filter%5B%5D=topic_facet%3A%22Probl%C3%A8mes+et+exercices%22&page=130&type=AllFields ; librairie : https://www.decitre.fr/livres/problemes-corriges-de-mathematiques-9782729801489.html")

witness([2077], "Même auteur et titre long Méthode des moindres carrés, librairie : https://www.chasse-aux-livres.fr/prix/1492797952/methode-des-moindres-carres-m-dany-jack-mercier-9781492797951 ; domaine méthodologique sans présumer une application statistique ou numérique précise")

def main():
    raw = Path(sys.argv[1]).read_bytes()
    assert hashlib.sha256(raw).hexdigest() == SOURCE_SHA256, "not the exact verified projection of 336"
    catalogue = json.loads(raw)
    assert catalogue["version"] == 336
    assert len(catalogue["books"]) == 2320
    assert sum(b["subject"] is None for b in catalogue["books"]) == 103
    candidates = {b["book_id"]: b for b in catalogue["books"]}
    raw_citations = original_rows(catalogue)
    decisions = {}
    for subject, ids in GROUPS.items():
        for book_id in ids:
            assert book_id not in decisions, book_id
            row = candidates[book_id]
            assert row["subject"] is None and row["authors"], (book_id, row)
            witness = " — ".join(str(row[k]) for k in ("title", "subtitle", "volume") if row[k])
            decisions[book_id] = dict(
                {k: row[k] for k in FIELDS[:-2]}, proposed_subject=subject,
                evidence="Citation originale : " + " ; ".join(f"{filename}:{row_no}" for filename, row_no, _ in raw_citations[book_id]) + " ; titre/volume : " + witness +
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
