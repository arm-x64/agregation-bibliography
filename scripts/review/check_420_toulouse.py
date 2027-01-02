import urllib.request,hashlib
u='https://www.math.ens.fr/~debarre/ReducEndo.pdf'
try:
 with urllib.request.urlopen(u,timeout=12) as res:
  data=res.read(5_000_000); print('HTTP',res.status,'URL',res.url,'sha256',hashlib.sha256(data).hexdigest(),'length',len(data))
except Exception as e: print(type(e).__name__,str(e))
