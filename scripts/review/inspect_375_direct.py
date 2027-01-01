import csv,json,re,collections,sys
from pathlib import Path
p=Path(sys.argv[1])
c=json.loads(Path(sys.argv[2]).read_text())
print('catalogue keys',list(c))
print('book fields',list(c['books'][0]))
rows=[r for r in csv.DictReader(p.open()) if r['status']=='HOLD_CONCRET']
print('holds',len(rows))
urls_by_domain=collections.Counter()
links=[]
for r in rows:
    urls=re.findall(r'https?://[^\s;|,<>\)\]]+',r['evidence']+' '+r['original_citations'])
    for url in dict.fromkeys(urls):
        domain=url.split('/')[2].lower()
        urls_by_domain[domain]+=1
        if re.search(r'(sudoc|catalogue.bnf|worldcat|opac|koha|biblioth|katalog|catalog\.|catalogue\.|catalogo|finna|loc.gov|searchworks|search.library|primo)',domain+'/'+url.split('/')[-1],re.I):
            links.append((r['book_id'],r['title'],r['priority'],r['reason'],url))
print('URL host counts',urls_by_domain.most_common(45))
print('direct records',len(links),'unique IDs',len({x[0] for x in links}))
for a in links: print(' | '.join(a))
