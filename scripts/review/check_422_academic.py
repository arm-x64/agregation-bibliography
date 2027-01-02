import urllib.request,hashlib,subprocess
from concurrent.futures import ThreadPoolExecutor
urls={
3016:'https://www.ceremade.dauphine.fr/~fejoz/Integration/integration-probabilites.pdf',
3027:'https://www.ceremade.dauphine.fr/~gontier/Publications/methodesNumeriques.pdf',
2165:'https://webusers.imj-prg.fr/~jean.saint-raymond/preprints/TopoCD.pdf',
}
def check(item):
 i,url=item
 try:
  with urllib.request.urlopen(urllib.request.Request(url,headers={'User-Agent':'Mozilla/5.0'}),timeout=20) as r:
   b=r.read()
   p=subprocess.run(['pdftotext','-layout','-f','1','-l','1','-','-'],input=b,capture_output=True,check=True)
   lines=[l.strip() for l in p.stdout.decode(errors='replace').splitlines() if l.strip() and '@' not in l]
   print(i,'HTTP',r.status,'SHA256',hashlib.sha256(b).hexdigest(),'bytes',len(b),'title leaf:', '\n'.join(lines[:14]),sep='\n',flush=True)
 except Exception as e:print(i,type(e).__name__,str(e),flush=True)
with ThreadPoolExecutor(max_workers=3) as ex:list(ex.map(check,urls.items()))
