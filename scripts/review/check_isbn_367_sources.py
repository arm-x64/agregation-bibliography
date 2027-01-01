#!/usr/bin/env python3
"""Read archived original context of the three examination references."""
from pathlib import Path
from html.parser import HTMLParser
class Visible(HTMLParser):
    def __init__(self):
        super().__init__();self.parts=[];self.skip=0
    def handle_starttag(self,tag,attrs):
        if tag in ('script','style'):self.skip+=1
    def handle_endtag(self,tag):
        if tag in ('script','style'):self.skip=max(0,self.skip-1)
    def handle_data(self,data):
        if not self.skip and data.strip():self.parts.append(data.strip())
p=Visible();p.feed(Path('data/original/html/sites.google.com__view__newmegamaths__agregation.html').read_text())
for j,t in enumerate(p.parts):
    if any(v in t for v in ('1963','2009','1990')):
        print(' | '.join(p.parts[max(0,j-2):j+3]))
