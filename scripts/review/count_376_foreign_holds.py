from pathlib import Path
import collections,re
rows=[]
for l in Path('logs/metadata/376_foreign_screen.txt').read_text().splitlines()[3:]:
 i,*rest=l.split(' | ')
 reason=rest[-2]
 # Hierarchy categorises explicit motifs, not inferred factual claims.
 if re.search(r'déjà|pas de transfert|pas de copie|aucun transfert|aucun doublon|no duplicate|autres? \d{3,4}|autre notice',reason,re.I):
  cat='linked or equivalent notice / collision concern'
 elif re.search(r'article|arXiv|manuscrit|notes de cours|cours académique|non livre|guide.*pas ISBN|manuel propriétaire|manuels propriétaires',reason,re.I):
  cat='article / course / non-commercial document'
 elif re.search(r'pré-ISBN|antérieure? à ISBN|antérieur à ISBN',reason,re.I):
  cat='pre-ISBN / historical manifestation'
 elif re.search(r'plusieurs|multiples|variantes|concurrent|réimpression|réédition|révisions|support|reliure|\bvs\b|édition[s]? distincte|édition[s]? différentes|formats|tirages|format|seconde|première|autre édition',reason,re.I):
  cat='multiple or undiscriminated manifestations'
 else: cat='identity / title / bibliographic insufficiency'
 rows.append((i,cat,reason))
print('category counts',collections.Counter(x[1] for x in rows))
for x in rows:print('\t'.join(x))
