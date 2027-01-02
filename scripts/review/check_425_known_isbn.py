"""Query exact ISBN national records for dated original-edition statements."""
import concurrent.futures as cf,urllib.request,xml.etree.ElementTree as ET
from pathlib import Path
targets={1240:"9782729850548",1253:"9782729814168",1262:"9782729806798",1270:"9782729846725",1284:"9782729818579",1287:"9782729895006",1307:"9782729806071",1328:"9782729808440",1344:"9782729894160",1373:"9782729899752",1426:"9782729803162",1442:"9782729810016",1498:"9782729870393",1618:"9782729886905",1661:"9782729895556",1663:"9782729868277",1669:"9782729881733",1677:"9782729822644",1691:"9782729857080",1707:"9782340057012",1709:"9782340073654",1711:"9782340044906",1712:"9782340054127",1783:"9782729801809",1826:"9782340010055",1833:"9782340036703",1835:"9782340028449",1849:"9782340042612",1887:"9782729809317",1892:"9782729893576"}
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
