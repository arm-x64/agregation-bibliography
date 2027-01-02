import concurrent.futures as cf,urllib.request,xml.etree.ElementTree as ET,csv,re
from pathlib import Path
rows={int(r[0]):r for r in csv.reader(Path('logs/metadata/388_known_years.tsv').open(),delimiter='\t')}
prior={int(m[1]) for m in re.finditer(r'^(\d+) \| ',Path('logs/metadata/387_sudoc_authority.txt').read_text(),re.M)}
ids=sorted(set(rows)-prior)
def check(i):
    row=rows[i]; isbn=row[1]; out=[' | '.join(row[:6])]
    try:
        root=ET.fromstring(urllib.request.urlopen('https://www.sudoc.fr/services/isbn2ppn/'+isbn,timeout=12).read())
        ppns=[x.text for x in root.iter() if x.tag.rsplit('}',1)[-1]=='ppn' and x.text]
        out.append('PPN '+str(ppns))
        for ppn in ppns:
            url='https://www.sudoc.fr/'+ppn+'.xml'
            r=ET.fromstring(urllib.request.urlopen(url,timeout=12).read())
            out.append(url)
            for x in r.iter():
                if x.attrib.get('tag') in {'010','073','183','200','205','214','210','305','452','700','701'}:
                    out.append(x.attrib.get('tag')+' '.join(['']+[k.attrib.get('code','')+'='+str(k.text) for k in x]))
    except Exception as e: out.append('ERROR '+str(e))
    return '\n'.join(out)
print('targeted',len(ids),'excluded previously queried',len(set(rows)&prior),flush=True)
with cf.ThreadPoolExecutor(max_workers=4) as ex:
    for s in ex.map(check,ids): print(s+'\n---',flush=True)
