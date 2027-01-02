"""Check whether an author/institution-hosted document matches an earlier source fingerprint."""
import hashlib
import urllib.request
from pathlib import Path
targets=[
 (2101,'https://agreg-maths.univ-rennes1.fr/documentation/docs/bases-Schauder.pdf','c91dd6b25a1b41ca2cd33edbf133524463390d6866d54608bae9012000a4a159'),
 (2166,'https://www.imo.universite-paris-saclay.fr/~daniel.perrin/SurGeometrie/Lille.pdf','0cfb66ea8ec1d0b8004b22133654c88596d8db2b37b92a6f5eb64e8ba14b4f25'),
]
for i,url,old in targets:
 try:
  with urllib.request.urlopen(url,timeout=12) as response:
   data=response.read()
  got=hashlib.sha256(data).hexdigest()
  print(i,url,'bytes',len(data),'sha256',got,'match',got==old,'PDF',data.startswith(b'%PDF'))
 except Exception as e:
  print(i,url,'ERROR',str(e))
