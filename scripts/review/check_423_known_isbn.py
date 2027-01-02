"""Query exact ISBN national records for dated original-edition statements."""
import concurrent.futures as cf,urllib.request,xml.etree.ElementTree as ET
from pathlib import Path
targets={535:"9782842250874",572:"9782842250584",573:"9782842250829",574:"9782842251147",724:"9782701119649",748:"9782842250379",810:"9782701126500",961:"9782842251499",1057:"9782842250102",1059:"9782842250218",1219:"9782842250928",1251:"9780821834473",1372:"9782842250539",1529:"9780691113852",1535:"9782842250201",1653:"9782748309959",1654:"9782748336306",1655:"9782342009408",1656:"9782748355086",1929:"9782342009415",1931:"9782748335972",2039:"9782842250737",2049:"2701121310",2282:"9782748349658",2284:"9782748363692",2324:"9782701121284",2420:"9782842918392",2468:"9782842918408",2498:"9782842913953",2509:"9782842916077",2994:"9782842250522"}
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
