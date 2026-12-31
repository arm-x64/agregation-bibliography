"""Extract archived CYU guide's title, catalogue link and cover text for human review.
The cover text is OCR, not an authority decision. No database update.
"""
import argparse
import json
from html.parser import HTMLParser
from pathlib import Path
import subprocess
from urllib.parse import unquote

class Guide(HTMLParser):
    def __init__(self):
        super().__init__()
        self.link=None
        self.items={}
    def handle_starttag(self,tag,attrs):
        a=dict(attrs)
        if tag=="a":
            self.link=a.get("href")
        if tag=="img" and a.get("alt") and a.get("src") and self.link and any(host in self.link for host in ("univ-scholarvox-com.bibdocs.u-cergy.fr","search-ebscohost-com.bibdocs.u-cergy.fr")):
            key=(a["alt"],self.link,a["src"])
            self.items[key]=None
    def handle_endtag(self,tag):
        if tag=="a": self.link=None

p=argparse.ArgumentParser(description=__doc__)
p.add_argument("html",type=Path)
p.add_argument("--ocr",action="store_true")
args=p.parse_args()
g=Guide()
g.feed(args.html.read_text())
for title,link,src in g.items:
    cover=args.html.parent / unquote(src)
    if not cover.is_file(): continue
    rec={"title":title,"catalogue":link,"cover":str(cover)}
    if args.ocr:
        result=subprocess.run(["tesseract",str(cover),"stdout","--psm","11"],capture_output=True,text=True)
        rec["ocr"]=result.stdout.strip()
        rec["ocr_exit"]=result.returncode
    print(json.dumps(rec,ensure_ascii=False))
