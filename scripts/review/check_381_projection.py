"""Read-only propagation diagnostic after promotion."""
import json,urllib.request,hashlib
for host in ('https://invariant.fun','https://www.invariant.fun','https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev'):
 for path in ['/api/publication','/catalogue.json','/graph.json']:
  with urllib.request.urlopen(urllib.request.Request(host+path,headers={'User-Agent':'Catalogue381Verification/1.0'}),timeout=20) as r:
   data=r.read(); d=json.loads(data)
   print(host,path,{k:d.get(k) for k in ('version','checkpoint','commit','deployedCheckpoint','deployedCommit','source_commit','sha256','updateAvailable') if k in d},hashlib.sha256(data).hexdigest(),r.headers.get('CF-Cache-Status'),r.headers.get('Age'),flush=True)
