import concurrent.futures as cf,urllib.request,re,html
from pathlib import Path
targets={
252:'https://www.editions-ellipses.fr/fr/accueil/13336-cours-de-mathematiques-mp-mp-9782729806668.html',
514:'https://www.editions-ellipses.fr/fr/accueil/1396-11706-groupes-finis-journees-mathematiques-x-ups-2000-9782730207515.html',
594:'https://www.wiley.com/en-us/Galois+Theory-p-9780471434191',
739:'https://www.informit.com/store/art-of-computer-programming-volume-1-fundamental-algorithms-9780201896831',
741:'https://www.informit.com/store/art-of-computer-programming-volume-3-sorting-and-searching-9780201896855',
760:'https://www.editions-ellipses.fr/fr/accueil/6201-geometrie-pour-le-capes-et-l-agregation-9782729878429.html',
984:'https://www.istegroup.com/fr/produit/mathematiques-pour-la-modelisation-et-le-calcul-scientifique/',
985:'https://www.istegroup.com/fr/produit/concepts-et-semantique-des-langages-de-programmation-1/',
1213:'https://www.editions-ellipses.fr/fr/accueil/4137-calcul-integral-dictionnaire-d-exercices-d-analyse-9782729867652.html',
1262:'https://www.editions-ellipses.fr/fr/accueil/12245-pile-ou-face-une-introduction-aux-theoremes-limites-du-calcul-des-probabilites-n2-9782729806798.html',
1377:'https://cassini.fr/10-l-algebre-lineaire-en-problemes.html',
1661:'https://www.editions-ellipses.fr/fr/accueil/7032-17361-algebre-9782729895556.html',
1680:'https://www.editions-ellipses.fr/fr/accueil/10758-probabilites-et-statistiques-pour-le-capes-externe-et-l-agregation-interne-de-mathematiques-3e-edition-9782340042377.html',
1700:'https://www.hachette.fr/livre/mathematiques-tout-en-un-pour-la-licence-2-4e-ed-9782100859474/',
1706:'https://www.decitre.fr/ebooks/les-mathematiques-du-capes-9782340100305_9782340100305_10023.html',
1707:'https://www.perlego.com/fr/book/3241864/leons-pour-lagrgation-de-mathmatiques-prparation-loral-pdf',
1709:'https://www.numilog.com/1426173/reviser-les-bases-pour-l-agregation-de-mathematiques.ebook',
1711:'https://www.numilog.com/1230440/cours-particuliers-de-mathematiques-pour-l-agregation-interne.ebook',
1720:'https://laboutique.edpsciences.fr/produit/166/9782759801800/geometrie',
1783:'https://www.editions-ellipses.fr/fr/accueil/12900-les-groupes-finis-et-leurs-representations-9782729801809.html',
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
