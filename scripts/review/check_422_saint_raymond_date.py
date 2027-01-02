import urllib.request,hashlib,subprocess,re
url='https://webusers.imj-prg.fr/~jean.saint-raymond/preprints/TopoCD.pdf'
with urllib.request.urlopen(url,timeout=20) as r:b=r.read()
h=hashlib.sha256(b).hexdigest()
assert h=='2a1f15f4e1d7297208d0ffd340875d8cdbaa360e575bf44445003e91a8d92daa'
p=subprocess.run(['pdftotext','-layout','-','-'],input=b,capture_output=True,check=True)
pages=p.stdout.decode(errors='replace').split('\f')
for i,page in enumerate(pages,1):
 for l in page.splitlines():
  if re.search(r'd[ée]cembre\s+2003|version.*2003|2003.*version',l,re.I):print(i,l.strip())
print('Exact archival SHA',h)
