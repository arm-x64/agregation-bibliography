"""Query exact ISBN national records for dated original-edition statements."""
import concurrent.futures as cf,urllib.request,xml.etree.ElementTree as ET
from pathlib import Path
targets={268:"9782916352336",349:"9782916352756",394:"9782916352848",443:"9782493230218",496:"9782730211680",514:"9782730207515",521:"9782130322535",527:"9782730207751",528:"9782730208413",545:"9782493230119",566:"9782730212175",576:"9782916352886",589:"9782130460299",611:"9782130392149",628:"9782130316688",632:"9782916352084",633:"9782916352275",657:"9782916352176",708:"9782916352480",720:"9782130373483",721:"9782916352046",727:"9782916352121",738:"9782916352206",764:"9782130374954",766:"9782130375609",777:"9782130388517",806:"9782130489801",807:"9782130496366",812:"9782916352015",869:"9782916352091",916:"9782493230058",923:"9782916352114",957:"9782916352299"}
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
