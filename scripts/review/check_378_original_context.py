#!/usr/bin/env python3
"""Read selected source contexts from the existing bibliographic (not book) archives."""
import re, subprocess, sys
from pathlib import Path
base=Path(sys.argv[1])/'data/original'
cases=[
('1320','pdf','agregmaths.free.fr__doc__divers__malle-lyon.pdf',r'Tauvel'),
('1320','pdf','agreg.org__data__uploads__rapports__rapport_2026.pdf',r'Mathématiques générales pour l.agrégation'),
('1320','pdf','antoinebarrier.pages-perso.free.fr__fr__documents__agregation__agreg_lecons.pdf',r'Tauvel'),
('1522','pdf','antoinebarrier.pages-perso.free.fr__fr__documents__agregation__agreg_lecons.pdf',r'Ramis|Séries et équations différentielles'),
('965/2999','pdf','webusers.imj-prg.fr__jimmy.lamboley__fichiers__Poly-Agreg.pdf',r'Benzoni|Caravenna'),
('2788/2726','pdf','web.archive.org__web__20100814235126__http__agreg-maths.univ-rennes1.fr__bibli.htm--H.pdf',r'A-A|A.A.|Habsieger'),
('2596','pdf','web.archive.org__web__20100814235126__http__agreg-maths.univ-rennes1.fr__bibli.htm--A.pdf',r'Fonctions d.une variable réelle'),
('2199/2202/2203','html','perso.ens-rennes.fr__pierre.le-barbenchon__ref.html',r'FGN13b|FGN18|FGN09'),
]
for ids,typ,name,pattern in cases:
 p=base/typ/name;print('\n===',ids,p.name)
 if not p.exists():print('No local archive for this path');continue
 if typ=='pdf':
  s=subprocess.run(['pdftotext','-layout',str(p),'-'],capture_output=True,text=True,errors='replace');assert s.returncode==0
  pages=s.stdout.split('\f')
 else:
  pages=[p.read_text(errors='replace')]
 for pn,page in enumerate(pages,1):
  lines=page.splitlines()
  for i,s in enumerate(lines):
   if re.search(pattern,s,re.I):
    print(f'p{pn}, line {i+1}:',' | '.join(x.strip()[:500] for x in lines[max(0,i-1):i+2]))
