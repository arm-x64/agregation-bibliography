"""Query exact ISBN national records for dated original-edition statements."""
import concurrent.futures as cf,urllib.request,xml.etree.ElementTree as ET
from pathlib import Path
targets={262:"9782854287400",503:"9782712407063",511:"9782712407209",524:"9782840741121",584:"9782091790886",668:"9782705680701",675:"9782955958308",680:"9783540640745",696:"9781784052317",736:"9782705658410",792:"9782705656966",803:"9782868838209",878:"9782712407131",913:"9782701117959",931:"9782863000243",942:"9782705680817",984:"9781784062316",985:"9781784067014",1222:"9782705614393",1225:"9782705614454",1249:"9782738111388",1349:"9782705660192",1371:"9782868839121",1449:"9782701127736",1463:"9782842916060",1493:"9782842912024",1510:"9782854288988",2503:"9782705614195",2504:"9782705614249",2508:"9782705614089",2696:"9782705614379",2697:"9782705614478",2698:"9782705614485",3043:"9782705660406",3064:"9782705662875"}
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
