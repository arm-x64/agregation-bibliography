#!/usr/bin/env python3
import hashlib,subprocess
from pathlib import Path
p=Path('../bib-379-barbenchon-original/Agregation.pdf');assert hashlib.sha256(p.read_bytes()).hexdigest()=='dfffd5eed2c02dbe3f0a9bb93a135463d3784e5038d1505b6863328b075c785c'
z=subprocess.run(['pdftotext','-layout','-f','524',str(p),'-'],capture_output=True,text=True,check=True)
for page,body in enumerate(z.stdout.split('\f'),524):
 if '[FGN09]' in body or '[FGN13b]' in body:print('Reference page',page);print('\n'.join(l for l in body.splitlines() if '[FGN09]' in l or '[FGN13b]' in l))
