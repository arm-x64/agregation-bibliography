"""Query exact ISBN national records for dated original-edition statements."""
import concurrent.futures as cf,urllib.request,xml.etree.ElementTree as ET
from pathlib import Path
targets={189:"9782711720699",207:"9782100065318",212:"9782711748082",467:"9782100014712",468:"9782100031023",493:"9782711753161",498:"9782100044320",500:"9782100057412",502:"9782100513796",570:"9782100545148",582:"9782711753215",590:"9782311002775",597:"9782711740260",610:"9782100054121",679:"9782711722044",725:"9782711771486",726:"9782711771493",737:"9782100750290",751:"9782100057009",778:"9782040089955",783:"9782100496297",819:"9782100029747",824:"9782711721412",825:"9782711721429",904:"9782711789849",929:"9782100043088",930:"9782711771240",944:"9782711789573",945:"9782711789535",946:"9782711789542",947:"9782711789580"}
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
