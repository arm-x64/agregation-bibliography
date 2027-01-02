"""Query exact ISBN national records for dated original-edition statements."""
import concurrent.futures as cf,urllib.request,xml.etree.ElementTree as ET
from pathlib import Path
targets={1925:"9782340105539",1926:"9782340105683",1927:"9782340069756",1937:"9782340113725",1949:"9782340022904",1950:"9782340024205",1952:"9782340025721",1954:"9782340017870",1961:"9782729857073",1995:"9782340120846",2033:"9782729818654",2038:"9782729818661",2208:"9782729876296",2210:"9782340014817",2217:"9782729870409",2221:"9782729830441",2231:"9782729873233",2268:"9782729819408",2309:"9782729818623",2412:"9782729827144",2415:"9782729895402",2429:"9782729830694",2450:"9782729811488",2451:"9782729821982",2465:"9782729843366",2513:"9782340030176",2518:"9782729887643",2719:"2729894322",2805:"9782729801489",2815:"9782729814182",2889:"9782729895679",2890:"9782729896591",2995:"9782729839031",3031:"9782729858520",3203:"9782729814809"}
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
