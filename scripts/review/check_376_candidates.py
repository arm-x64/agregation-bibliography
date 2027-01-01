import csv,json,hashlib,re,collections
from pathlib import Path
raw=Path('../catalogue375-root.json').read_bytes();assert hashlib.sha256(raw).hexdigest()=='986111f4553f8150ad1903817054d28eacdd15b8966f0a4111c341e98af44f55'
books={b['book_id']:b for b in json.loads(raw)['books']}
def stem(s):
 s=re.sub('[^0-9X]','',str(s).upper())
 return '978'+s[:9] if len(s)==10 else s[:12] if len(s)==13 else None
occ=collections.defaultdict(list)
for i,b in books.items():
 if b['isbn']:occ[stem(b['isbn'])].append(i)
for i,n in [(263,'9781523266319'),(1438,'9782916352053'),(1870,'9782746516663')]:
 b=books[i];assert not b['isbn'] and not occ[stem(n)]
 author=b['authors'].split(';')[0].split()[-1].casefold()
 related=[(j,x['title'],x['isbn']) for j,x in books.items() if j!=i and x['authors'] and re.search(r'\b'+re.escape(author)+r'\b',x['authors'].casefold())]
 print(i,n,'title',b['title'],'publisher',b['publisher'],'collision',occ[stem(n)],'same author',related)
