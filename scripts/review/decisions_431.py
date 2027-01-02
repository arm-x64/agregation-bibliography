import csv
from pathlib import Path
C=[]
def add(i,f,v,e,r):C.append(dict(book_id=i,field=f,status='AJOUT_431',value=v,evidence=e,reason=r))
add(1628,'edition_label','4e édition revue et corrigée','https://cassini.fr/94-petit-guide-de-calcul-differentiel-4e-ed.html ; https://math.univ-cotedazur.fr/u/frou/PGCD.html ; https://www.decitre.fr/livres/petit-guide-de-calcul-differentiel-a-l-usage-de-la-licence-et-de-l-agregation-9782842251864.html','Sole original Coindesmaths row42 explicitly Rouvière Cassini2015. Publisher 2015 fourth revised and corrected, author chronology same fourth announces 2014, retail 2015 same ISBN9782842251864 and title. Different release dates do not distinguish ordinal. No ISBN transfer from1104 or change to date.')
add(2212,'edition_label','4th edition','data/review/metadata/072_original_reference_keys.md ; https://api.pageplace.de/preview/DT0400.9781040226841_A49402003/preview-9781040226841_A49402003.pdf#page=5 ; https://www.routledge.com/rsc/downloads/Mathematics_Textbook_Catalogue_-_Spring_2024_Reduced.pdf#page=12 ; https://find.uoc.ac.in/Record/113077/Details ; https://www.cambridge.org/core/books/abs/all-the-math-you-missed/bibliography/2E8F35CA125B47E032F09739A649874D','Original Le Barbenchon full bibliography key ST15 exact authors abbreviated Algebraic Number Theory, Chapman & Hall2015 (audit072). Publisher copyright history expressly fourth edition2015; institutional exact complete title with Fermat subtitle and fourth, contemporary academic bibliography corroborates. Third 2002 AK Peters, fifth later2025. Ordinal across formats, no support/ISBN/date change.')
add(2354,'edition_label','1re édition','https://catalogue.univ-mosta.dz/fst/index.php?id=5066&lvl=notice_display ; https://publimath.fr/m1u09009/ ; https://www.apmep.fr/Mathematiques-L3-analyse ; data/review/metadata/024_l3_rosters_and_author_conflicts.md','Sole raw Laura Gay row100 explicitly full distinctive L3 Analyse title cours complet avec 600 tests et exercices corrigés, Marco, exact 2009 bibliographic witnesses and roster from prior review. Mostaganem exact ISBN9782744073502 and 932 pages explicitly first edition26 June2009, no later revised version same distinctive title found. Preserve separate ISBN1096, no assignment.')
add(1318,'edition_label','English translation from German','https://link.springer.com/book/10.1007/978-1-4757-5592-3 ; https://unina2.on-line.it/sebina/repository/catalogazione/documenti/Stoer%2C%20Bulirsch%20-%20Introduction%20to%20numerical%20analysis.pdf#page=2 ; https://link.springer.com/book/10.1007/978-1-4757-2272-7 ; https://lib.huflit.edu.vn/en/tai-lieu/13823 ; https://ci.nii.ac.jp/ncid/BA5962809X?l=en ; https://link.springer.com/book/10.1007/978-0-387-21738-3','Original Lyon181 and Scribd83 explicitly Stoer/Bulirsch Introduction to Numerical Analysis English title; first copyright, second institutional and third CiNii title leaf explicitly translation from German original across editions. No ordinal, year or ISBN inferred.')
H=[
 (2229,'https://link.springer.com/book/10.1007/978-3-662-49768-5 ; https://www.idpoisson.fr/malrieu/publications/','Springer2016 first across print/digital established but merged generic references may indicate later HAL version; retain without choosing a specific version.'),
 (1608,'data/review/metadata/042_modern_isbn.md','2013 explicit date of citation; earlier 2007 Algebra1 and later printings. No exact ordinal established for 2013.'),
 (1609,'data/review/metadata/042_modern_isbn.md','2013 explicit date, 2009 Algèbre2 and later reprints, ordinal unverified.'),
 (1611,'data/review/metadata/042_modern_isbn.md','2013 explicit date, earlier Analyse1 2007 and later editions no exact discriminator.'),
 (1612,'data/review/metadata/042_modern_isbn.md','2013 cited but 2012 first under other ISBN, no exact same ordinary printing documented in this pass.'),
 (114,'https://catalogue.univ-mosta.dz/fst/index.php?id=5066&lvl=notice_display','Generic title not full 600 tests as in 2354; no exact ordinal transfer.'),
 (796,'https://catalogue.univ-mosta.dz/fst/index.php?id=5066&lvl=notice_display','Physical source generic title, protected date does not alone identify edition.'),
 (1775,'https://algo.inria.fr/flajolet/Publications/FlSe03.pdf#page=1','First edition references in author archives concern preliminary lecture fascicles 2003/04, not exact 2009 book.'),
 (2225,'https://cuhk-shenzhen.libguides.com/c.php?g=919529','1991 exact print title; first ordinal only retail listings; institutional no ordinal.'),
 (2226,'https://www.abebooks.com/book-search/title/algorithmic-society/','Retail ordinal only, Cambridge author preliminary course notes not publication ordinal.'),
 (1897,'https://publimath.fr/','No explicit edition statement found exact title Boualem/Brouzet; not inferred.'),
]
with Path('data/review/date-edition-decisions-431.csv').open('w',newline='') as f:
 w=csv.DictWriter(f,fieldnames=C[0].keys(),lineterminator='\n');w.writeheader();w.writerows(C)
with Path('data/review/date-edition-review-431.tsv').open('w',newline='') as f:
 w=csv.writer(f,delimiter='\t',lineterminator='\n');w.writerow(['book_id','decision','evidence','reason'])
 for r in C:w.writerow([r['book_id'],r['status'],r['evidence'],r['reason']])
 for i,e,r in H:w.writerow([i,'HOLD',e,r])
