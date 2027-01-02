"""Query exact ISBN national records for dated original-edition statements."""
import concurrent.futures as cf,urllib.request,xml.etree.ElementTree as ET
from pathlib import Path
targets={252:"9782729806668",253:"9782729813277",281:"9782340017450",327:"9782340005242",338:"9782729819569",408:"9782340082700",444:"9782340013049",455:"9782729802004",456:"9782729802097",458:"9782729888473",460:"9782729802059",461:"9782729802066",465:"9782729843083",466:"9782729845940",523:"9782729847791",529:"9782340005402",542:"9782729887049",543:"9782729890292",564:"9782340013063",600:"9782729832186",606:"9782729889463",613:"9782729888398",634:"9782729868352",645:"9782729888039",647:"9782729890124",689:"9782729896942",704:"9782729831387",734:"9782340014800",757:"9782729860097",759:"9782729818562",760:"9782729878429"}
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
