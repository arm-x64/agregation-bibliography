import csv,json,re,sys,collections,unicodedata
from pathlib import Path
root=Path('../bib-375')
c=json.loads(Path('../catalogue375-root.json').read_text())
bm={b['book_id']:b for b in c['books']}
known={int(r['book_id']) for r in csv.DictReader((root/'logs/metadata/375_candidate_occurrences.tsv').open(),delimiter='\t')}
h=[r for r in csv.DictReader((root/'data/review/isbn-queue-375.csv').open()) if r['status']=='HOLD_CONCRET' and int(r['book_id']) not in known]
print('Without valid candidate from A5',len(h))
print('language',collections.Counter(bm[int(r['book_id'])]['language'] for r in h))
# Inclusive heuristic rather than language certainty: match common foreign title words or foreign-language metadata.
pat=r'\b(the|and|with|for|from|of|to|on|in|an|applied|introduction to|lectures|functions|algebra|geometry|mathematics|numbers|number theory|analysis|topology|probability|theory|systems|algorithms|equations|statistical|statistics|differential|analytic|methods|linear|abstract|problems|elements|principles|combinatorics|calculus|complex|functional|numerical|integral|graphs|graph|discrete|grundlagen|einführung|mathematik|algebraische|elementare|theorie der|und|zur|über|della|delle|teoria|geometria|analisi|matematica|metodi|teoría|análisis|matemática|geometría|de la teoría)\b'
f=[]
for r in h:
 b=bm[int(r['book_id'])]
 title=r['title']
 # Exclude unambiguously French titles containing basic function words, unless explicitly non-French.
 lang=(b['language'] or '').lower()
 foreign_lang=lang in {'english','eng','en','anglais','deutsch','ger','deu','de','allemand','italian','ita','it','spanish','spa','es','russian','rus','ru'}
 fr=bool(re.search(r'\b(des|aux|du|les|une|pour|cours|exercices|théorie|géométrie|algèbre|éléments|fonctions|équations|analyse|mathématiques|probabilités|calcul|topologie|intégration|démonstration|problèmes|d’|l’|d\'|l\')\b',title,re.I))
 foreign=foreign_lang or (bool(re.search(pat,title,re.I)) and not fr)
 if foreign: f.append((r,b))
print('Foreign-screen candidates',len(f))
for r,b in f:
 print(' | '.join(str(x or '') for x in (r['book_id'],r['title'],r['authors'],r['publisher'],r['publication_year'],r['edition_label'],b['language'],r['duplicate_candidates'],r['reason'],r['evidence'])))
