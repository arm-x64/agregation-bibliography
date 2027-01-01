"""369: exact source-linked documents and conservative manifestation decisions."""
REVIEWED={}
N='data/original/pdf/github.com__Naereen__Bibliographie-agregation-maths-option-info__blob__main__references.pdf'
I='https://github.com/Naereen/Bibliographie-agregation-maths-option-info/blob/main/info.html'
P='data/original/html/nicolas.patrois.free.fr__maths__agregation__index.xhtml'
H='data/review/metadata/'
D='http://perso.crans.org/besson/agreg/b/'
def hold(i,reason,evidence=N):
 assert i not in REVIEWED
 REVIEWED[i]=('HOLD_CONCRET',None,reason,evidence)
def add(i,isbn,reason,evidence):
 assert i not in REVIEWED
 REVIEWED[i]=('AJOUT_369',isbn,reason,evidence)
hold(1743,'Naereen p2 Algèbre3 lien PDF précis, pas d’ISBN numérique exact et multiples éditions imprimées.',N+' ; '+D+'chambert-loir_fermigier_algebre3.pdf')
hold(1746,'Naereen p3 lien PDF Gélinas/Lambert, aucune manifestation ISBN numérique attestée.',N+' ; '+D+'gelinas_lambert.pdf')
for i,name in [(1748,'analyse2'),(1749,'analyse3'),(1750,'analyse4'),(1751,'algebre1'),(1752,'algebre2'),(1753,'algebre3')]:
 hold(i,'Naereen p3 lien DjVu FGN, éditions imprimées distinctes et plusieurs notices correspondantes; aucun ISBN du fichier numérique exact vérifié.',N+' ; '+D+'fgn_'+name+'.djvu')
hold(1767,'Naereen titre Analyse linéaire plutôt qu’Analyse numérique de Filbet; éditions et supports multiples, 1215/651/981, aucun ISBN exact.')
hold(1769,'Naereen p5 lien PDF Viot, aucun ISBN de manifestation numérique exacte.',N+' ; '+D+'viot.pdf')
hold(1780,'Naereen p6 lien PDF Risler/Boyer, 1064 ISBN9782100494989 déjà attribué; pas d’ISBN numérique identifié.',N+' ; '+D+'risler_boyer.pdf')
hold(1781,'Naereen p6 lien PDF Serre matrices; titre abrégé/différent, 1528 ISBN imprimé déjà; aucun ISBN numérique exact.',N+' ; '+D+'serre_matrices.pdf')
hold(1796,'Naereen p7 lien DjVu Sidler, 1069 ISBN imprimé9782100052349 déjà, aucun ISBN exact du fichier.',N+' ; '+D+'sidler.djvu')
hold(1799,'Naereen p7 lien PDF Berger tome1, série originale et réédition, 2409 déjà ISBN; numérique exact non établi.',N+' ; '+D+'berger1.pdf')
hold(1800,'Naereen p7 lien PDF Berger tome2, 1129/509 ISBN imprimés distincts; numérique exact non établi.',N+' ; '+D+'berger2.pdf')
hold(1801,'Naereen p8 lien PDF Jolivet/Labbas, aucune manifestation ISBN numérique identifiée.',N+' ; '+D+'jolivet_labbas.pdf')
hold(1802,'Naereen p8 lien PDF Auliac/Delcourt/Goblot, aucune manifestation ISBN numérique identifiée.',N+' ; '+D+'auliac_delcourt_goblot.pdf')
hold(1806,'Ruaud/Warusfel Algèbre3, 2870 ISBN9782225847561 déjà attribué et 891 distinct; pas d’édition exacte du lien Koha ancien.')
hold(1811,'Chabert titre français plusieurs éditions imprimées et numériques Belin, crédits complets non établis; Koha ancien 1593 pas de notice accessible.',N+' ; '+I+'#L1782')
hold(1815,'Stern BnF 1990 McGraw-Hill ISBN2704212287, autre Ediscience ISBN9782840740650 mêmes titre/auteur, source ne tranche.',N+' ; https://catalogue.bnf.fr/ark:/12148/cb352798127 ; https://maktabati.univ-usto.dz/pmb_centrale/index.php?id=735&lvl=coll_see')
hold(1821,'Aho/Hopcroft/Ullman Naereen p11 lien PDF et mention imprimé disponible malle, aucun ISBN de manifestation exacte ni support unique.',N+' ; '+D+'aho_hopcroft_ullman.pdf ; '+I+'#L1417')
hold(1822,'Baynat 146 énoncés titre exact 2e 2007 ISBN9782100511853, co-auteurs Chrétienne/Hanen non crédités, ancien Koha18077 inaccessible; 1e/2e et format non déterminés.',N+' ; '+I+'#L1425 ; https://pmb.univ-batna2.dz/opac_css/index.php?id=292&lvl=notice_display')
add(1823,'9782311003505','Naereen PDF p11 et info.html lien Koha ENS Rennes17964 titre/auteur exact, source catalogue physique. BnF SRU ISBN retourne une seule notice imprimée exacte Vuibert2012, Sudoc ISBN2PPN retourne PPN167625802; libraire 2013 même ISBN (date non modifiée). Sétif index atteste titre imprimé mais notice directe indisponible. Recherche variants ouvrage/ebook aucun ISBN concurrent trouvé. Aucun équivalent ni autre notice concurrente; année/édition/éditeur inchangés.',N+' ; '+I+'#L1432 ; https://catalogue.bnf.fr/ark:/12148/cb43529641k ; https://www.sudoc.fr/services/isbn2ppn/9782311003505 ; https://www.sudoc.fr/167625802 ; https://www.chasse-aux-livres.fr/prix/231100350X/l-epreuve-ecrite-d-algorithmique-x-ens-espci-gonzague-de-monicault-9782311003505')
hold(1828,'Jaume titre exact ISBN imprimé9782340014800 déjà734; Koha18960 ne prouve pas une autre manifestation, pas de transfert.',N+' ; '+I+'#L1468')
hold(1831,'Gondran/Minoux titre renvoie à ouvrage ancien, contrairement à un autre titre récent en 2015 dans source; plusieurs éditions, pas de manifestation établie.')
hold(1837,'CartonPerrin clé de référence, rôle Perrin/éditions Vuibert-De Boeck non fixé, 188 autre notice.',N+' ; '+H+'068_cs_imprints_editions.md:31')
hold(1845,'Dehornoy 1993 deux ISBN imprimés 9782287004162/9783540568995 et possible numérique; titre générique et autre 2647.',N+' ; https://bibli.cirm-math.fr/listRecord.htm?list=link&xRecord=19226008157910442809 ; https://www.chasse-aux-livres.fr/prix/3540568999/complexite-et-decidabilite-patrick-dehornoy-9783540568995')
hold(1863,'Hainaut Bases de données éditions multiples, ancien Koha18078 non identifié.',N+' ; '+I+'#L1765')
hold(1864,'Meier 2e Springer imprimé9782287252051 et eISBN9782287310904, édition et manifestation anciennes Koha16685 non vérifiées.',N+' ; '+I+'#L1770 ; https://link.springer.com/book/10.1007/2-287-31090-8 ; https://bu.univ-chlef.dz/index.php?id=421&lvl=coll_see')
add(1866,'9782866311889','Naereen PDF p17 et info.html lien catalogue ENS Rennes14813 titre exact et Dowek. BnF SRU titre+auteur une seule notice imprimée 2011 CRDP ISBN9782866311889, INRIA bibliographie même ISBN et direction Dowek, WorldCat notice physique et ENSFEA confirment. Les chapitres distribués librement par éditeur n’établissent aucun autre ISBN numérique. Pas d’équivalent ni concurrent exact, crédit existant conservé sans présumer rôle auteur exclusif.',N+' ; '+I+'#L1787 ; https://catalogue.bnf.fr/ark:/12148/cb42507842f ; https://wiki.inria.fr/sciencinfolycee/Une_introduction_%C3%A0_la_science_informatique_pour_les_enseignants_de_la_discipline_en_lyc%C3%A9e ; https://search.worldcat.org/fr/title/800516895 ; https://bibliotheque.ensfea.fr/index.php?id=55964&lvl=author_see')
hold(1886,'Skandalis cours agrégation interne générique dans document Paris-Saclay, aucun titre/édition exact.', 'data/original/pdf/imo.universite-paris-saclay.fr__damien.thomine__fr__archives__Enseignement2223__AgregationInterne__InformationsRentree.pdf')
hold(2088,'Blog 2018 cite Ketrane/Elineau en recommandation préparatoire, aucun titre exact individualisé.', 'data/original/html/megamathsblog.blogspot.com__2018__05__ils-ont-reussi-lagregation-interne-2018.html')
hold(2089,'Blog 2018 cite ouvrages Madère pluriels; plusieurs titres et ISBN déjà attribués, aucun titre unique.', 'data/original/html/megamathsblog.blogspot.com__2018__05__ils-ont-reussi-lagregation-interne-2018.html')
def doc(i,reason,line,section=70):
 filename='070_linked_documents.md' if section==70 else '071_remaining_linked_documents.md'
 hold(i,reason,P+' ; '+H+filename+':'+str(line))
doc(2093,'Cougnard cours master algèbre 2004–05, PDF académique.',18)
doc(2096,'Droniou feuille exercices agrégation Montpellier II 2005–06.',21)
for i,reason,line in [
 (2100,'MATH3001 Berhuy notes de cours.',25),(2101,'Conze notes agrégation Rennes1.',26),(2102,'Berlekamp document anonyme deux pages.',27),(2106,'Ceva/Menelaüs texte anonyme.',31),
 (2122,'Debarre notes académiques.',45),(2123,'Chapitre III non identifié.',46),(2125,'Debarre/Laszlo collection de questions.',48),(2126,'Exercices sans signature.',49),(2127,'Droniou feuille exercice Montpellier II 2005–06.',50),(2128,'Preuve primitive anonyme une page.',51)]:
 doc(i,reason,line)
for i,reason,line in [
 (2117,'Mann PostScript original, audit confirme titre et absence ISBN/date.',7),(2139,'Notes Scilab v0.9999 alpha.',25),(2148,'Hoareau titre et auteur document numérique lié.',37),(2149,'Merel cours préparatoire doctorat 2003–04.',38),(2150,'Tatar document numérique lié sans date.',39),(2154,'Brochier mémoire stage M2 2006–07.',43),(2155,'Debarre notes de cours.',44),(2164,'Droniou feuille exercice 2005–06.',53),(2166,'Perrin notes de conférence.',55)]:doc(i,reason,line,71)
hold(2173,'Thiéry bibliographie cite cours MPRI 2-22 Chyzak/Giusti/Ollivier/Salvy/Schost, ressource HAL académique, pas ISBN commercial.', 'https://nthiery.github.io/agregation/ ; https://hal.archives-ouvertes.fr/AECF/')
