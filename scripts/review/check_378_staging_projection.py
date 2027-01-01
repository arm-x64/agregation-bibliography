"""Read-only staging publication and projection version diagnostics."""
import json,urllib.request,hashlib
host="https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev"
for path in ['/api/publication','/catalogue.json','/graph.json']:
 with urllib.request.urlopen(urllib.request.Request(host+path,headers={'User-Agent':'Catalogue378Verification/1.0'}),timeout=20) as r:
  data=r.read(); d=json.loads(data)
  print(path,{k:d.get(k) for k in ('version','checkpoint','commit','deployedCheckpoint','deployedCommit','source_commit','sha256','updateAvailable') if k in d},hashlib.sha256(data).hexdigest(),r.headers.get('CF-Cache-Status'),r.headers.get('Age'),flush=True)
