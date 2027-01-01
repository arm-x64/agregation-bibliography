"""Produce reviewed checkpoint 335 classifications from the exact 334 projection.
Each explicit ID has been reviewed against its title, subtitle and volume.
No inferred editions or ISBNs; the other fields are copied as identity guards.
"""
import csv
import hashlib
import json
import sys
from pathlib import Path

SOURCE_SHA256 = "0bc8e08269144026429e44183279e74db0f2d8705d6cf510dcaff46cae59f346"
FIELDS = ["book_id", "title", "subtitle", "authors", "publisher", "publication_year",
          "edition_label", "volume", "isbn", "subject", "proposed_subject", "evidence"]

GROUPS = {
    "Théorie des nombres": [46],
    "Algèbre; théorie de Galois": [91,393,396,594,639,701,1079],
    "Algèbre; calcul formel": [115],
    "Algèbre; formes quadratiques": [155,2955],
    "Géométrie algébrique; algèbre commutative": [53],
    "Algèbre; géométrie": [292,1916],
    "Algèbre": [316,550,2441,1915],
    "Théorie des groupes": [886],
    "Algèbre linéaire": [1007],
    "Algèbre linéaire; annales": [1935],
    "Algèbre; théorie des nombres; géométrie": [1653],
    "Algèbre; théorie des nombres; géométrie; probabilités": [1654],
    "Algèbre; analyse; géométrie": [723,2458],
    "Analyse; probabilités; algèbre; géométrie": [1957,2447],
    "Analyse": [2066,2443,2444,545],
    "Analyse; analyse complexe; calcul différentiel; analyse de Fourier": [650],
    "Analyse; suites et séries": [1008],
    "Analyse réelle; analyse complexe": [416,927,2905],
    "Analyse complexe": [2740,2741,2742],
    "Analyse fonctionnelle; analyse complexe": [246],
    "Analyse fonctionnelle": [245],
    "Analyse fonctionnelle; théorie spectrale": [441],
    "Analyse fonctionnelle; inégalités": [677],
    "Analyse; fonctions spéciales": [1510],
    "Analyse; analyse de Fourier; analyse fonctionnelle": [528],
    "Analyse; théorie des distributions; analyse de Fourier": [911,3171],
    "Analyse numérique": [153,896,436,853],
    "Analyse numérique; équations aux dérivées partielles": [3167],
    "Analyse numérique; modélisation mathématique": [696,984],
    "Modélisation mathématique": [1045,1932,2588],
    "Probabilités; grandes déviations": [608,2653],
    "Statistique": [586,2628],
    "Probabilités; fiabilité": [525],
    "Systèmes dynamiques": [606,804],
    "Mathématiques discrètes; analyse": [702],
    "Mathématiques; informatique": [1878,1879,1880,1881,1882],
    "Informatique > Informatique théorique": [2648,2892],
    "Informatique > Complexité": [202,232],
    "Informatique > Algorithmique": [206,233,969],
    "Informatique > Langages de programmation": [284,2213],
    "Informatique > Décidabilité et calculabilité": [2737],
    "Informatique > Bio-informatique": [843],
    "Mathématiques discrètes; automates": [452],
    "Calcul formel; analyse numérique": [559,972],
    "Géométrie": [2445],
    "Mathématiques appliquées; physique mathématique": [592,2634],
    "Équations aux dérivées partielles; physique mathématique": [593,2635],
    "Analyse; méthodes asymptotiques et perturbations": [497,2578],
    "Histoire des mathématiques": [2989,2990],
    "Biologie mathématique": [3172],
    "Théorie de l'information": [3195],
    "Théorie ergodique; théorie de l'information": [3194],
}
EXTRA_EVIDENCE = {}
def witness(ids, evidence):
    for book_id in ids:
        EXTRA_EVIDENCE[book_id] = evidence

witness([46], "Page auteur, deux volumes de même domaine, aucun tome déterminé : https://www.math.u-bordeaux.fr/~hecohen/DEABOOK.html")
witness([53], "Éditeur, titre proche et premier auteur, algèbre commutative et géométrie algébrique ; les autres crédits restent inchangés : https://link.springer.com/book/10.1007/978-1-4757-2693-0")
witness([91,701], "Éditeur, même titre/auteur et matière, sans attribuer son édition : https://www.editions-ellipses.fr/fr/accueil/4897-theorie-de-galois-niveau-l3-m1-2e-edition-9782729842772.html")
witness([393,396,639], "Éditeur, titre/auteur et matière, sans attribuer son édition : https://www.dunod.com/sciences-techniques/theorie-galois-cours-et-exercices-corriges-0")
witness([594], "Éditeur, titre/auteur et matière : https://onlinelibrary.wiley.com/doi/book/10.1002/9781118033081")
witness([1079], "Éditeur, titre/auteur et matière : https://www.routledge.com/Galois-Theory/Stewart/p/book/9781032101590")
witness([155,2955], "Présentation éditoriale, titre/auteur et sujet : https://webusers.imj-prg.fr/~rached.mneimne/CM/IMG/pdf/pazzis-2011-02-press.pdf#page=1")
witness([316,550], "BnF, éditions 2019 et 2022 sans choisir de manifestation : https://catalogue.bnf.fr/ark:/12148/cb45665649n ; https://catalogue.bnf.fr/ark:/12148/cb472649908 ; rubrique thématique Publimath : https://publimath.fr/mcs19001/")
witness([284,2213], "Éditeur, sémantique de langages : https://link.springer.com/book/10.1007/978-1-84628-692-6")
witness([416,927,2905], "Catalogue institutionnel, sommaire de 1939 sans déduire d'édition : https://bam.inmabb-conicet.gob.ar/cgi-bin/koha/opac-detail.pl?biblionumber=974&shelfbrowse_itemnumber=1164")
witness([246], "Éditeur, lien entre opérateurs linéaires et fonctions holomorphes : https://link.springer.com/book/10.1007/978-1-4612-0887-7")
witness([441], "Éditeur, théorie spectrale des opérateurs et algèbres de Banach : https://link.springer.com/book/10.1007/b97227")
witness([677], "Éditeur, inégalités en analyse linéaire : https://www.cambridge.org/core/books/inequalities-a-journey-into-linear-analysis/7539631E0AED8DF9B44CDC4FA192532E")
witness([1510], "Éditeur, ISBN exact : https://www.cepadues.com/livres/collections/pratiques-mathematiques/706-pratiques-mathematiques-les-fonctions-speciales-vues-par-les-problemes-9782854288988.html")
witness([528], "Éditeur, ISBN exact, Hilbert/Fourier/spectral : https://portail.polytechnique.edu/editions/catalogue/sciences-fondamentales/mathematiques/methodes-mathematiques-pour-les-sciences-physiques")
witness([911,3171], "Catalogue institutionnel, distributions et Fourier : https://bibliotheque.ensma.fr/index.php?id=2005&lvl=indexint_see")
witness([153,896], "Éditeur, méthodes numériques : https://www.dunod.com/sciences-techniques/calcul-scientifique-cours-et-exercices-corriges")
witness([436], "Catalogue universitaire, titre du tome 1 : https://repository.univ-setif.dz/1/pmb-science/opac_css/index.php?id=49&lvl=indexint_see&main=")
witness([853], "Éditeur, méthodes numériques : https://link.springer.com/book/10.1007/978-88-470-1676-7")
witness([696,984], "Éditeur : https://www.istegroup.com/fr/produit/mathematiques-pour-la-modelisation-et-le-calcul-scientifique/ ; catalogue CEA (ISBN papier) : https://e-bib-fe.extra.cea.fr/Default/doc/SYRACUSE/42496/mathematiques-pour-la-modelisation-et-le-calcul-scientifique-thierry-goudon")
witness([608,2653], "Éditeur, deuxième édition de 1998 et tirage 2010 ; sujet commun : https://link.springer.com/book/10.1007/978-3-642-03311-7")
witness([586,2628], "Éditeur, modèles statistiques binaires : https://www.routledge.com/Modelling-Binary-Data/Collett/p/book/9780429129087")
witness([525], "Catalogue universitaire, ISBN exact, méthodes mathématiques dans Techniques stochastiques : https://pmb.univ-batna2.dz/opac_css/index.php?dcote=&id=24&lcote=3&location=7&lvl=section_see&main=&nb_per_page_custom=25&nbr_lignes=1465&nc=0&page=21&plettreaut=&ssub=0")
witness([606], "Catalogue INRAE, titre et matière : https://belinrae.inrae.fr/index.php?id=213518&lvl=notice_display")
witness([804], "Éditeur, ISBN et stabilité des systèmes : https://link.springer.com/book/10.1007/978-1-4612-4046-4")
witness([702], "Éditeur, mathématiques discrètes/continues pour informatique : https://www.pearson.com/en-us/subject-catalog/p/concrete-mathematics-a-foundation-for-computer-science/P200000000288?view=educator")
witness([2648], "Éditeur, automates/calculabilité/complexité : https://www.dunod.com/sciences-techniques/mathematiques-informatique-cours-et-exercices-corriges")
witness([2892], "Page auteur MIT, automates/calculabilité/complexité : https://math.mit.edu/~sipser/book")
witness([969], "Éditeur, algorithmes arithmétiques : https://www.cambridge.org/core/books/modern-computer-arithmetic/B345DF9E08B232BC5BAFE05C2F3A36D8")
witness([2737], "Éditeur et page auteur, limites du calcul : https://academic.oup.com/book/53288 ; https://www.weizmann.ac.il/math/harel/computers-ltd-what-they-really-cant-do")
witness([843], "MIT Press, algorithmique moléculaire : https://mitpress.ublish.com/book/computational-molecular-biology-an-algorithmic-approach")
witness([452], "Éditeur, suites engendrées par automates : https://www.cambridge.org/core/books/automatic-sequences/B092437A099192BA22DE4CF638142558")
witness([559,972], "Projet Sage, ISBN exact de la version 2013 et contenu des chapitres : https://www.sagemath.org/sagebook/french.html")
witness([2740,2741,2742], "Éditeur, série des trois volumes d'analyse complexe, titre abrégé dans la notice : https://www.wiley.com/en-us/shop/general-introductory-mathematics/applied-and-computational-complex-analysis-3-volume-set-p-9780471598923")
witness([2066], "BnF, titre long et année : https://catalogue.bnf.fr/ark:/12148/cb42803968z ; bibliothèque universitaire, contenu : https://bib.univ-bba.dz/opac_css/index.php?id=5462&lvl=notice_display")
witness([1007], "Éditeur, tome et ISBN exacts, matrices/déterminants/réduction : https://cassini.fr/111-oraux-x-ens-mathematiques-nouvelle-serie-vol-2.html")
witness([1008], "Éditeur, tome et ISBN exacts, suites/séries/fonctions réelles : https://cassini.fr/103-oraux-x-ens-mathematiques-nouvelle-serie-vol-3.html")
witness([2441], "Titre auteur/tome/année chez libraire : https://www.mollat.com/livres/1415886/daniel-guinin-precis-de-mathematiques-cours-et-exercices-resolus-classes-preparatoires-premier-cycle-universitaire-vol-1-algebre-1-1re-annee")
witness([2443], "BnF répertorie tome 3 Analyse 1 : https://catalogue.bnf.fr/affiner.do?afficheRegroup=false&affinageSupprimer=true&codeFacetteAffine=FacLocal&critereRecherche=0&index=&listeAffinages=FacLocal_Lcl3ARdjTolMag%3BGFRMConstr_12167353_&motRecherche=+Analyse+math%C3%A9matique+--+Probl%C3%A8mes+et+exercices&nbResultParPage=100&numNotice=&triResultParPage=0&trouveDansFiltre=SUJ&typeNotice=&valeurFacetteAffine=Lcl3ARdjTolMag ; libraire 1993 : https://www.chasse-aux-livres.fr/prix/2853946452/precis-de-mathematiques-tome-3-analyse-1-9782853946452")
witness([2444], "Catalogue établissement, ISBN exact, analyse : https://bibliotheque.ensfea.fr/index.php?id=18850&lvl=notice_display")
witness([2445], "Catalogue école, même série tome 5 géométrie, édition non déduite : https://catalogue1.biblio.enp.edu.dz/index.php?id=21726&lvl=notice_display")
witness([1915,1916], "BnF, parent de la série, sous-titres des tomes : https://catalogue.bnf.fr/ark:/12148/cb37700087f ; rapport jury 2020 : https://www.vmaths.fr/wp-content/uploads/annales_agreg/rapports/rapport2020.pdf#page=158")
witness([1935], "Librairie, ISBN exact et titre incluant réduction des endomorphismes et problèmes de concours : https://www.mollat.com/livres/1415813/jean-marie-arnaudies-mathematiques-14-problemes-corriges-poses-a-l-agregation-interne-avec-une-theorie-de-la-reduction-des-endomorphismes")
witness([202], "Catalogue KIT, titre complet, année 1979 et complexité : https://katalog.bibliothek.kit.edu/bib/34127")
witness([206], "Page auteur Stanford, série entière et algorithmes, aucun volume déduit : https://cs.stanford.edu/~knuth/taocp.html")
witness([232], "Éditeur, article de 1984 : https://www.sciencedirect.com/science/article/pii/0304397584901300")
witness([233], "Éditeur, article de 1984 : https://www.sciencedirect.com/science/article/pii/0020019084900139")
witness([3167], "Catalogue INRAE, méthodes numériques des EDP, sans inférer une manifestation : https://belinrae.inrae.fr/index.php?id=204864&lvl=notice_display")
witness([592,2634], "Éditeur, tome 1, algèbre et analyse pour physique : https://www.wiley.com/en-us/methods-of-mathematical-physics-volume-1-p-9783527414475")
witness([593,2635], "Éditeur, tome 2 consacré aux EDP, édition numérique non attribuée : https://onlinelibrary.wiley.com/doi/book/10.1002/9783527617234")
witness([497,2578], "Éditeur, réédition explicitement de 1978, asymptotique et perturbations : https://link.springer.com/book/10.1007/978-1-4757-3069-2")
witness([2989], "APMEP, histoire et étymologie du vocabulaire : https://www.apmep.fr/Les-mots-et-les-maths ; éditeur : https://www.editions-ellipses.fr/fr/accueil/5296-les-mots-et-les-maths-dictionnaire-historique-et-etymologique-du-vocabulaire-mathematique-9782729884437.html")
witness([2990], "Éditeur, biographies de mathématiciens : https://www.editions-ellipses.fr/fr/accueil/5250-des-mathematiciens-de-a-a-z-3e-edition-entierement-refondue-9782729841645.html")

witness([545], "Catalogue institutionnel, titre et ISBN exacts, année non déduite : https://mathinfo.unistra.fr/irem/bibliotheque/nouvelles-acquisitions/acquisitions-anterieures ; contenu libraire : https://www.eyrolles.com/Sciences/Livre/carnet-de-voyage-en-analystan-9782493230119/")
witness([650], "ISBN exact et sous-titre chez libraire : https://www.chasse-aux-livres.fr/prix/2225844674/mathematiques-pour-la-licence-jean-pierre-ferrier-9782225844676 ; titre et contenu en édition antérieure dans catalogue universitaire : https://maktabati.univ-usto.dz/pmb_gm/index.php?id=3855&lvl=notice_display")

def main():
    raw = Path(sys.argv[1]).read_bytes()
    assert hashlib.sha256(raw).hexdigest() == SOURCE_SHA256, "not the exact verified projection of 334"
    catalogue = json.loads(raw)
    assert catalogue["version"] == 334
    assert len(catalogue["books"]) == 2320
    assert sum(b["subject"] is None for b in catalogue["books"]) == 350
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
                evidence="Titre/sous-titre/volume du catalogue 334 : " + witness +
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
