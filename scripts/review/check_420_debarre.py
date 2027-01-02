import urllib.request,hashlib,concurrent.futures
checks=[(2122,'EquaDiff.pdf','1499386146416f1b189a5007ee9ccc2fe774f46435cee118e09f23d1047e6931'),(2125,'ExosAgreg.pdf','e9d8d32acc3d4dda57e9451300a9a74f2311e55bb8d3a7134c92b6dc079254f1'),(2155,'ReducEndo.pdf','d7171a745da8727371d8e096c96bc0964be9699a03f0ff9fdfcf7da45885f6bd')]
def check(entry):
 i,name,expected=entry; url='https://perso.imj-prg.fr/olivier-debarre/wp-content/uploads/debarre-pub/'+name
 try:
  with urllib.request.urlopen(url,timeout=12) as res: data=res.read(5_000_000); status=res.status
  print(i,url,'HTTP',status,'length',len(data),'sha256',hashlib.sha256(data).hexdigest(),'expected',expected,'exact',hashlib.sha256(data).hexdigest()==expected)
 except Exception as e: print(i,url,type(e).__name__,str(e))
with concurrent.futures.ThreadPoolExecutor(max_workers=3) as ex: list(ex.map(check,checks))
