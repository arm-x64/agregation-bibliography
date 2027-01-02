import concurrent.futures as cf,urllib.request,re,html,csv
from pathlib import Path
ids=[480,680,836,845,846,874,888,1062,3024]
rows={int(r[0]):r for r in csv.reader(Path('logs/metadata/387_legacy_candidates.tsv').open(),delimiter='\t')}
def check(i):
    row=rows[i]; isbn=row[1]; url='https://link.springer.com/book/'+isbn; out=[' | '.join(row),url]
    try:
        raw=urllib.request.urlopen(urllib.request.Request(url,headers={'User-Agent':'Mozilla/5.0'}),timeout=15).read().decode()
        txt=html.unescape(re.sub(r'<[^>]+>',' ',raw)); txt=re.sub(r'\s+',' ',txt)
        for key in ['Edition number','Softcover ISBN','Hardcover ISBN','eBook ISBN','Copyright Information','Published:']:
            for m in list(re.finditer(key,txt,re.I))[:4]:out.append(txt[max(0,m.start()-40):m.start()+160])
    except Exception as e: out.append('ERROR '+str(e))
    return '\n'.join(out)
with cf.ThreadPoolExecutor(max_workers=3) as ex:
    for s in ex.map(check,ids): print(s+'\n---',flush=True)
