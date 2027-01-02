import concurrent.futures as cf,urllib.request,xml.etree.ElementTree as ET,csv
from pathlib import Path
ids=[133,189,200,207,209,212,216,228,253,262,268,281,327,338,369,394,408,443,444,447,462,465,466,467,468,472,482,484,486,498,502,506,507,511,523,524,525,528,529,535,542,546,548,552,559,564,566,567,568,572,573,576,580,582,584,597,600,601,604,606,610,613,628,631,632,633,635,636,640,645,647,657,666,675,679,681,683,689,694,695,696,704,708,713,721,725,726,727,734,737,738,742,743,748,754,757,759,766,776,778]
rows={int(r[0]):r for r in csv.reader(Path('logs/metadata/389_edition_candidates.tsv').open(),delimiter='\t')}
assert all(rows[i][-1]=='False' for i in ids) and len(ids)==len(set(ids))
def check(i):
    row=rows[i]; isbn=row[1]; out=[' | '.join(row[:6])]
    try:
        root=ET.fromstring(urllib.request.urlopen('https://www.sudoc.fr/services/isbn2ppn/'+isbn,timeout=12).read())
        ppns=[x.text for x in root.iter() if x.tag.rsplit('}',1)[-1]=='ppn' and x.text]
        out.append('PPN '+str(ppns))
        for ppn in ppns:
            url='https://www.sudoc.fr/'+ppn+'.xml'
            r=ET.fromstring(urllib.request.urlopen(url,timeout=12).read())
            out.append(url)
            for x in r.iter():
                if x.attrib.get('tag') in {'010','073','183','200','205','214','210','305','452','700','701'}:
                    out.append(x.attrib.get('tag')+' '.join(['']+[k.attrib.get('code','')+'='+str(k.text) for k in x]))
    except Exception as e: out.append('ERROR '+str(e))
    return '\n'.join(out)
print('targeted',len(ids),flush=True)
with cf.ThreadPoolExecutor(max_workers=4) as ex:
    for s in ex.map(check,ids): print(s+'\n---',flush=True)
