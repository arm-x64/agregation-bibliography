"""367: exact linked documents and generic references without manifestation evidence."""
REVIEWED={}
P='data/original/html/nicolas.patrois.free.fr__maths__agregation__index.xhtml'
H='data/review/metadata/'
N='data/original/html/sites.google.com__view__newmegamaths__agregation.html'
A='data/original/html/agreg-maths.fr__livres.html'
def hold(i,reason,evidence=A):
 assert i not in REVIEWED
 REVIEWED[i]=('HOLD_CONCRET',None,reason,evidence)
def add(i,isbn,reason,evidence):
 assert i not in REVIEWED
 REVIEWED[i]=('AJOUT_367',isbn,reason,evidence)
for i,reason,line in [
 (2147,'Paugam cours Rennes 1 daté 12 mai 2005, pas manifestation commerciale.',36),
 (2151,'Baker notes p-adiques datées 12 août 2007, pas ISBN commercial de ce document.',40),
 (2158,'Acosta article American Mathematical Monthly 110/8 octobre2003 pp694–706.',47),
 (2159,'Coste cours semialgebraic geometry daté octobre2002.',48),
 (2160,'Borwein article Ramanujan Journal 5/1 2001 DOI10.1023/A:1011497229317, manuscrit lié.',49),
 (2163,'Hamzaoui mémoire M.Sc. Montréal août1993, source PostScript.',52),
 (2167,'Jacquelin document sur trisection daté 25 novembre2007.',56),
 (2168,'Chênevert exposé final MAT7600 novembre2001.',57),
 (2169,'Chapman note du 30 avril1999, version corrigée 7 juillet2003.',58),
 (2170,'Housni document daté du 13 août2006.',59)]:
 hold(i,reason,P+' ; '+H+'071_remaining_linked_documents.md:'+str(line))
hold(2523,'Agrégation externe 1963, trois sujets d’épreuve regroupés, pas une publication commerciale individualisée.',N)
hold(2525,'Concours communs 2009 MP, sujet de concours individuel, aucun ISBN attesté.',N)
hold(2526,'ENS Lyon 1990 problème de concours, pas une monographie.',N)
for i,reason,line in [
 (3004,'Boyer cours analyse numérique version 14 octobre2014, affilié Aix-Marseille, PDF.',7),
 (3005,'Boyer cours EDO version 19 octobre2017, PDF.',8),
 (3011,'Danchin cours L3 2010–2011, PDF auteur.',9),
 (3021,'Frouvelle cours L3 2016–2017, PDF daté 5 mai2017.',10),
 (3036,'Lazzarini polycopié agrégation explicitement 2021 dans référence Laz.',12)]:
 hold(i,reason,H+'077_lamboley_course_versions.md:'+str(line))
hold(27,'Billingsley Probability and Measure éditions multiples Wiley dont 2220 3e 9780471007104, 3001 anniversary, source sans date/medium.',A+' ; https://www.wiley.com/en-us/shop/general-introductory-statistics/probability-and-measure-anniversary-edition-p-9781118122372')
hold(38,'Cartan éditions 1961 et 1985 6e, ISBN9782705652159 déjà558, autres notices 1170/3008/3142.',A+' ; https://bibmath.math.unistra.fr/Record.htm?idlist=315&record=19317267124911354499')
hold(41,'Analyse1 Chambert-Loir crédit incomplet, Masson/Dunod et 569 ISBN9782225855160; référence ne précise pas édition.')
hold(42,'Analyse2 Chambert-Loir crédit incomplet; 2991 seconde éd ISBN9782100045464; ancienne Masson et autres références 1173/2335/2617, source non discriminante.')
hold(46,'Cohen titre Number Thoery ne précise pas volume, deux volumes Springer 2185/2186; ni année ni support.')
hold(47,'Cohen titre générique Algebraic number theory, 3157 a exact A Course in Computational Algebraic Number Theory ISBN9783540556404; 2184 autre ouvrage voisin, source ne tranche.')
hold(62,'Durrett plusieurs éditions, 1204 3e ISBN9780534424411 et 2219 5e ISBN9781108473682; pas de transfert.')
hold(78,'Francinou/Gianella plusieurs séries et tomes, Masson et Cassini, références 659–666/1907–1910, titre sans volume.')
hold(98,'Hirsch/Lacombe Masson1997, Dunod1999 et 2009 déjà 722/1617/1455 (ISBN distincts), édition indéterminée.')
hold(108,'Leichtnam titre abrégé Analyse, volumes1/2, Schauer non indiqué et 772–775 avec ISBN, 2783/2784 distincts.')
hold(136,'Ramis L3 seul, collectif et plusieurs éditions, pas de manifestation précise.')
hold(137,'Ramis Algèbre et géométrie titre générique; 256 et volumes Masson distincts; attribution et série pas précisées.')
hold(143,'Rombaldi titre générique, 2492 ISBN9782711771868 déjà, 881/2362/2869 distinctes, aucune édition.')
hold(145,'Roseau Masson1976 ISBN9782225437588 et réimpression listing2000 même ISBN, mais édition universitaire Skopje1976 même titre, pas de medium/éditeur source.',A+' ; https://ci.nii.ac.jp/ncid/BA22956284 ; https://books.google.com/books?id=sm7QAAAAMAAJ ; https://bibliotheque.univkara.tg/index.php/domaines/math/equations-differentielles')
hold(151,'Rudin traduction Auliac 1995 ISBN9782840741084 et 2006 9782100500352, 1312 autre notice, aucun discriminant.',A+' ; https://catalogue.bnf.fr/ark:/12148/cb36152141r ; https://www.decitre.fr/livres/principes-d-analyse-mathematique-9782100500352.html')
hold(162,'Smart Fixed point theorems hardcover1974 ISBN9780521202893 et paperback1980 9780521298339, aucune précision de la source.',A+' ; https://jyu.finna.fi/Record/jykdok.266723 ; https://opac.iub.edu.bd/cgi-bin/koha/opac-detail.pl?biblionumber=10513')
hold(168,'Tauvel Géométrie plusieurs éditions : 2001 Cours ISBN9782100058709 et 2005 2e ISBN9782100494132 ; source sans édition.',A+' ; https://www.eyrolles.com/Sciences/Livre/cours-de-geometrie-9782100058709/ ; https://maktabati.univ-usto.dz/pmb_mi/index.php?id=3741&lvl=notice_display')
hold(190,'Cori/Lascar Masson ancienne édition et Dunod réédition, source sans édition.',A+' ; https://agreg-maths.fr/livres/189 ; https://www.apmep.fr/article6838 ; '+H+'053_cs_imprints_and_rosters.md:19')
hold(191,'Cori/Lascar tome2 plusieurs éditions Masson/Dunod sans manifestation déterminée.',A+' ; https://agreg-maths.fr/livres/190 ; https://www.apmep.fr/article6838')
hold(263,'Mercier titre/auteur seul, page source ne précise ni ISBN ni éditeur.',A+' ; https://agreg-maths.fr/livres/263 ; '+H+'055_math_imprints.md:25')
hold(323,'Ramis vol3 Masson1982, Dunod1998 et 2021 distincts; aucun choix.',A+' ; https://www.bm-auxerre.fr/index.php/notices/topologie-et-elements-danalyse ; https://pmb.univ-batna2.dz/opac_css/index.php?id=1902&lvl=notice_display ; https://www.hachette.fr/livre/le-cours-de-mathematiques-t3-topologie-et-elements-danalyse-9782100836635/')
hold(362,'Arnaudiès/Fraysse tome4 BnF ISBN2040165509 et Dunod2000 ISBN2100031384; pas d’édition.',A+' ; https://catalogue.bnf.fr/ark:/12148/cb376634980 ; https://www.decitre.fr/livres/cours-de-mathematiques-9782100031382.html')
hold(389,'Lelong-Ferrand tome3 générique, 2790 concurrent, plusieurs éditions Masson/Dunod.',A+' ; https://www.dunod.com/sciences-techniques/cours-mathematiques-cours-et-exercices-corriges')
hold(390,'Lascaux tome1 Masson1993 ISBN9782225841224 vs Dunod2000 9782100053346; stock 758 combiné préservé.',A+' ; https://pmb.enstp.edu.dz/opac_css/index.php?id=64843&lvl=notice_display ; https://catalogue.univ-mosta.dz/fst/index.php?id=9843&lvl=author_see')
hold(391,'Lascaux tome2 Masson1987 ISBN9782903607609 vs Dunod2004; stock 758 combiné préservé.',A+' ; https://labiblio.ensea.ed.ci/opac_css/index.php?id=503&lvl=author_see ; https://www.hachette.fr/livre/analyse-numerique-matricielle-appliquee-lart-de-lingenieur-tome-2-methodes-iteratives/')
hold(393,'Escofier Galois 2000 ISBN9782100053124 vs 2020 9782100820290, edition non précisée.',A+' ; https://catalogue-biblio.univ-setif.dz/pmb/opac_css/index.php?id=108601&lvl=notice_display ; https://www.hachette.fr/livre/theorie-de-galois-2e-ed-cours-et-exercices-corriges-9782100820290/')
hold(395,'FGN vol6 source générique, 400 nouvelle série ISBN9782842252465 déjà ; pas d’édition prouvée.',A+' ; https://agreg-maths.fr/livres/395')
hold(396,'Escofier Galois abrégé, 2000 vs 2020, même incertitude 393.',A+' ; https://www.hachette.fr/livre/theorie-de-galois-2e-ed-cours-et-exercices-corriges-9782100820290/')
hold(397,'FGN nouvelle édition vol3, ISBN9782842252434 équiv 2842252438 déjà 1008 ; pas de transfert.',A+' ; https://agreg-maths.fr/livres/397 ; https://cassini.fr/103-oraux-x-ens-mathematiques-nouvelle-serie-vol-3.html')
hold(418,'Lelong-Ferrand titre Algèbre tome1 générique, concurrent 1260, éditions et imprints multiples.',A+' ; https://www.dunod.com/sciences-techniques/cours-mathematiques-cours-et-exercices-corriges')
hold(425,'Lelong-Ferrand tome4, éditions multiples dont 1989 9782040026066, concurrent 2791.',A+' ; https://catalogue.univ-mosta.dz/bc/index.php?id=13695&lvl=author_see')
M='https://www.agregmaster.fr/blog/bibliographie-ideale-agregation'
hold(1111,'Perrin titre générique, ISBN Ellipses 9782729855529 déjà839 et ENSJF9782859290115 déjà840.',M+' ; https://fermi-doc.univ-tlse3.fr/index.php?id=4499&lvl=notice_display')
hold(1113,'FGN exercices algèbre, PDF recommande séries, pas de tome ni ISBN.',M)
hold(1120,'FGN référence générique, PDF recommande série entière, pas de tome ni ISBN.',M)
hold(1126,'Le Gall titre générique, auteur distingue notes de cours et livre anglais; pas d’ISBN de citation exacte.',M+' ; https://www.imo.universite-paris-saclay.fr/~jean-francois.le-gall/teaching.html')
hold(1133,'FGN série Algèbre, sans volume dans CSV/PDF, aucun ISBN unique.',M)
hold(1134,'FGN série Analyse, sans volume dans CSV/PDF, aucun ISBN unique.',M)
