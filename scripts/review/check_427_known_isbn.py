"""Query exact ISBN national records for dated original-edition statements."""
import concurrent.futures as cf,urllib.request,xml.etree.ElementTree as ET
from pathlib import Path
targets={1500:"9782225831096",1841:"9782225810879",1857:"9782225820915",1936:"9782225852312",2396:"9782225813146",2406:"9782225829512",2452:"9782225806681",2453:"9782225808760",2454:"9782225806797",2455:"9782225808784",2456:"9782225812262",2475:"9782225441875",2487:"9782225843846",2488:"9782225852213",2505:"9782225827334",2506:"9782225831140",2515:"9782225848841",2564:"9782225826320",2565:"9782225840012",2766:"9782225821042",2870:"9782225847561",959:"9782100057351",1064:"9782100494989",1071:"9782100045310",1073:"9782100049110",1082:"9782100045921",1083:"9782100045907",1158:"9782100059409",1460:"9782100500741",1479:"9782100045563",1846:"9782100515882"}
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
