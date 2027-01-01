#!/usr/bin/env python3
import json,re,hashlib,collections,csv
from pathlib import Path
raw=Path('../catalogue373-reviewed.json').read_bytes();assert hashlib.sha256(raw).hexdigest()=='6b7ff6efaf859097bb43dffa4aecdd87395bb2085676e759530404e939029092';d=json.loads(raw);assert d['version']==373
b={x['book_id']:x for x in d['books']};assert sum(not x['isbn'] for x in b.values())==1558
stem=lambda x: ('978'+x[:9]) if len(x)==10 else x[:12] if len(x)==13 else None
occupied=collections.defaultdict(list)
for i,r in b.items():
 if r['isbn']:occupied[stem(re.sub(r'[^0-9X]','',str(r['isbn']).upper()))].append(i)
for i,isbn in [(200,'9782841800100'),(216,'9782225846151'),(766,'9782130375609'),(1210,'9782705614300'),(2257,'9782100014705'),(2282,'9782748349658'),(2324,'9782701121284'),(209,'9780805380088'),(1222,'9782705614393')]:
 assert not b[i]['isbn']
 print(i,isbn,'equivalent:',occupied[stem(isbn)],'publisher:',b[i]['publisher'])
 print('Related title/authors:',[(j,x['title'],x['isbn']) for j,x in b.items() if j!=i and x['authors']==b[i]['authors'] and x['title'].casefold()==b[i]['title'].casefold()])
