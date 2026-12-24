"""Generate candidates only, using normalized exact title and author surname in the official bibliography."""
import json,re,sys,unicodedata,pathlib
def norm(s):
    return ''.join(c for c in unicodedata.normalize('NFKD',s or '').casefold() if c.isalnum())
def valid(s):
    return len(s)==13 and sum(int(c)*(1 if i%2==0 else 3) for i,c in enumerate(s))%10==0
report=pathlib.Path(sys.argv[1]).read_text()
books=[]
for line in pathlib.Path(sys.argv[2]).read_text().splitlines():
    if 'evidence = "' in line:
        books.append(json.loads(line.split('evidence = "',1)[1].split('"\t(typeid',1)[0].rstrip()))
used={norm(b['isbn']) for b in books if b['isbn']}
rows=[]
for page,raw in enumerate(report.split('\f'),1):
    if page<69: continue
    row=None
    for line in raw.splitlines():
        # A new row has author, title and publisher columns.
        cols=re.split(r' {2,}',line.strip())
        if len(cols)>=3 and not re.search('ISBN',cols[-1]) and re.match(r'^\S',line):
            if row and row['isbn']: rows.append(row)
            row={'page':page,'author':cols[0],'title':cols[1],'publisher':cols[2],'isbn':None}
        elif row and 'ISBN' in line:
            m=re.search(r'ISBN\s*:\s*(97[89][0-9 -]{10,18})',line)
            if m:
                isbn=re.sub(r'\D','',m.group(1))
                if valid(isbn): row['isbn']=isbn
            if len(cols)==3: row['title']+=' '+cols[1]
        elif row and len(cols)==2 and not row['isbn']:
            row['title']+=' '+cols[1]
    if row and row['isbn']: rows.append(row)
for row in rows:
    if row['isbn'] in used: continue
    surname=norm(row['author'].split()[0])
    title=norm(row['title'])
    for b in books:
        if b['isbn'] or not b['authors'] or surname not in norm(b['authors']): continue
        if title==norm(b['title']) or any(title==norm(s.get('Titre et tomes') or s.get('title')) for s in b['sources']):
            print(json.dumps({'report':row,'book':b},ensure_ascii=False))
print(f'parsed {len(rows)} rows; {len(books)} books',file=sys.stderr)
