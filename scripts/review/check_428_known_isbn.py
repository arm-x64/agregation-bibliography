"""Query exact ISBN national records for dated original-edition statements."""
import concurrent.futures as cf,urllib.request,xml.etree.ElementTree as ET
from pathlib import Path
targets={1957:"9782100056682",2257:"9782100014705",2401:"9782100510320",2411:"9782100045013",2425:"9782100047239",2631:"9782100054534",2642:"9782100056439",2648:"9782100044467",2934:"9782100513789",3035:"9782100510429",3038:"9782100044474",654:"9782711721474",655:"9782711721481",1044:"9782711753116",1227:"9782711770854",1934:"9782711789641",1935:"9782711789054",2397:"9782311002744",2398:"9782311002751",2399:"9782311002768",2426:"9782311002799",2492:"9782711771868",2511:"9782711788385",2533:"9782711786213",2666:"9782711752669",2794:"9782711789610",1055:"9782130422594",1066:"9782130393672",1962:"9782130486923",2435:"9782130458357",2436:"9782130458364",2437:"9782130458494"}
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
