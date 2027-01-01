#!/usr/bin/env python3
"""Read archived Animathor heading, descriptive text and links without retrieval."""
from pathlib import Path
from html.parser import HTMLParser
class Sections(HTMLParser):
    def __init__(self):super().__init__();self.started=False;self.skip=0
    def handle_starttag(self,tag,attrs):
        if tag in ('script','style'):self.skip+=1
        if tag=='h4':self.started=True;print('\nSECTION')
        elif tag in ('h1','h2','h3'):self.started=False
        if self.started and not self.skip and tag=='a':print('LINK',dict(attrs).get('href'))
    def handle_endtag(self,tag):
        if tag in ('script','style'):self.skip=max(0,self.skip-1)
    def handle_data(self,data):
        if self.started and not self.skip and data.strip():print(data.strip())
s=Sections();s.feed(Path('data/original/html/animathor.fr__blog__bibliographie-mathematique-l3-magistere.html').read_text())
