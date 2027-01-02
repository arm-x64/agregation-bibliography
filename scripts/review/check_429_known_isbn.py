"""Query exact ISBN national records for dated original-edition statements."""
import concurrent.futures as cf,urllib.request,xml.etree.ElementTree as ET
from pathlib import Path
targets={263: '9781523266319', 272: '9782748354102', 318: '9781492940685', 490: '9782841340002', 510: '9782842250355', 713: '9782254850709', 1032: '9791069909472', 1040: '9782916352190', 1042: '9782891135009', 1051: '9782254857012', 1188: '9782842450175', 1385: '9782916352855', 1420: '9782916352305', 1438: '9782916352053', 1570: '9782729879815', 1619: '9782356710291', 1676: '9782804188108', 1816: '9782916352657', 1823: '9782311003505', 1824: '9782841801053', 1866: '9782866311889', 1870: '9782746516663', 1878: '9782351414224', 1879: '9782351414149', 1880: '9782351413951', 1881: '9782351413937', 1882: '9782351413821', 1941: '9782383952381', 1942: '9782383952466', 1964: '9782869110458', 2279: '9782729849672', 2407: '2705660933', 2409: '9782712407018', 2422: '9782804166274', 2636: '9782840741145', 2901: '9782856290453', 3167: '9782225850172', 3182: '9782710803515', 3187: '9780534030650'}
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
