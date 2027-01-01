"""366: exact physical source identities and source-linked academic documents."""
REVIEWED={}
Q='data/review/isbn-queue-365.csv'
L='data/original/pdf/agregmaths.free.fr__doc__divers__malle-lyon.pdf'
H='data/review/metadata/'
R='data/original/html/web.archive.org__web__20100814235126__http__agreg-maths.univ-rennes1.fr__bibli.htm--H.html'
P='data/original/html/nicolas.patrois.free.fr__maths__agregation__index.xhtml'
def hold(i,reason,evidence=L):
 assert i not in REVIEWED
 REVIEWED[i]=('HOLD_CONCRET',None,reason,evidence)
def add(i,isbn,reason,evidence):
 assert i not in REVIEWED
 REVIEWED[i]=('AJOUT_366',isbn,reason,evidence)
hold(1138,'Lyon physique sans date; éditions et réimpressions Springer françaises, 3148 autre notice.',L+' ; https://link.springer.com/book/10.1007/2-287-33846-2 ; https://link.springer.com/book/10.1007/978-2-8178-0400-2')
hold(1142,'PDF Lyon attribue Arnaudiès/Fraysse, CSV décalé Bertin; plusieurs éditions, ISBN de 1477 déjà attribué.')
hold(1143,'Même décalage d’auteur CSV; PDF Arnaudiès/Fraysse; ISBN 1476 déjà attribué, édition non précisée.')
hold(1147,'Lyon dit Introduction, ouvrage Avanissian attesté Initiation ISBN9782130474982 déjà 2566; identité de citation non certaine.',L+' ; https://mediatheque.ifs.sn/index.php?id=50366&lvl=notice_display')
add(1149,'9782705658557','Lyon 2010 physique cote 518.07 BAR titre exact Introduction à l’analyse numérique. Éditeur Hermann imprimé 1997 et catalogue Chlef 1977 même ISBN; année non inférée. ENP confirme identifiant malgré erreur d’imprimeur. EISBN9782705674366 distinct, aucun autre ISBN imprimé identifié. Analyse numérique sans Introduction 488/2407 distinct.',L+' ; https://www.editions-hermann.fr/livre/introduction-a-l-analyse-numerique-jacques-baranger ; https://bu.univ-chlef.dz/index.php?dcote=&id=53&lcote=3&location=18&lvl=section_see&main=0&nb_per_page_custom=25&nbr_lignes=2824&nc=1&page=15&plettreaut= ; https://catalogue1.biblio.enp.edu.dz/index.php?id=20123&lvl=notice_display ; https://e.lavoisier.fr/produit/72859/9782705674366/introduction-a-l-analyse-numerique')
hold(1160,'1974 ISBN9782705613716 et 1979 seconde édition 2705613838 déjà 536; titre et cote Lyon n’établissent pas l’édition.',L+' ; https://catalogue.univ-mosta.dz/bc/index.php?id=808&lvl=indexint_see ; https://books.google.com/books/about/Groupes.html?id=1_PuAAAAMAAJ')
hold(1168,'Prentice Hall ancien et éditions Dover, 37 citation générique; date/édition non indiquées.',L+' ; '+H+'061_math_imprints_and_edition.md:27')
hold(1172,'Masson/Dunod, volume Analyse1, plusieurs éditions et Maillot non crédité; 569 a déjà ISBN de 2e.',L+' ; '+H+'061_math_imprints_and_edition.md:27')
hold(1173,'Analyse2 Masson/Dunod, plusieurs éditions, 2991 a ISBN2e; source Lyon ne tranche.',L+' ; '+H+'061_math_imprints_and_edition.md:27')
hold(1174,'Analyse3, 568 déjà ISBN9782225853852, autres sources sans édition.',L+' ; https://catalogue.bnf.fr/ark:/12148/cb361611244')
hold(1175,'Cours de topologie vs Cours d’analyse tome2, plusieurs manifestations; 578/2622/3122 proches, aucune édition Lyon.',L+' ; '+H+'061_math_imprints_and_edition.md:27')
hold(1177,'Ciarlet Masson1982 ISBN9782225688935 déjà581 et Dunod2007 ISBN9782100508082 déjà1643; source non datée.',L+' ; https://maktabati.univ-usto.dz/pmb_mi/index.php?id=921&lvl=coll_see ; https://bucst.univ-temouchent.edu.dz/opac_css/index.php?id=707&lvl=notice_display')
hold(1197,'Plusieurs éditions Gauthier-Villars / facsimilés Gabay; pas d’édition Lyon.',L+' ; https://www.gabay-editeur.com/SERIES/Dieudonne-Elements-dAnalyse')
hold(1198,'Tome IX Gauthier-Villars 1982 ISBN9782040114992 et Gabay facsimilé ISBN9782876472198; Lyon non daté.',L+' ; https://bibliotheque.ensfea.fr/index.php?id=82855&lvl=notice_display ; https://www.gabay-editeur.com/DIEUDONNE-Elements-dAnalyse-t-9-chap-XXIV-Topologie-algebrique-et-topologie')
hold(1202,'Dufetel/Lacroix-Sonrier 2e et 3e 1999 ISBN9782711788958, multiples impressions, source sans coautrice/édition.',L+' ; https://pmb.enstp.edu.dz/opac_css/index.php?id=7897&lvl=author_see ; https://catalogue.bnf.fr/affiner.do?afficheRegroup=false&critereRecherche=&index=SujConstr&motRecherche=Analyse')
hold(1208,'Escofier multiples éditions de Galois, plusieurs notices 393/396/639; aucune date/édition Lyon.',L+' ; '+H+'061_math_imprints_and_edition.md:27')
hold(1226,'Traduction Gantmacher Dunod 1966, sources 673/674 et 2701/2702; aucune nouvelle preuve de manifestation.',L+' ; '+H+'061_math_imprints_and_edition.md:27')
hold(1228,'Goblot Masson vs Ellipses, dernier ISBN déjà2948; source Lyon pas discriminante.',L+' ; '+H+'061_math_imprints_and_edition.md:27')
hold(1256,'Lang tome2 ISBN9782729600020 déjà754; ne pas transférer, autres sources 2768.',L+' ; https://bu.univ-chlef.dz/index.php?id=4146&lvl=serie_see')
hold(1260,'Lelong-Ferrand/Arnaudiès algèbre multiples éditions antérieures et notices 473/2787; Lyon non daté.')
hold(1261,'Lelong-Ferrand/Arnaudiès analyse édition 1977 ISBN déjà3037, autres éditions possibles.')
hold(1295,'Ramis vol1 Masson 1989 ISBN9782225815010 déjà2389; source Lyon sans année/éditeur.')
hold(1296,'Ramis vol2 Masson/Dunod, 2390 autre notice et 305, pas de manifestation exacte.')
hold(1297,'Ramis vol3 Masson et Dunod; 1521 déjà ISBN, 2391/2855/3051 distinctes.')
hold(1298,'Ramis vol4 Masson vs Dunod 1522/2392/2856, pas d’édition; ISBN historique 2020 invalide.')
hold(1299,'Ramis vol5 1981 et 1992 seconde, 2393/2857 voisines; Lyon sans édition.',L+' ; https://www.bm-auxerre.fr/index.php/notices/applications-de-lanalyse-la-geometrie ; https://www.ummto.dz/fgei/opac-fgei/index.php?id=503&lvl=indexint_see&main=')
hold(1312,'Rudin traduction Auliac 1995 Ediscience ISBN9782840741084 et 2006 Dunod ISBN9782100500352 tous deux avant 2010; source non discriminante.',L+' ; https://catalogue.bnf.fr/ark:/12148/cb36152141r ; https://www.decitre.fr/livres/principes-d-analyse-mathematique-9782100500352.html')
hold(1316,'Serre ISBN9782100055159 déjà1528, 914 autre citation 2001; aucun transfert.')
add(1321,'9782100494125','PDF Lyon 2010 cote 512 TAU cite expressément Algèbre (2ème édition) à la ligne suivant Mathématiques Générales; Biskra et Chlef attestent même ISBN physique Dunod 2e, réimpressions possibles. 2300 citation générique sans édition distincte; aucune collision. Année, libellé et éditeur inchangés.',L+' ; https://documentation.univ-biskra.dz/bibsenv/opac_css/index.php?id=4242&lvl=notice_display ; https://bu.univ-chlef.dz/index.php?id=7488&lvl=author_see ; https://www.mollat.com/livres/1415325/patrice-tauvel-algebre-agregation-licence-3e-annee-master-cours')
hold(2782,'Leichtnam/Schauer Algèbre et géométrie, source Rennes 2007 sans édition; volume correspondant ISBN possible déjà dans 772–775; ne pas transférer.',R+' ; https://catalogue.bnf.fr/ark:/12148/cb37700087f')
hold(2783,'Leichtnam/Schauer Analyse1, source Rennes 2007 sans édition, ISBN possible déjà dans 772–775; ne pas transférer.',R+' ; https://catalogue.bnf.fr/ark:/12148/cb37700087f')
hold(2803,'Rennes liste trois manuels Matlab (versions5,6 et Statistics toolbox) sans édition ni ISBN; manuel propriétaire, pas de manifestation précise.',R)
def doc(i,reason,line,section=70):
 filename='070_linked_documents.md' if section==70 else '071_remaining_linked_documents.md'
 if section==70: filename='070_linked_documents.md'
 hold(i,reason,P+' ; '+H+filename+':'+str(line))
doc(2095,'Audin De l’analyse complexe PDF académique 2007; pas d’ISBN commercial.',20)
doc(2099,'Bokanowski Introduction au traitement du signal PDF académique 2005, citation abrégée, pas de manifestation commerciale.',24)
doc(2103,'Mourrain/Rouillier/Roy Bernstein’s basis and real root isolation version20 oct2004, manuscrit académique; ancien lien HTTP404.',28)
for i,reason,line in [
 (2105,'Coste 18 démos Hamilton-Cayley juin2002 document de préparation.',30),
 (2107,'Cloitre Chemins arithmétique 25 juin2007 PDF académique.',32),
 (2108,'Didry/Gaillard Chinoiseries 5 janvier2006 PDF.',33),
 (2110,'Coste Construction foyers ellipse 27 juin2007 PDF académique.',35),
 (2112,'Rudin PNAS 1957 43 pp339–340 DOI10.1073/pnas.43.4.339 article.',37),
 (2113,'Randriam Brique CQFD 10 décembre2004 document.',38),
 (2114,'Poss cours PDF version1.0 juin2003.',39),
 (2115,'Ferrand Dunford Univ Rennes1 révisé février2003, deux citations.',40),
 (2121,'Sierpinski Fundamenta Mathematicae 1920 pp116–122 DOI10.4064/fm-1-1-116-122 article.',44),
 (2124,'Errata Gourdon anonyme 13 juin2008.',47)]:doc(i,reason,line)
for i,reason,line in [
 (2129,'Demailly cours exponentielle version14 février2007.',15),
 (2130,'Bekhtaoui M1 TER UPMC 7 juillet2006.',16),
 (2131,'Sierpinski Fundamenta Math1920 pp125–128 DOI10.4064/fm-1-1-125-128 article.',17),
 (2132,'Perrin APMEP article n431 pp758–784 online vs print pagination.',18),
 (2134,'Etyngier tutorial projet juin2003 version1.0.',20),
 (2135,'Coste isométries affines 23 septembre2007 PDF académique.',21),
 (2138,'Bony Choquet Lebeau Comptes rendus Acad sciences Paris 332 série I pp85–90 2001 article.',24),
 (2140,'Sage Inversions 7 octobre2005 document.',26),
 (2142,'Downes AMS Short Math Guide LaTeX v1.09 22 mars2002; pas ISBN, autre révision Beeton exclue.',29),
 (2144,'Peyré Liste leçons analyse 5 octobre2002.',31)]:doc(i,reason,line,71)
