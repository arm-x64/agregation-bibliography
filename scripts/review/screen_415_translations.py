import csv,re
from pathlib import Path
terms='Arnold|Artin|Birkhoff|Bourbaki|Cartan|Courant|Dacunha|Dantzer|Gantmacher|Gindikin|Halmos|Hamming|Katznelson|Knuth|Kolmogorov|Kostrikin|Lang|Lax|Lehmann|Mac Lane|Makarov|Moser|Munkres|Neveu|Niven|Pólya|Polya|Prasolov|Rao|Riesz|Rombaldi|Ross|Rudin|Saks|Schwartz|Serre|Smirnov|Szegő|Sz.-Nagy|Turing|Vinberg|Wilf|Zygmund|Hirsch|Lacombe|Engel|Chabat|Faddeev|Sussman|Abelson|Wilhelm|Maurer|Quarteroni|Sacco|Saleri|Aigner|Ziegler|Courant|Hilbert|Lagrange|Tao|Papoulis|Spivak|Brezis|Brézis|Hodge|Pedoe|Khinchin|Khintchine|Feller'
fr='algèbre|analyse|probabilit|géométri|mathémati|élément|théorie|calcul|équation|intégration|exercice|fonction|introduction aux|nombres|raisonnement|algorithmi|cours'
for r in csv.DictReader(Path('data/review/date-edition-queue-414.csv').open()):
 if r['field']=='edition_label' and r['status']=='A_REVOIR' and not r['isbn'] and re.search(terms,r['authors'],re.I) and re.search(fr,r['title'],re.I):print(r['book_id'],r['title'],r['authors'],r['publisher'],r['isbn_hold_reason'],r['citations'],sep=' | ')
