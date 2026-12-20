"""Locate original PDF passages for a reviewed inventory. No database writes."""
import json
import re
import subprocess
import sys
import unicodedata
from pathlib import Path
from functools import lru_cache

def words(s):
    return re.findall('[a-z0-9]+', ''.join(c for c in unicodedata.normalize('NFKD', s.lower()) if not unicodedata.combining(c)))

@lru_cache(None)
def pages(path):
    if not path.exists():
        return []
    raw = subprocess.check_output(['pdftotext', '-layout', str(path), '-']).decode()
    return [p.splitlines() for p in raw.split('\f')]

titles = {}
for line in Path(sys.argv[1]).read_text().splitlines():
    if re.match(r'^ *\d+ *[|]', line):
        a,b,title,author,*_ = map(str.strip,line.split('|'))
        for key in [a,b]:
            titles[int(key)] = title,author
for line in Path(sys.argv[2]).read_text().splitlines():
    if not line.startswith('['):
        continue
    key,filename,row,uid,original = json.loads(line)
    if key not in titles:
        continue
    title,author = titles[key]
    name = words(author.split(';')[0])[-1]
    terms = set(w for w in words(title) if len(w)>2)
    pdf = Path('data/original/pdf') / filename.replace('2026-online','2026').replace('skyhost','skyost').replace('.csv','.pdf')
    found = []
    for page,lines in enumerate(pages(pdf),1):
        for j,t in enumerate(lines):
            if name not in words(t) and not (key == 2615 and 'castelman' in words(t)):
                continue
            context = ' '.join(lines[max(0,j-1):j+4])
            score = (100 if ('online' in filename) == (page >= 188) and 'rapport_2026' in filename else 0) + len(terms.intersection(words(context))) + len(terms.intersection(words(t)))
            found.append((score,page,' '.join(context.split())))
    best = max(found,default=(0,None,''))
    print(json.dumps([key,uid,pdf.name,row,*best],ensure_ascii=False))
