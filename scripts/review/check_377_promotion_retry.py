import json,urllib.request
origins=['https://invariant.fun','https://www.invariant.fun','https://invariant-bibliography-staging.cloudflare-broadside020.workers.dev']
for host in origins:
    req=urllib.request.Request(host+'/api/publication',headers={'User-Agent':'Catalogue377Verification/1.0'})
    with urllib.request.urlopen(req,timeout=20) as res:
        data=json.load(res)
    print(host,data['deployedCheckpoint'],data['deployedCommit'],data['updateAvailable'])
    assert data['deployedCheckpoint']==(377 if 'staging' in host else 376)
