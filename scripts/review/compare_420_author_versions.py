import urllib.request,hashlib,subprocess,re,concurrent.futures,unicodedata
base='https://perso.imj-prg.fr/olivier-debarre/wp-content/uploads/debarre-pub/'
rows=[(1103,'https://www.math.ens.fr/~debarre/ReducEndo.pdf',base+'ReducEndo.pdf'),(2122,'https://nicolas.patrois.free.fr/maths/agr%C3%A9gation/documents/%C3%A9quations-diff%C3%A9rentielles-Debarre.pdf',base+'EquaDiff.pdf'),(2155,'https://nicolas.patrois.free.fr/maths/agr%C3%A9gation/documents/r%C3%A9duction-endomorphisme-Debarre.pdf',base+'ReducEndo.pdf')]
def load(u):
 with urllib.request.urlopen(u,timeout=10) as res: data=res.read(5_000_000); status=res.status
 assert data.startswith(b'%PDF'); md=hashlib.sha256(data).hexdigest(); p=subprocess.run(['pdftotext','-layout','-','-'],input=data,capture_output=True,check=True); txt=re.sub(r'\s+','',unicodedata.normalize('NFKC',p.stdout.decode('utf-8')));return status,md,len(txt),hashlib.sha256(txt.encode()).hexdigest()
def compare(row):
 i,old,new=row
 try:
  a=load(old); b=load(new);print(i,'old',a,'new',b,'normalized_text_equal',a[2:]==b[2:])
 except Exception as e: print(i,type(e).__name__,str(e))
with concurrent.futures.ThreadPoolExecutor(max_workers=3) as ex: list(ex.map(compare,rows))
