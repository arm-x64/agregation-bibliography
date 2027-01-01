#!/usr/bin/env python3
"""Read precise short-link anchor and paragraph context; omit session/query tokens."""
from html.parser import HTMLParser
from pathlib import Path
import re,sys
base=Path(sys.argv[1])/'data/original/html'
class A(HTMLParser):
 def __init__(self):super().__init__(convert_charrefs=True);self.items=[];self.href=None;self.anchor=[];self.skip=0
 def handle_starttag(self,tag,attrs):
  if tag in ('script','style'):self.skip+=1
  if self.skip:return
  if tag=='a':
   self.href=dict(attrs).get('href','');self.anchor=[]
 def handle_endtag(self,tag):
  if tag in ('script','style') and self.skip:self.skip-=1
  if not self.skip and tag=='a' and self.href is not None:
   self.items.append(('link',self.href,' '.join(self.anchor)));self.href=None
 def handle_data(self,data):
  if self.skip:return
  if data.strip():
   if self.href is not None:self.anchor.append(data.strip())
   else:self.items.append(('text','',data.strip()))
for name in ['5livres.fr__livres-agregation-mathematiques.html','sites.google.com__view__newmegamaths__agregation.html','nthiery.github.io__agregation.html']:
 p=base/name;parser=A();parser.feed(p.read_text(errors='replace'));print('\n===',p.name)
 for j,(k,u,t) in enumerate(parser.items):
  if k=='link' and re.search(r'amzn\.to/|dunod\.com/|fnac\.com/Shelf/article',u,re.I):
   ctx=' | '.join(x[2] for x in parser.items[max(0,j-3):j+4] if x[2])
   print(u.split('?')[0],'|',t,'|',ctx[:430])
