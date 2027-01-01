"""370: finish initial queue, preserving all historical rows outside cohort."""
REVIEWED={}
T='data/original/html/nthiery.github.io__agregation.html'
L='data/original/html/sites.google.com__site__lauragaymath__agregation__bibliographie.html'
N='data/original/html/sites.google.com__view__newmegamaths__agregation.html'
S='https://www.scribd.com/document/916078441/Bibliographie-Pour-l-Agregation'
H='data/review/metadata/'
def hold(i,reason,evidence):
 assert i not in REVIEWED
 REVIEWED[i]=('HOLD_CONCRET',None,reason,evidence)
def add(i,isbn,reason,evidence):
 assert i not in REVIEWED
 REVIEWED[i]=('AJOUT_370',isbn,reason,evidence)
hold(2180,'Thiéry source « Crypto / codes correcteurs : Cassigny » sans lien, titre et auteur non établis; aucun ISBN exact.',T)
hold(2181,'Thiéry Gantmacher sans volume ni édition; Dunod1966 deux volumes et Gabay facsimilé agrégé, 673/674 et 2701/2702 distincts.',T+' ; '+H+'072_original_reference_keys.md:42')
hold(2189,'Thiéry « Quadratic Forms : Cox » sans lien, titre générique; Cox Primes of the Form x²+ny² distinct, pas d’identification exacte.',T+' ; https://onlinelibrary.wiley.com/doi/book/10.1002/9781118032756')
hold(2262,'Laura Gay Calais Théorie des groupes abrégé, 1035 ISBN9782130384656 et 1166 3e édition distincts, pas de transfert.',L)
hold(2273,'Goblot Algèbre commutative titre générique, Masson1996 ISBN9782225853081 déjà682, aucune édition ou support distinct.',L+' ; https://agreg-maths.fr/livres/82')
hold(2279,'Laura Gay Leichtnam Oral Polytechnique Algèbre-Géométrie abrégé: solo Ellipses1999 ISBN9782729849672 et ancienne série Leichtnam/Schauer ISBN9782729888343 déjà773, pas de discriminateur.',L+' ; https://catalogue1.biblio.enp.edu.dz/index.php?id=3519&lvl=notice_display ; https://www.editions-ellipses.fr/fr/accueil/6388-mathematiques-polytechnique-et-ens-algebre-geometrie-exercices-corriges-9782729849672.html ; https://catalogue1.biblio.enp.edu.dz/index.php?id=3383&lvl=notice_display')
hold(2291,'Laura Gay RDO Algèbre1 seulement, série Ramis/Deschamps/Odoux probable mais multiples éditions, aucun titre/éditeur exact.',L)
hold(2301,'Laura Gay Tauvel Géométrie agrégation générique, éditions 2001/2005 distinctes et 2506 Masson1997, aucun ordinal.',L+' ; https://www.eyrolles.com/Sciences/Livre/cours-de-geometrie-9782100058709/ ; https://maktabati.univ-usto.dz/pmb_mi/index.php?id=3741&lvl=notice_display')
hold(2360,'Laura Gay RDO3 abrégé, Ramis/Deschamps/Odoux probable, Masson/Dunod éditions différentes et 1521 déjà ISBN; pas de transfert.',L)
hold(2370,'Laura Gay Zuily-Queffélec sans titre ni date, multiples editions Analyse pour agrégation, aucun choix.',L)
hold(2375,'Laura Gay Statistique titre générique Bertrand/Maumy-Bertrand, Statistique en 80 fiches ISBN9782100544837 vs Initiation statistique avec R plusieurs éditions et ebooks; 967 voisin.',L+' ; https://www.mollat.com/livres/1590139/frederic-bertrand-statistique-en-80-fiches-pour-les-scientifiques ; https://www.dunod.com/sciences-techniques/initiation-statistique-avec-r-cours-exemples-exercices-et-problemes-corriges-1')
hold(2383,'NewMegaMaths collection Mercier agrégation interne, ensemble de titres annales 1655/1656/1931 déjà ISBN, aucun volume isolé.',N)
hold(2521,'NewMegaMaths annales agrégation interne 1989–2023 lien agrégat de sujets/solutions, aucun ISBN commercial unique.',N+' ; https://archive.org/details/annalesagregationinterne1989-2023')
hold(2522,'NewMegaMaths annales agrégation externe 1958–1965 lien agrégat de sujets, aucun ISBN commercial unique.',N+' ; https://archive.org/details/Annalesagregationexterne1958a1965')
hold(2527,'NewMegaMaths banque de problèmes serveur UPS, ressources de concours en ligne, pas de monographie.',N)
hold(2528,'NewMegaMaths cite cours et exercices de nombreux CPGE Tout-en-un, pas une manifestation ISBN unique.',N)
hold(2529,'NewMegaMaths cite plans/leçons agreg-maths.fr en ligne, pas de monographie.',N)
hold(3027,'Gontier cours L3 2017–20 en ligne auteur, sans ISBN.',H+'077_lamboley_course_versions.md:11 ; https://www.ceremade.dauphine.fr/~gontier/enseignement.html')
hold(3041,'Matheron cours en ligne topologie/analyse fonctionnelle, pas ISBN commercial.',H+'077_lamboley_course_versions.md:13 ; https://matheron.perso.math.cnrs.fr/enseignement_fichiers/topanafonc.pdf')
hold(3042,'Minerbe cours L3 3M266, ressource auteur, pas ISBN.',H+'077_lamboley_course_versions.md:14 ; https://perso.imj-prg.fr/vincent-minerbe/enseignement/')
hold(3047,'Perrin texte conférence logistique, pas ISBN commercial.',H+'077_lamboley_course_versions.md:15 ; https://www.imo.universite-paris-saclay.fr/~daniel.perrin/Conferences/logistiqueDP.pdf')
hold(3116,'Greenberg/Harper 1981 original paperback9780805335576 vs hardback0805335587 et formats CRC ultérieurs ; source générique.',S+' ; https://api.pageplace.de/preview/DT0400.9780429970955_A35173120/preview-9780429970955_A35173120.pdf')
hold(3134,'Hirsch/Lacombe Masson1997, Dunod1999/2009, ISBN déjà722/1617/1455, aucune édition source.',S+' ; https://www.hachette.fr/livre/elements-danalyse-fonctionnelle-cours-et-exercices-np-9782100535941/')
hold(3142,'Cartan titre générique 1961 Hermann vs 1997 558 ISBN9782705652159, 38/1170/3008 distinctes.',S+' ; https://bibmath.math.unistra.fr/Record.htm?idlist=315&record=19317267124911354499')
hold(3146,'Strogatz 1994 vs éditions ultérieures et formats, source sans année/support.',S+' ; '+H+'076_scribd_print_imprints.md:32')
add(3167,'9782225850172','Scribd bibliographie originale archivée introduction au calcul scientifique ch.I–III, initiales B.Lucquin O.Pironneau, exact français. BnF ISBN10 2225850178 notice imprimée unique Masson1996 et Sudoc PPN003804151; INRAE et ENSMA attestent imprimé exact, impressions 1996/1997 même ISBN. Aucun autre ISBN français de titre exact trouvé, anglais Wiley1998 distinct. Aucune collision ni autre notice concurrente. Éditeur/année/édition/crédits préservés.',S+' ; https://catalogue.bnf.fr/ark:/12148/cb358070302 ; https://www.sudoc.fr/services/isbn2ppn/9782225850172 ; https://belinrae.inrae.fr/index.php?id=204864&lvl=notice_display ; https://bibliotheque.ensma.fr/index.php?id=5322&lvl=indexint_see ; https://obnb.uk/p8075021-introduction-to-scientific-computing')
hold(3169,'Schatzman Dunod2001 ISBN9782100055524 vs 2004 3057 ISBN9782100487325, source sans année.',S+' ; https://catalogue.cefe.cnrs.fr/index.php?id=7283&lvl=author_see ; https://www.dunod.com/sciences-techniques/analyse-numerique-une-approche-mathematique')
hold(3185,'Dacunha 1982 ISBN9782225745478 déjà1038 vs 1994 ISBN9782225843143, exercice 1039 séparé.',S+' ; https://catalogue.bnf.fr/ark:/12148/cb376987212 ; https://bibliotheque.ensfea.fr/index.php?id=26828&lvl=notice_display')
hold(3197,'Laviéville Bordas1993 ISBN9782040196103 vs Dunod1999 ISBN9782100032129, plusieurs éditions, aucun choix.',S+' ; https://www.chasse-aux-livres.fr/prix/2040196102/statistique-et-probabilites-michel-lavieville-9782040196103 ; https://www.chasse-aux-livres.fr/prix/2100032127/statistique-et-probabilites-michel-lavieville-9782100032129')
