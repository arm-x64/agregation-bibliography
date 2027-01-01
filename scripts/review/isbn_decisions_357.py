"""Checkpoint 357: final 39 priority5 initial review references."""
REVIEWED={}
Q='data/review/isbn-queue-356.csv'
C='data/original/pdf/web.archive.org__web__20221024215927__https__minerve.bretagne.ens-cachan.fr__images__Biblioagreg.pdf'
A='data/original/html/www.agregorio.net__biblio.php.html'
S='data/csv/www.scribd.com__document__916078441__Bibliographie-Pour-l-Agregation.csv'
H='data/review/metadata/076_scribd_print_imprints.md'
def hold(i,reason,evidence=Q):
 assert i not in REVIEWED
 REVIEWED[i]=('HOLD_CONCRET',None,reason,evidence)
def add(i,isbn,reason,evidence):
 assert i not in REVIEWED
 REVIEWED[i]=('AJOUT_357',isbn,reason,evidence)
hold(2940,'Rudin éditions 1974/1987, multiples supports, 894 et 2872 apparentés ; original Cachan et Scribd non discriminants.',C+' ; '+S+' ; docs/345_metadata.md')
add(2948,'9782729825676','Original Cachan distingue expressément Masson et Ellipses et commente les deux éditions différentes ; seule manifestation Ellipses entièrement refondue, 2005, identifiant éditeur et exemplaires USTO/Temouchent, aucun concurrent trouvé. 2274 explicitement Masson et 1228 sans éditeur restent distincts.',C+' ; https://www.editions-ellipses.fr/fr/accueil/4803-algebre-lineaire-9782729825676.html ; https://maktabati.univ-usto.dz/pmb_mi/index.php?id=3624&lvl=notice_display ; https://bucst.univ-temouchent.edu.dz/opac_css/index.php?id=652&lvl=notice_display')
hold(2955,'Invitation formes quadratiques ISBN 9782916352190 déjà 1040 ; 155 autre citation.',C+' ; '+Q)
hold(2959,'Calais Extensions de corps titre abrégé, 264 théorème de Galois apparenté et 1167 PUF distinct ; manifestation non déterminée.',C+' ; '+Q)
hold(2962,'Roman Field Theory plusieurs éditions et supports Springer, 879 apparenté.',C+' ; docs/350_metadata.md')
hold(2964,'Queffélec/Queffélec Analyse complexe et applications plusieurs tirages, 1019 ISBN10 2916352597 déjà affecté, 296/3049 apparentés.',C+' ; '+Q)
hold(2988,'Chabanol/Ruch ISBN 9782340013063 déjà 564, 333/973 autres citations.',C+' ; '+Q)
hold(2989,'Hauchecorne mots et maths 2003 original et 2014 poche 9782729884437, tous deux antérieurs archive 2022 ; 2025 2e ultérieure. Aucun format exact.',C+' ; https://publimath.fr/avm14002/ ; https://maktabati.univ-usto.dz/pmb_centrale/index.php?id=923&lvl=author_see ; https://www.editions-ellipses.fr/fr/accueil/15698-les-mots-et-les-maths-dictionnaire-historique-et-etymologique-du-vocabulaire-mathematique-2e-edition-9782340099456.html')
hold(2990,'Hauchecorne/Suratteau plusieurs éditions 1996/2008/2019, tous plausibles archive 2022, identifiants distincts.',C+' ; https://catalogue1.biblio.enp.edu.dz/index.php?id=3234&lvl=notice_display ; https://www.editions-ellipses.fr/fr/accueil/5250-15576-des-mathematiciens-de-a-a-z-3e-edition-entierement-refondue-9782729841645.html ; https://www.editions-ellipses.fr/fr/accueil/5333-des-mathematiciens-de-a-a-z-9782340030565.html')
for i in range(3071,3078):hold(i,'HTML original agregorio ne donne que groupe «les 7 tomes» Oraux X-ENS ; numérotation CSV synthétique, anciennes séries 3 algèbre + 4 analyse vs nouvelle 1–8 non concordantes. Aucun ISBN individuel.',A+' ; docs/337_subjects.md ; https://cassini.fr/img/compagnons/PLAN-FGN.pdf')
hold(3083,'Monier Géométrie MPSI, 3e 2003 vs 4e 2006, 2287 autre citation ; aucun ordinal dans original.',A+' ; docs/356_metadata.md')
hold(3084,'Monier Algèbre et géométrie MP plusieurs éditions/titres et filières, 2005/2831 apparentés ; original sans ordinal.',A+' ; '+Q)
hold(3086,'Deschamps/Warusfel tout-en-un 1re année sans filière ou édition, nombreuses références MPSI-PCSI/L1 distinctes.',A+' ; '+Q)
hold(3087,'Deschamps/Warusfel 2e année MP sans édition, 1195/411 apparentées, 1698 7e 2025 ISBN renseigné ; ne pas transférer.',A+' ; '+Q)
hold(3133,'Rudin Functional Analysis 1973/1991 et plusieurs supports, 893/2873 apparentés.',S+' ; '+H)
hold(3140,'Remmert titre court, Classical Topics ISBN 9780387982212 déjà 1062, 398 apparenté.',S+' ; '+H)
hold(3144,'Hubbard/West deux parties distinctes Springer, original sans partie ; aucun ISBN univoque.',S+' ; https://link.springer.com/book/10.1007/978-1-4612-0937-9 ; https://link.springer.com/book/10.1007/978-1-4612-4192-8')
hold(3145,'Holmgren premières et secondes éditions Springer, papier/numérique distincts.',S+' ; https://link.springer.com/book/10.1007/978-1-4684-0222-3 ; https://link.springer.com/book/10.1007/978-1-4419-8732-7')
hold(3152,'Perrin-Riou 9782842250218 déjà notice 1059, aucun transfert.',S+' ; https://cassini.fr/27-algebre-arithmetique-et-maple.html ; '+Q)
hold(3171,'Schwartz Hermann Méthodes mathématiques 1965 pré-ISBN vs 1983 reprint 9782705652135, 911 autre citation, source sans édition.',S+' ; '+H+' ; docs/345_metadata.md')
hold(3172,'Murray Mathematical Biology volume unique ancien vs division ultérieure, formats distincts.',S+' ; https://link.springer.com/book/10.1007/978-3-662-08539-4 ; https://link.springer.com/book/10.1007/978-3-662-08542-4')
hold(3173,'Braun plusieurs éditions Springer et formats, aucune édition citée.',S+' ; https://link.springer.com/book/10.1007/978-1-4757-4969-4 ; https://link.springer.com/book/10.1007/978-1-4612-4360-1')
hold(3176,'Billingsley Convergence of Probability Measures première et seconde édition, supports distincts.',S+' ; https://www.wiley.com/en-us/convergence-of-probability-measures-2nd-edition-p-9780471197454')
hold(3178,'Grimmett/Welsh plusieurs éditions, 707 ISBN 9780198532644 déjà et 2723 apparentée ; source crédits David plutôt que Dominic.',S+' ; https://www.statslab.cam.ac.uk/~grg1000/books/probint.html ; '+Q)
hold(3181,'Ouvrard tome2 plusieurs éditions 1057/992/1456 ; original sans ordinal.',S+' ; https://cassini.fr/25-probabilites-ii-maitrise-agregation.html')
add(3182,'9782710803515','Saporta titre exact, seul livre 1978 Technip dans CV auteur (autres ouvrages distincts), trois catalogues physiques concordent dont Batna et CiNii ISBN10, aucune autre édition/format commercial trouvé. Source Scribd sans support, seul papier documenté, ne pas déduire année/édition.',S+' ; https://cedric.cnam.fr/~saporta/CVpubli-comm2008English.pdf#page=3 ; https://pmb.univ-batna2.dz/opac_css/index.php?id=2461&lvl=notice_display ; https://lib.lagh-univ.dz/pmb/opac_css/index.php?id=8289&lvl=author_see ; https://ci.nii.ac.jp/ncid/BA30968063 ; https://www.bibliotheque.nat.tn/BNTK/doc/SYRACUSE/627095 ; https://catalogue.bnf.fr/rechercher.do?index=AUT3&numNotice=11923684&typeNotice=p')
add(3187,'9780534030650','Durrett titre exact, auteur identifie le livre Wadsworth 1984 et conseille la bibliothèque pour cet ancien ouvrage, CIRM ISBN exact indexé, KAIST exemplaire ISBN10. Recherche concurrente négative, aucune autre notice plausible ; seul papier documenté, pas de copie individuelle prétendue.',S+' ; https://sites.math.duke.edu/~rtd/ ; https://sites.math.duke.edu/~rtd/books.html ; https://bibli.cirm-math.fr/Record.htm?idlist=5&record=19293066124910112489 ; https://library.kaist.ac.kr/search/ctlgSearch/posesn/view.do?bibctrlno=7905&ty=B')
for i in (3189,3190):hold(i,'Feller Wiley volume explicite mais multiples éditions, formats, 648/649/2681/2682 autres citations.',S+' ; '+H)
hold(3192,'Rubinstein solo 1981 original bien distinct des coauteurs ultérieurs, mais Wiley imprimé/numérique distincts.',S+' ; https://onlinelibrary.wiley.com/doi/book/10.1002/9780470316511 ; https://uat.store.wiley.com/en-us/simulation-and-the-monte-carlo-method-p-9780470317228')
hold(3193,'Van der Vaart Cambridge plusieurs formats, source sans support.',S+' ; https://www.cambridge.org/core/books/asymptotic-statistics/A3C7DAD3F7E66A1FA60E9C8FE132EE1D')
hold(3195,'Cover/Thomas Wiley 1re/2e éditions, imprimés et numériques distincts.',S+' ; https://onlinelibrary.wiley.com/doi/book/10.1002/0471200611 ; https://www.wiley.com/en-us/Elements%2Bof%2BInformation%2BTheory-p-9780471241959')
hold(3196,'Lamberton/Lapeyre Ellipses plusieurs éditions 9782729847821/9782729871987, source sans ordinal.',S+' ; https://www.editions-ellipses.fr/fr/accueil/6018-introduction-au-calcul-stochastique-applique-a-la-finance-9782729847821.html ; https://www.editions-ellipses.fr/fr/accueil/6017-introduction-au-calcul-stochastique-applique-a-la-finance-nouvelle-edition-9782729871987.html')
