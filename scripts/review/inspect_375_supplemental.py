import csv,re,sys,collections
from pathlib import Path
p=Path(sys.argv[1])
rows=[r for r in csv.DictReader(p.open()) if r['status']=='HOLD_CONCRET']
old={int(l.split(' | ',1)[0]) for l in Path('logs/metadata/375_direct_screen.txt').read_text().splitlines() if re.match(r'^\d+ \|',l)}
out=[]
for r in rows:
    ids=int(r['book_id'])
    if ids in old:continue
    for url in dict.fromkeys(re.findall(r'https?://[^\s;|,<>\)\]]+',r['evidence']+' '+r['original_citations'])):
        if re.search(r'(notice_display|opac[-_/]|/Record[./]|biblionumber=|/record/|/bib/|/ark[:%]|/permalink|record=|sudoc.fr/)',url,re.I):
            out.append((r['book_id'],r['title'],r['priority'],r['reason'],url))
print('supplemental direct URL links',len(out),'unique IDs',len({x[0] for x in out}))
for a in out:print(' | '.join(a))
