"""Generate one auditable HOLD decision for every unresolved 336 record not selected by 337."""
import csv
import hashlib
import json
import sys
from pathlib import Path
from importlib import import_module

original_rows = import_module("337_original_citations").original_rows
HOLDS = {}
def hold(ids, category, reason, next_step, evidence=""):
    for book_id in ids:
        assert book_id not in HOLDS, book_id
        HOLDS[book_id] = (category, reason, next_step, evidence)

hold([78,1684], "volume_indéterminé", "Citation de la série Francinou/Gianella (ancien ou nouveau découpage), sans sous-titre, volume ou ISBN.", "Consulter exemplaire/cote ou développement original avec page; identifier le sous-titre du volume.", "https://cassini.fr/img/compagnons/PLAN-FGN.pdf")
hold([136], "titre_tronqué", "La citation originale se limite à L3 et Ramis; plusieurs livres de licence 3 possibles.", "Retrouver le titre complet, éventuellement couverture ou ISBN du témoin.", "https://www.dunod.com/sciences-techniques/mathematiques-tout-en-un-pour-licence-3")
hold([160], "identité_auteur", "Sissai est le seul auteur original; le rapprochement avec Sinaï reste non établi.", "Vérifier l'auteur et le titre auprès de la référence d'origine.")
hold([164], "titre_tronqué", "Real et Stein seuls; plusieurs ouvrages d'analyse et crédits d'auteurs possibles.", "Identifier le document original et son titre complet, sans ajouter de second auteur par conjecture.")
hold([300], "œuvre_indéterminée", "Biasi : cours transverse ou Compléments d'algèbre et de géométrie; citation non datée.", "Identifier édition, sous-titre ou contenu exact.", "https://publimath.fr/mcs04003/ ; https://publimath.fr/mcs00005/")
hold([306], "identité_auteur", "Analyse Complex, titre incomplet et aucun auteur dans la citation.", "Identifier auteur, titre et provenance du document.")
hold([367], "périodique", "Numéro 128-3 de la RMS cité, contexte thématique de la revue établi mais sommaire de ce numéro non trouvé.", "Vérifier la notice ou le sommaire du numéro exact, conserver la nature périodique.", "https://www.rms-math.com/la-revue")
hold([370], "doublon_signalé", "La citation signale explicitement [Doublon], sans édition ni exemplaire identifié.", "Examiner les notices Rouvière, les sources et la déduplication avant d'attribuer un domaine.")
hold([395], "volume_indéterminé", "Numéro seul, ancienne série (numérotation par rubrique) ou nouvelle série (numérotation continue) non tranchées.", "Établir l'édition de la série avec couverture, ISBN, lien précis ou archive datée.", "https://cassini.fr/img/compagnons/PLAN-FGN.pdf")
hold([3071,3072,3073,3074,3075,3076,3077], "volume_indéterminé", "HTML original (data/original/html/www.agregorio.net__biblio.php.html, ligne 40) dit uniquement Oraux X-ENS (les 7 tomes) ; numérotation CSV synthétique, ancienne ou nouvelle série non identifiée.", "Vérifier couverture, ISBN, sous-titres ou exemplaires de la série citée.", "https://cassini.fr/img/compagnons/PLAN-FGN.pdf")
hold([1907,1908,1909,1910], "volume_indéterminé", "Source collective Paris-Saclay Algèbre-Analyse 4 tomes; ne détermine pas les sujets de chacun des tomes.", "Vérifier les sous-titres ou la cote des exemplaires; distinguer les séries Cassini.", "https://cassini.fr/img/compagnons/PLAN-FGN.pdf")
hold([420], "identité_auteur", "Marches aléatoires et patronyme Delmas seulement; titre/ouvrage non corroborés.", "Identifier le cours ou livre exact et son auteur, ne pas déduire J.-F. Delmas.")
hold([503], "nature_document", "Index de Géométrie Berger; la source OCR agrège index et volumes. L'objet exact reste à distinguer du tome.", "Vérifier si l'index possède une fiche indépendante, puis examiner stock et provenance avant classement.")
hold([653], "discordance_bibliographique", "ISBN 9782711721467 apparaît comme tome 1 Topologie dans rapport du jury, mais notre notice indique tome 2 Fonctions/Variables; la source 2026 agrège les deux.", "Vérifier le tome exact sur un exemplaire ou notice éditeur; corriger séparément l'ISBN ou la tomaison seulement si preuve.", "https://www.devenirenseignant.gouv.fr/media/8945/download#page=78")
hold([793], "titre_tronqué", "Cours spécialisé et auteur Laurent Manivel désignent possiblement une série SMF; titre particulier non indiqué.", "Identifier numéro de Cours spécialisés ou ISBN du livre, sans supposer Fonctions symétriques.", "https://smf.emath.fr/sites/default/files/2023-02/smf_cours-spec_3__sample.pdf#page=3")
hold([884], "volume_indéterminé", "Rombaldi Mathématiques pour l'agrégation existe en volumes thématiques distincts Analyse, Analyse/probabilités et Algèbre/géométrie; citation 2026 non ventilée.", "Identifier le ou les volumes de la déclaration de quatre exemplaires, sans ventiler le stock arbitrairement.", "https://www.deboecksuperieur.com/livre/9782807332201-mathematiques-pour-l-agregation-algebre-et-geometrie ; https://www.deboecksuperieur.com/livre/9782807349230-mathematiques-pour-l-agregation-analyse-et-probabilites")
hold([1536], "citation_non_livre", "Épreuve Polytechnique 1982, filière et nature mathématique exactes non établies, pas de crédit d'auteur.", "Identifier le sujet officiel et sa filière dans les archives; ne pas assimiler à un livre.")
hold([1553], "citation_non_livre", "Exercice 212 de la RMS 110 sans numéro, année ni auteur; sujet précis inconnu.", "Retrouver numéro et énoncé de l'exercice, identifier le thème.")
hold([1886], "volume_indéterminé", "Les cours Skandalis agrégation interne existent en volumes distincts et polys; citation collective.", "Identifier le volume, la cote ou le lien exact pour choisir algèbre ou analyse.", "https://webusers.imj-prg.fr/~georges.skandalis/ ; https://bu.unistra.fr/opac/resource/agregation-interne-analyse-resumes-de-cours-et-exercices/BUS06526326")
hold([1911,1912], "volume_indéterminé", "Système D Sorosina : deux numéros, mais la série possède plusieurs titres indépendants sans mapping établi.", "Vérifier association des tomes avec titres/ISBN dans la collection.")
hold([1918,1919,1920,1921,1922,1923,1924], "volume_indéterminé", "Source Paris-Saclay regroupe sept tomes et recommande surtout géométrie; séries Attali/Guillard/Tissier Algèbre, Analyse et Géométrie partagent la numérotation.", "Retrouver la correspondance par exemplaire, ISBN ou catalogue de la série précise.", "https://pmb.enstp.edu.dz/opac_css/index.php?id=936&lvl=publisher_see ; https://catalogue.univ-mosta.dz/fst/index.php?lvl=more_results&mode=keyword&tags=ok&user_query=SUITES ; https://catalogue.univ-mosta.dz/fst/index.php?lvl=more_results&mode=keyword&tags=ok&user_query=courbure")
hold([1982], "périodique", "RMS 110 sans numéro précis; ne pas assimiler à l'article 1553 ni à un livre.", "Identifier fascicule(s), date et sommaire exacts.", "https://www.rms-math.com/la-revue")
hold([2073], "identité_auteur", "Mathématiques et informatique, Tec & Doc mais sans auteur, année ou édition; plusieurs titres possibles.", "Remonter au témoignage d'origine pour obtenir un titre non abrégé ou un auteur.")
hold([2080,2081,2082,2083], "titre_tronqué", "La citation désigne Mathématiques collection orange De Boeck et un seul nom; plusieurs livres et matières dans la collection.", "Identifier titre, matière, tome, sous-titre ou ISBN de chaque ouvrage.")
hold([2086], "titre_tronqué", "Mathématiques de Biasi, sans plus de précision; cours complet ou complément thématique.", "Identifier l'ouvrage exact via titre complet/édition.", "https://publimath.fr/mcs04003/ ; https://publimath.fr/mcs00005/")
hold([2087], "titre_tronqué", "Préparation agrégation interne de Kieffer, titre générique et aucune année; pas de lien certain avec les 66 leçons.", "Vérifier le titre complet de la recommandation d'origine.")
hold([2088], "titre_tronqué", "Préparation agrégation interne de Ketrane/Elineau sans titre spécifique, possible ouvrage d'oral mais non identifié.", "Vérifier la recommandation d'origine avant de retenir un ouvrage précis.")
hold([2089], "citation_collective", "Ouvrages de préparation de Madère au pluriel; aucun titre individuel.", "Identifier séparément les ouvrages réellement cités, avec auteurs et éditions.")
hold([2090], "citation_collective", "Exercices de mathématiques avec Bréal indiqué comme auteur dans l'import, aucun autre crédit.", "Identifier les ouvrages particuliers ou la collection, ne pas ajouter un auteur.")
hold([2382,2383,2384,2530], "citation_collective", "Collection/Dossiers mathématiques de Mercier, plusieurs titres thématiques ou recueils; aucune notice individuelle établie.", "Décomposer la citation uniquement sur preuves originales des titres, sans créer de doublons.")
hold([2467], "volume_indéterminé", "Methodix tome 3, 1994; analyse attestée en 1994 mais pas sa correspondance avec tome 3. Plusieurs ouvrages Methodix de Merlin.", "Identifier le tome par ISBN, sommaire ou série exacte.", "https://di.univ-blida.dz/jspui/handle/123456789/34491 ; https://maktabati.univ-usto.dz/pmb_mi/index.php?id=4548&lvl=author_see")
hold([2521,2522,2524], "citation_collective", "Collection d'annales désignée par une plage d'années, sans ouvrage/auteur individuel; la matière générale est connue mais la notice agrège plusieurs ressources.", "Vérifier l'inventaire et modéliser comme collection ou notices individuelles sourcées.")
hold([2523], "citation_non_livre", "Trois compositions agrégation 1963 citées ensemble, sans auteur; document composé, pas d'ouvrage exact.", "Identifier l'archive officielle de chacune des compositions et la nature de la ressource.")
hold([2525], "citation_non_livre", "Problème CC 2009 MP : sujet EDO et intégration explicite, mais citation sans auteur, document exact non identifié.", "Identifier sujet officiel/filière et type documentaire; classer seulement après identification.")
hold([2526], "citation_non_livre", "Problème ENS Lyon 1990 : sujet trigonalisation/Lie explicite, mais sans auteur ni archive du sujet exact.", "Identifier sujet officiel et type documentaire; classer seulement après identification.")
hold([2527], "citation_collective", "Banque de problèmes de concours UPS, URL et liste de problèmes non individualisées.", "Documenter la ressource collective, ne pas attribuer un domaine arbitraire à un ouvrage.")
hold([2528], "citation_collective", "Collection CPGE Tout-en-un sans auteur ni ouvrage particulier, matières multiples possibles.", "Identifier les manuels particuliers ou conserver comme collection.")
hold([2529], "citation_collective", "Plans de leçons et thèmes d'études désigne un ensemble du site, pas un ouvrage identifiable.", "Identifier une page ou une ressource stable, ne pas attribuer un domaine à toute la collection.")
hold([2731], "volume_indéterminé", "Habsieger/Martel : plusieurs recueils ENSI dont tome 1 Analyse et tome 3. Citation Problèmes corrigés non titrée complètement.", "Obtenir ISBN/sous-titre et tome de l'exemplaire, sans le confondre avec ENSI ou Polytechnique.", "https://maktabati.univ-usto.dz/pmb_centrale/index.php?id=15588&lvl=author_see ; https://maktabati.univ-usto.dz/pmb_centrale/index.php?id=876&lvl=author_see")

def main():
    raw = Path(sys.argv[1]).read_bytes()
    assert hashlib.sha256(raw).hexdigest() == "c67d9e2e65ee8b33b403f65b9607c0c1be544bf91889a6515e2cb27a59df1fc4"
    catalogue = json.loads(raw)
    original = original_rows(catalogue)
    with Path(sys.argv[2]).open(encoding="utf-8", newline="") as f:
        selected = {int(row["book_id"]) for row in csv.DictReader(f)}
    remaining = {b["book_id"]: b for b in catalogue["books"] if b["subject"] is None and b["book_id"] not in selected}
    assert set(remaining) == set(HOLDS), (set(remaining) - set(HOLDS), set(HOLDS) - set(remaining))
    fields = ["book_id","title","authors","publisher","publication_year","edition_label","volume","isbn","decision","category","reason","next_step","evidence","original_citations"]
    with Path(sys.argv[3]).open("w", encoding="utf-8", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=fields, lineterminator="\n")
        writer.writeheader()
        for book_id, book in sorted(remaining.items()):
            category, reason, next_step, evidence = HOLDS[book_id]
            writer.writerow({**{k: book[k] for k in fields[:8]}, "decision":"HOLD", "category":category,
                "reason":reason, "next_step":next_step, "evidence":evidence,
                "original_citations":json.dumps(original[book_id], ensure_ascii=False, separators=(",",":"))})
    print(f"{len(remaining)} HOLD rows, {len(selected)} selected; exhaustive partition of {len(original)} NULL notices")
if __name__ == "__main__":
    main()
