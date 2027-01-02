"""Query exact ISBN national records for dated original-edition statements."""
import concurrent.futures as cf,urllib.request,xml.etree.ElementTree as ET
from pathlib import Path
targets={486:"9782729874889",763:"9782729887292",772:"9782729888336",773:"9782729888343",774:"9782729801533",775:"9782729888350",780:"9782340077720",800:"9782729819255",805:"9782729887162",808:"9782729852184",814:"9782729891688",815:"9782729892937",839:"9782729855529",890:"9782340046207",902:"9782729898519",903:"9782729810252",955:"9782340024212",1005:"2340030188",1016:"2729883053",1018:"2729818677",1025:"2340025753",1036:"9782729845087",1037:"9782729896898",1045:"9782729859312",1048:"9782340028432",1050:"9782729886424",1065:"9782340022041",1151:"9782729886387",1165:"9782729841294",1213:"9782729867652",1214:"9782729800543"}
def check(pair):
    i,isbn=pair;out=[f'{i} {isbn}']
    try:
        url='https://www.sudoc.fr/services/isbn2ppn/'+isbn
        root=ET.fromstring(urllib.request.urlopen(url,timeout=12).read())
        ppns=[x.text for x in root.iter() if x.tag.rsplit('}',1)[-1]=='ppn' and x.text]
        out.append('PPN '+str(ppns))
        for ppn in ppns:
            url='https://www.sudoc.fr/'+ppn+'.xml'
            r=ET.fromstring(urllib.request.urlopen(url,timeout=12).read())
            out.append(url)
            for x in r.iter():
                if x.attrib.get('tag') in {'010','101','183','200','205','214','210','300','304','305','324','454','455','700','701','702'}:
                    out.append(x.attrib.get('tag')+' '.join(['']+[k.attrib.get('code','')+'='+str(k.text) for k in x]))
    except Exception as e: out.append('ERROR '+str(e))
    return '\n'.join(out)
with cf.ThreadPoolExecutor(max_workers=4) as ex:
    for s in ex.map(check,targets.items()): print(s+'\n---',flush=True)
