"""368: review generic and collective source identities; verified sole manifestation only."""
REVIEWED={}
F='data/original/html/agregmaths.free.fr__page=livres.html'
A='data/original/html/animathor.fr__blog__bibliographie-mathematique-l3-magistere.html'
D='data/original/pdf/benjamin.dadoun.free.fr__couplages.pdf'
H='data/review/metadata/'
def hold(i,reason,evidence=A):
 assert i not in REVIEWED
 REVIEWED[i]=('HOLD_CONCRET',None,reason,evidence)
def add(i,isbn,reason,evidence):
 assert i not in REVIEWED
 REVIEWED[i]=('AJOUT_368',isbn,reason,evidence)
hold(1335,'Recommandation collection collective L1-L2-L3 Analyse, ouvrages pluriels et multiples éditions, aucun volume isolé.',F)
hold(1340,'FGN ensemble de sept volumes (trois algèbre quatre analyse); les volumes ont des ISBN distincts.',F)
hold(1341,'FGN un ouvrage d’exercices non identifié précisément (pas titre/volume), aucune manifestation.',F)
hold(1348,'Citation trois Madère et Nourdin, ensemble de quatre références non précisées, pas un ISBN.',F)
hold(1356,'Gonnord/Tosel deux volumes non précisés, ni titre exact ni manifestation.',F)
hold(1361,'Chambert-Loir livres d’exercices sans titres, volumes et auteurs secondaires absents.',F)
hold(1367,'Ross traduction plusieurs éditions PPUR/EPFL, 1987 ISBN9782880741181 vs 2002 9782880743277 et 2014 9782889150915; autre 1308 générique.',F+' ; https://maktabati.univ-usto.dz/pmb_centrale/index.php?id=1953&lvl=author_see ; https://catalogue.univ-mosta.dz/fst/index.php?id=6242&lvl=notice_display ; https://www.epflpress.org/produit/338/9782889150915/initiation-aux-probabilites')
hold(1368,'Foata/Fuchs recommandation sujets probabilités sans titre, plusieurs livres et éditions.',F)
hold(1369,'Toulouse probabilités ouvrages génériques, aucun titre exact; ISBN 929 distinct non transféré.',F)
hold(1370,'Ouvrard probabilités ouvrages génériques, tomes I/II et éditions, ISBN de 1057 non transféré.',F)
hold(1374,'Courant/Robbins traduction française Anglade/Py, Cassini2015 ISBN9782842252045 et 2018 9782842252366, source générique sans édition.',A+' ; https://www.decitre.fr/livres/qu-est-ce-que-les-mathematiques-une-introduction-elementaire-aux-idees-et-aux-methodes-9782842252045.html ; https://cassini.fr/gb/3-qu-est-ce-que-les-mathematiques-une-introduction-elementaire-aux-idees-et-aux-methodes.html')
add(1377,'9782842250898','Titre français exact L’algèbre linéaire en problèmes Paul Halmos dans l’archive Animathor; publisher Cassini seul imprimé documenté exact, Biskra imprimé et revue APMEP contemporaine même ISBN. Recherche ciblée formes concurrentes/ebook ne trouve pas d’ISBN distinct français. Original anglais autre titre; aucune collision ni autre notice concurrente du même titre. Année, édition, éditeur NULL inchangés.',A+' ; https://cassini.fr/10-l-algebre-lineaire-en-problemes.html ; https://documentation.univ-biskra.dz/bibsenv/opac_css/index.php?id=4745&lvl=notice_display ; https://www.apmep.fr/L-Algebre-lineaire-en-problemes')
hold(1378,'Graham/Knuth/Patashnik traduction française Thomson 9782841809813 vs Vuibert 9782711748242, auteur précise même traduction reprise mais ISBN distincts; 2178 autre notice.',A+' ; https://cs.stanford.edu/~knuth/gkp.html ; https://www.eyrolles.com/Informatique/Livre/mathematiques-concretes-9782711748242/ ; https://bu.univ-chlef.dz/index.php?id=3767&lvl=indexint_see')
hold(1383,'Halmos traducteur Gardelle, original Gauthier-Villars plusieurs éditions et Gabay facsimilé 9782876471269; source n’établit pas tirage.',A+' ; https://catalogue1.biblio.enp.edu.dz/index.php?id=21265&lvl=notice_display ; https://www.gabay-editeur.com/HALMOS-Introduction-a-la-theorie-des-ensembles-2e-ed-1970')
hold(1387,'Rotman A First Course in Abstract Algebra plusieurs éditions, titre générique et aucune date/support.',A+' ; '+H+'064_math_imprints_pham.md:31')
hold(1393,'Skandalis titre normalisé voisin Topologie et analyse ISBN9782100045310 déjà1071; 239/3058 génériques, pas d’édition exacte.',A+' ; https://smf.emath.fr/system/files/filepdf/Gaz-91.pdf#page=64')
hold(1395,'Gelbaum/Olmsted Counterexamples in Analysis original Holden-Day et Dover reissue, source sans édition/support.',A+' ; '+H+'064_math_imprints_pham.md:31')
hold(1397,'Animathor explicite polycopié suivi 2003–04, lien exact de Villani; pas de monographie.',A+' ; https://www.cedricvillani.org/sites/dev/files/old_images/2013/03/IAF.pdf')
hold(1400,'Animathor parle du cours Ulm et lie le PDF notes Paulin, aucun ISBN commercial exact.',A+' ; https://www.imo.universite-paris-saclay.fr/~frederic.paulin/notescours/cours_analyseI.pdf')
hold(1404,'Arnold traduction russe Djilali Embarek, éditions/impressions MIR et autres, 479/2557 distinctes; aucune manifestation source.',A+' ; '+H+'064_math_imprints_pham.md:31')
hold(1408,'Mansuy première édition imprimée 9782916352817 et auteur propose seconde version en téléchargement; source ne fixe pas support ni édition.',A+' ; https://www.rogermansuy.fr/pub1.html ; https://www.mollat.com/livres/2403419/roger-mansuy-introduction-aux-graphes-aleatoires-et-a-la-methode-probabiliste')
hold(1412,'Animathor polycopié Lyon 2003–04, lien exact auteur PDF Variable complexe, pas ISBN commercial.',A+' ; https://www-fourier.ujf-grenoble.fr/~demailly/manuscripts/variable_complexe.pdf')
hold(1417,'Berger archive titre conjoint Géométrie I (et II), série CEDIC cinq volumes et réédition deux volumes, 503–508/1799 proches.',A+' ; https://publimath.fr/AVM95020/')
hold(1418,'Berger archive même titre conjoint I (et II), série originale et réédition, 1800 autre titre; aucune édition distinguée.',A+' ; https://publimath.fr/AVM95020/')
hold(1423,'Prasolov anglais AMS1995 ISBN9780821803561 et Universities Press India1998 ISBN9788173711183, source sans imprint.',A+' ; https://www.iri.upc.edu/people/thomas/Collection/details/39205.html ; https://find.uoc.ac.in/Record/51828/Description')
hold(1424,'Weeks plusieurs éditions dès 1985 puis 2001/2020 et formats; aucune édition dans source.',A+' ; https://www.routledge.com/The-Shape-of-Space/Weeks/p/book/9781138061217')
hold(1425,'Petit Topologicon source dit librement téléchargeable, aucune manifestation ISBN commerciale déterminée.')
hold(1427,'Adams Knot Book Freeman1994 vs AMS2004 et formats numériques/édition régionale; aucun discriminant.',A+' ; https://search.worldcat.org/en/title/55633800 ; https://www.vitalsource.com/products/the-knot-book-colin-c-adams-v9781470424909')
hold(1437,'Stanley vol1 source dit librement téléchargeable, multiples éditions; 1074 ISBN9780534065461 et 2894 distinctes, pas de transfert.')
hold(1536,'Dadoun citation d’épreuve de concours Polytechnique1982, pas de publication commerciale.',D)
hold(1545,'Dadoun Chambert-Loir/Fermigier Analyse2 sans édition ni imprint, 2991 seconde éd ISBN déjà; plusieurs notices concurrentes.',D)
hold(1549,'Dadoun cours logique et calculabilité, URL auteur ~comon/Logique1/ explicite dans PDF; pas de manifestation commerciale.',D)
hold(1553,'Dadoun article/exercice212 Revue Filière Mathématiques n110 et non monographie.',D)
hold(1556,'Dadoun FGN algèbre2, multiples éditions et 660/1217/1502/1609/2203; pas d’ordinal ni ISBN source.',D+' ; https://cassini.fr/img/compagnons/PLAN-FGN.pdf')
hold(1557,'Dadoun FGN algèbre3, anciennes/nouvelles éditions et 1219,1610 ISBN déjà; aucune édition précise.',D+' ; https://cassini.fr/img/compagnons/PLAN-FGN.pdf')
hold(1558,'Dadoun FGN Analyse1 sans ordinal, 1450/1611/1747/2198 et séries distinctes; pas de choix.',D+' ; https://cassini.fr/img/compagnons/PLAN-FGN.pdf')
hold(1559,'Dadoun FGN Analyse4 sans ordinal, 1451 ISBN9782842251574 déjà et 1612/1750/2201 distincts.',D+' ; https://cassini.fr/img/compagnons/PLAN-FGN.pdf')
hold(1560,'Froidevaux/Gaudel/Soria McGraw-Hill1990 ISBN2704212171 vs Ediscience1993 2840740230, 201 autre notice, source sans édition.',D+' ; https://catalogue.univ-mosta.dz/bc/index.php?id=819&lvl=coll_see ; https://wiki.inria.fr/sciencinfolycee/Types_de_donn%C3%A9es_et_algorithmes')
hold(1561,'Goubault-Larrecq/Mackie Springer hardcover9780792345930 vs soft9781402003684 et ebook; 1854 autre, source générique.',D+' ; https://link.springer.com/book/9781402003684')
add(1565,'9782100058877','Dadoun PDF p25 2014-11-08, citation GRUNE Dick et al. Compilateurs. BnF SRU titre+auteur identifie un seul imprimé français Dunod2002 avec ISBN10 2100058878, deux catalogues universitaires corroborent. Recherche variantes édition/ebook ne trouve aucun autre français exact; anglais original et autre roster exclus. Pas de collision ni autre notice concurrente, autres champs conservés.',D+' ; https://catalogue.bnf.fr/ark:/12148/cb38897875h ; https://bibfac.univ-biskra.dz/bibfacst/opac_css/index.php?id=4165&lvl=notice_display ; https://catalogue-tech.univ-setif.dz/opac_css/index.php?id=6612&lvl=notice_display')
hold(1566,'Haddad Algorithmique cours agrégation, Dadoun p25 lien explicite PDF universitaire.',D+' ; http://www.lsv.ens-cachan.fr/~haddad/courstdagreg.pdf')
hold(1568,'Hopcroft/Motwani/Ullman multiples 2e/3e éditions et éditions internationales; 1838 et 2745 autres notices.',D)
add(1570,'9782729879815','Dadoun PDF p25 citation Éric Leichtnam seul Exercices corrigés oraux ENS/Polytechnique Analyse. BnF imprimé2000 tome Analyse solo ISBN10 2729879811, Ellipses exact titre auteur seul et un imprimé, Chlef et Saïda corroborent. Ancienne série Leichtnam+Schauer distincte par co-auteur; pas de concurrent solo exact ni ISBN numérique distinct trouvé. Aucun ISBN équivalent. Autres champs conservés.',D+' ; https://catalogue.bnf.fr/ark:/12148/cb37101227b ; https://www.editions-ellipses.fr/fr/accueil/12223-mathematiques-polytechnique-et-ens-analyse-exercices-corriges-9782729879815.html ; https://bu.univ-chlef.dz/index.php?id=51&lvl=author_see ; https://adminbuc.univ-saida.dz/opac_css/index.php?id=22524&lvl=notice_display')
hold(1583,'Article/exercice RFM précis cité Dadoun p26 et non monographie.',D)
hold(1584,'Article/exercice RFM précis cité Dadoun p26 et non monographie.',D)
U='https://formations.univ-brest.fr/fr/index/sciences-technologies-sante-STS/master-XB/master-mathematiques-et-applications-INR9ACG9/parcours-mathematiques-avancees-pour-l-enseignement-secondaire-et-superieur-INR9AFHK.html'
hold(1721,'UBO référence tomes3+4 conjointe, pas un ISBN unique; PDF archivé sans lien précis.',U)
hold(1722,'UBO référence générique ancienne, 2515 déjà ISBN9782225848841; pas de transfert.',U)
N='https://github.com/Naereen/Bibliographie-agregation-maths-option-info/blob/main/references.pdf'
for i,k in [(1735,53593),(1736,52811),(1737,53518)]:
 hold(i,f'Naereen p2 Koha ENS-Cachan ancien {k} inaccessible; aucun ISBN de notice exact; 470/471/472 autres volumes, 472 déjà ISBN.',N+' ; https://ens-paris-saclay.fr/bibliotheque/ressources-documentaires/focus')
for i,name in [(1738,'analyse1'),(1739,'analyse2'),(1740,'analyse3'),(1741,'algebre1'),(1742,'algebre2')]:
 hold(i,'Naereen p2 lien direct PDF, support numérique mais pas ISBN exact établi; plusieurs impressions distinctes, aucun transfert.',N+' ; http://perso.crans.org/besson/agreg/b/chambert-loir_fermigier_'+name+'.pdf')
