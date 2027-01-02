import concurrent.futures as cf,urllib.request,re,html
from pathlib import Path
targets={
772:"https://www.editions-ellipses.fr/fr/accueil/12224-excomath-polytens-t1-alg1-9782729888336.html",
773:"https://www.editions-ellipses.fr/fr/accueil/12225-mathematiques-polytechnique-ii-algebre-ii-geometrie-exercices-corriges-9782729888343.html",
775:"https://www.editions-ellipses.fr/fr/accueil/12227-mathematiques-polytechnique-iv-analyse-ii-exercices-corriges-9782729888350.html",
1668:"https://www.eyrolles.com/Sciences/Livre/algebre-et-geometrie-9782749551630/",
1654:"https://books.google.com/books/about/Exercices_pour_le_CAPES_math%C3%A9matiques_e.html?id=RKbuyYU_K8QC",
1377:"https://www.apmep.fr/L-Algebre-lineaire-en-problemes",
2886:"https://www.hachette.fr/livre/algorithmes-en-langage-c-9782100053315/",
1057:"https://www.decitre.fr/livres/probabilites-9782842250102.html",
}
def check(kv):
    i,url=kv; out=[str(i)+' '+url]
    try:
        raw=urllib.request.urlopen(urllib.request.Request(url,headers={'User-Agent':'Mozilla/5.0'}),timeout=15).read().decode(errors='replace')
        txt=html.unescape(re.sub(r'<[^>]+>',' ',raw)); txt=re.sub(r'\s+',' ',txt)
        pat=r'(?i)date de (?:publication|parution|sortie)|date of publication|publication date|published|pub date|date de mise en vente|parution\s*[:]|copyright|edition\s*[:]|édition\s*[:]|EAN\s*[:]|ISBN\s*[:]|\b\d{2}[./]\d{2}[./](?:19|20)\d{2}\b'
        for m in list(re.finditer(pat,txt))[:35]:out.append(txt[max(0,m.start()-45):m.start()+145])
    except Exception as e: out.append('ERROR '+str(e))
    return '\n'.join(out)
with cf.ThreadPoolExecutor(max_workers=4) as ex:
    for s in ex.map(check,targets.items()): print(s+'\n---',flush=True)
