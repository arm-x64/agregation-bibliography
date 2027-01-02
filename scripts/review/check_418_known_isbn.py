"""Query exact ISBN national records for dated original-edition statements."""
import concurrent.futures as cf,urllib.request,xml.etree.ElementTree as ET
from pathlib import Path
targets={447:"9782225817939",525:"9782225849923",567:"9782225848858",568:"9782225853852",580:"9782225358937",666:"9782225843662",682:"9782225853081",683:"9782225831492",776:"9782225539886",790:"9782225699719",791:"9782225686405",827:"9782225827037",859:"9782225634048",864:"9782225800986",865:"9782225805783",918:"9782225844416"}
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
