import concurrent.futures as cf,urllib.request,xml.etree.ElementTree as ET,sys,csv
from pathlib import Path
ids=[9,452,453,455,456,457,458,459,460,461,480,490,493,499,500,509,510,521,527,538,543,545,557,558,563,570,581,589,590,607,611,668,671,680,682,703,720,722,729,733,736,751,761,762,764,765,777,780,783,789,791,808,811,816,817,818,819,820,823,836,845,846,849,851,874,887,888,892,908,922,939,942,950,951,952,1003,1016,1019,1028,1034,1035,1062,1063,1068,1069]
rows={int(r[0]):r for r in csv.reader(Path('logs/metadata/387_legacy_candidates.tsv').open(),delimiter='\t')}
def check(i):
    row=rows[i]; isbn=row[1]; out=[' | '.join(row)]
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
                    out.append(x.attrib.get('tag')+' '+' '.join(k.attrib.get('code','')+'='+str(k.text) for k in x))
    except Exception as e: out.append('ERROR '+str(e))
    return '\n'.join(out)
with cf.ThreadPoolExecutor(max_workers=4) as ex:
    for s in ex.map(check,ids): print(s+'\n---',flush=True)
