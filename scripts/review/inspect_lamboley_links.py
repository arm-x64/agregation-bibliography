#!/usr/bin/env python3
"""Extract exact PDF link annotations and adjoining text for course identification."""
import argparse
import fitz
p=argparse.ArgumentParser(description=__doc__)
p.add_argument('pdf'); args=p.parse_args()
with fitz.open(args.pdf) as doc:
    for i,page in enumerate(doc):
        for link in page.get_links():
            if 'uri' not in link: continue
            r=link['from']; rect=fitz.Rect(0,max(0,r.y0-2),page.rect.width,min(page.rect.height,r.y1+2))
            print(f'{i+1}\t{page.get_textbox(rect).strip()}\t{link["uri"]}')
