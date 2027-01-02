import concurrent.futures as cf,urllib.request,re,html
from pathlib import Path
targets={
133:"https://link.springer.com/book/9782287597015",
462:"https://store.doverpublications.com/products/9780486682525",
482:"https://www.gabay-editeur.com/epages/300555.mobile/fr_FR/%3BClassicView%3D1?ObjectPath=%2FShops%2F300555%2FProducts%2F089",
742:"https://link.springer.com/book/10.1007/978-1-4419-8592-7",
631:"https://publimath.fr/avm98017/",
636:"https://cassini.fr/gb/23-solutions-d-expert.html",
640:"https://bookstore.ams.org/gsm-123/",
}
def check(kv):
    i,url=kv; out=[str(i)+' '+url]
    try:
        raw=urllib.request.urlopen(urllib.request.Request(url,headers={'User-Agent':'Mozilla/5.0'}),timeout=15).read().decode(errors='replace')
        txt=html.unescape(re.sub(r'<[^>]+>',' ',raw)); txt=re.sub(r'\s+',' ',txt)
        pat=r'(?i)date de (?:publication|parution|sortie)|date of publication|publication date|published|pub date|date de mise en vente|parution\s*[:]|copyright|edition number|edition\s*[:]|édition\s*[:]|EAN\s*[:]|ISBN\s*[:]|\b\d{2}[./]\d{2}[./](?:19|20)\d{2}\b'
        for m in list(re.finditer(pat,txt))[:35]:out.append(txt[max(0,m.start()-45):m.start()+145])
    except Exception as e: out.append('ERROR '+str(e))
    return '\n'.join(out)
with cf.ThreadPoolExecutor(max_workers=4) as ex:
    for s in ex.map(check,targets.items()): print(s+'\n---',flush=True)
