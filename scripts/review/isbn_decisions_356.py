"""Checkpoint 356: 55 remaining priority5 recommendations, 35+20 independent."""
REVIEWED={}
Q='data/review/isbn-queue-355.csv'
L='data/original/html/sites.google.com__site__lauragaymath__agregation__bibliographie.html'
T='data/original/html/nthiery.github.io__agregation.html'
R='data/csv/riche.perso.math.cnrs.fr__livres.csv'
H='data/review/metadata/073_laura_gay_bibliography.md'
M='data/original/html/sites.google.com__view__newmegamaths__agregation.html'
def hold(i,reason,evidence=Q):
    assert i not in REVIEWED
    REVIEWED[i]=('HOLD_CONCRET',None,reason,evidence)
def add(i,isbn,reason,evidence):
    assert i not in REVIEWED
    REVIEWED[i]=('AJOUT_356',isbn,reason,evidence)
hold(2083,'Blog quatre De Boeck orange, seul nom Basbois et collection, titre individuel non déterminé.',Q+' ; docs/355_metadata.md')
hold(2177,'Cox/Little/O’Shea plusieurs éditions Springer, papier/numérique ; 53 apparenté, source Thiéry sans date ou lien.',T)
hold(2182,'Chvátal original 1983 deux reliures 9780716711957/9780716715870, réédition 2016 9781429280518 ; aucun discriminateur source.',T+' ; https://www.finna.fi/Record/vaari.1356812?lng=en-gb ; https://books.google.com/books/about/Linear_Programming.html?id=05QZvgAACAAJ')
hold(2184,'Cohen Springer plusieurs supports, bibliographie Thiéry sans date/lien ; distinct A Course 3157. Aucun ISBN spécifique.',T)
hold(2192,'Schrijver 1986 original, 1998 broché 9780471982326, distinct ISBN et support ; Thiéry générique.',T+' ; https://katalog.bibliothek.kit.edu/bib/69080 ; https://www.wiley.com/en-us/theory-of-linear-and-integer-programming-p-9780471982326')
for i in (2238,2239,2240,2249,2250,2251,2252):hold(i,'FGN ancien titre thématique, plusieurs réimpressions et éditions/ISBN, autres notices exactes ou proches 659–665, 1450–1452, 1610, 3019/3020 ; aucun indice date/ordinal propre à cette référence Riche.',R+' ; https://cassini.fr/img/compagnons/PLAN-FGN.pdf')
hold(2246,'Exercices corrigés Dunod ISBN 9782100044474 déjà 3038, source auteur initiale D. Massat, aucune fusion.',R+' ; '+Q)
hold(2257,'Dunod ISBN candidat 9782100014705, plusieurs dates et mention nouvelle édition ; témoin indépendant institutionnel avec ISBN exact non trouvé, source sans date/édition.',L+' ; '+H+' ; https://www.hachette.fr/livre/exercices-resolus-du-cours-de-mathematiques-tome-1-algebre-9782100014705/')
hold(2258,'Arnaudiès/Fraysse tome1 plusieurs tirages, distinct Lelong-Ferrand ; 1477, 330, 418 apparentés. Pas d’attribution.',L+' ; '+H)
hold(2260,'Berhuy 2012 ISBN 9782916352251 vs deuxième édition 9782916352824, source générique.',L+' ; https://biblio.estin.dz/index.php?id=386&lvl=notice_display ; https://bibliotheque.uasz.sn/index.php?id=13787&lvl=notice_display')
hold(2261,'Biasi Livre I Algèbre, plusieurs éditions et titres, 1651/2410 déjà renseignés et source sans ordinal.',L+' ; '+H)
hold(2263,'Carrega Théorie des corps 1989 et 2001 ISBN déjà 2416/553, pas de transfert.',L+' ; '+H)
add(2268,'9782729819408','Deux auteurs et titre français exacts ; Ellipses seul imprimé 2004 documenté (POD même ISBN, aucune offre numérique), USTO ISBN10 physique et Guelma ISBN13, bibliographie auteur même version française distincte anglaise. Recherche concurrente négative, aucune autre notice plausible.',L+' ; https://www.editions-ellipses.fr/fr/accueil/3202-1001-problemes-en-theorie-classique-des-nombres-9782729819408.html ; https://maktabati.univ-usto.dz/pmb_mi/index.php?id=2447&lvl=author_see ; https://pmb.univ-guelma.dz/opac_css/index.php?id=4828&lvl=indexint_see ; https://www.jeanmariedekoninck.mat.ulaval.ca/publications')
hold(2271,'Eiden Géométrie analytique classique ISBN 9782916352084 déjà 632 ; autre 1421, ne pas transférer.',L+' ; '+H)
hold(2272,'Francinou/Gianella exercices algèbre1 Masson 9782225831096 déjà 1500.',L+' ; '+H)
hold(2274,'Goblot Masson ancien papier 9782225848483 vs autres éditions notamment Ellipses ; autre 1228 même cours/exercices, aucune attribution unique.',L+' ; https://www.chasse-aux-livres.fr/prix/2225848483/algebre-lineaire-remi-goblot-9782225848483 ; https://www.editions-ellipses.fr/fr/accueil/4803-algebre-lineaire-9782729825676.html')
hold(2277,'Ladegaillerie 9782729814168 déjà 1253 ; aucun transfert.',L+' ; '+H)
hold(2278,'Cours Lelong-Ferrand/Arnaudiès, éditions/tirages multiples, 1477/2787/2788 ; source non datée.',L+' ; '+H)
hold(2280,'Madère Leçons d’algèbre ISBN 9782729868277 déjà 1663 ; autres 1958/2457.',L+' ; '+H)
hold(2282,'Fondamentaux Mercier Publibook ISBN 9782748349658 candidat commercial, catalogue IRMA et titre correspondent mais éditeur exact et unicité de manifestation non établis.',L+' ; '+H+' ; https://www.mollat.com/livres/1414858/dany-jack-mercier-fondamentaux-de-geometrie-pour-les-concours-grandes-ecoles-capes-agregation')
hold(2287,'Monier Géométrie MPSI 3e 2003 9782100079391 vs 4e 2006 9782100498369 ; source générique, 3083 apparenté.',L+' ; https://catalogue.bnf.fr/ark%3A/12148/cb390420498 ; https://www.decitre.fr/livres/geometrie-mpsi-9782100498369.html')
hold(2297,'Saux Picart/Rannou ISBN 9782729810252 déjà 903, 255 autre citation.',L+' ; '+Q)
hold(2302,'Tisseron 1983/2001 déjà 2508/925 ; aucune édition précisée.',L+' ; '+Q)
hold(2303,'Trignan ISBN candidats 9782853946650/9782853944083 et autres 315/1326 génériques ; aucune édition précisée.',L+' ; '+M+' ; docs/351_metadata.md')
hold(2304,'Truffault titre cours/exercices mais 322 même ouvrage générique, 2908 fascicule IREM distinct ; pas d’allocation arbitraire.',L+' ; '+H)
add(2309,'9782729818623','Source Laura Gay groupe explicitement les volumes 1,3,4 de Debeaumarché (revue 073) ; volume1 seul imprimé MPSI-PCSI Ellipses 2004 documenté, BnF exact broché et Sétif exemplaire ISBN13. Recherche concurrente négative ; autres volumes distincts, aucun équivalent.',L+' ; '+H+' ; https://www.editions-ellipses.fr/fr/accueil/3209-manuel-de-mathematiques-volume-1-analyse-et-geometrie-differentielle-prepas-scientifiques-1re-annee-mp-si-pc-si-9782729818623.html ; https://catalogue.bnf.fr/ark%3A/12148/cb39182945c ; https://catalogue-tech.univ-setif.dz/opac_css/index.php?id=10485&lvl=notice_display')
hold(2311,'Debeaumarché volume4 générique, même ouvrage 343, ne pas attribuer arbitrairement.',L+' ; '+H)
hold(2316,'Mneimné/Testard ISBN 9782705660406 déjà 3043 ; 813/1275/1352/1571 apparentés.',L+' ; '+H)
hold(2323,'Hermann papier 9782705668969 et PDF 9782705676650 distincts ; source sans support.',L+' ; https://www.editions-hermann.fr/livre/problemes-classiques-en-theorie-des-equations-aux-derives-partielles-rachel-ababou-boumaaz ; https://www.decitre.fr/ebooks/problemes-classiques-en-theorie-des-equations-aux-derivees-partielles-9782705676650_9782705676650_10023.html')
hold(2331,'Cadre/Vial ISBN 9782729873233 déjà 2231.',L+' ; '+H)
hold(2346,'Foata/Fuchs Processus stochastiques 2002/2004 manifestations, sans date.',L+' ; https://irma.math.unistra.fr/~foata/proba/tableproc.html ; https://www.hachette.fr/livre/processus-stochastiques-processus-de-poisson-chaines-de-markov-9782100488506/')
hold(2347,'Garet/Kurtzmann multiples éditions/notices 2217/676/3204.',L+' ; '+Q)
hold(2349,'Laamri 9782100510429 déjà 3035 et 751 apparenté.',L+' ; '+Q)
hold(2358,'Pommellet ISBN déjà 1344.',L+' ; '+Q)
hold(2362,'Rombaldi interpolation ISBN 9782711771868 déjà 2492.',L+' ; '+Q)
hold(2365,'Tauvel Analyse complexe cours/exercices multiples éd., source abrégée, 1460 apparenté.',L+' ; '+Q)
hold(2367,'Toulouse ISBN déjà 929.',L+' ; '+Q)
hold(2368,'Willem 9782842250669 déjà 950.',L+' ; '+Q)
hold(2373,'Dupont 2015 9782100721924 vs 2020 9782100806904 et ebook 9782100809974.',L+' ; https://www.dunod.com/prepas-concours/probabilites-et-statistiques-pour-enseignement-capes-caplp-agregation-0')
hold(2374,'Dress 2004 9782100072637 vs 2007 9782100514038 + eISBN 9782100528431.',L+' ; https://www.dunod.com/sciences-techniques/probabilites-et-statistique-z-500-definitions-formules-et-tests-d-hypothese')
hold(2430,'Foata/Fuchs 9782100574247 déjà 3017, plusieurs éd.',M+' ; '+Q)
hold(2432,'Godement I 9783540632122 déjà 3024, formats multiples.',M+' ; '+Q)
hold(2433,'Godement II 9783540006558 déjà 3026, formats multiples.',M+' ; '+Q)
hold(2460,'Métivier 9782729887162 déjà 805.',M+' ; '+Q)
hold(2470,'Ouvrard CAPES-Agrégation volume non précisé ; 1057/1456/1516/2471.',M+' ; '+Q)
hold(2507,'Théodor Masson Initiation analyse numérique 1982 9782903607579, 1989/92 9782903607722, 1994 9782225839245 ; source non datée.',M+' ; https://biblio.helmo.be/opac_css/index.php?id=17875&lvl=author_see ; https://catalogue.univ-mosta.dz/fst/index.php?id=4732&lvl=author_see')
add(2518,'9782729887643','Pichon titre exact et récit personnel original NewMegaMaths ; Ellipses seul imprimé documenté, exemplaire Guelma 1987 et USTO corroborent. Recherche concurrente négative, aucune autre notice plausible ni équivalent. Année/édition inchangées.',M+' ; https://www.editions-ellipses.fr/fr/accueil/12797-23448-courbes-dans-le-plan-et-dans-l-espace-9782729887643.html ; https://pmb.univ-guelma.dz/opac_css/index.php?id=4006&lvl=notice_display ; https://maktabati.univ-usto.dz/pmb_centrale/index.php?id=793&lvl=author_see')
hold(2519,'Lelong-Ferrand/Arnaudiès Géométrie et cinématique, multiples tirages/séries et 476 held ; titre sans édition.',M+' ; '+Q)
hold(2934,'Paugam 9782100513789 imprimé Dunod 2007 confirmé par deux catalogues, mais source recommandation 2019 «pas BA», sans support ; éditeur/BnF non retrouvés, unicité non prouvée.','https://catalogue.univ-mosta.dz/fsei/index.php?id=692&lvl=notice_display ; https://bu.univ-chlef.dz/index.php?id=194941&lvl=author_see ; '+Q)
