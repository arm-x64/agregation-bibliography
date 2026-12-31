#!/usr/bin/env python3
"""Retrieve exact course PDFs cited in the Lamboley bibliography (pages 535–537)."""
import argparse
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
import fitz
from inspect_patrois_linked_documents import inspect
p=argparse.ArgumentParser(description=__doc__)
p.add_argument('pdf'); p.add_argument('outdir',type=Path); args=p.parse_args()
args.outdir.mkdir(parents=True,exist_ok=True)
with fitz.open(args.pdf) as doc:
    urls=list(dict.fromkeys(l['uri'] for page in doc[534:537] for l in page.get_links() if 'uri' in l))
with ThreadPoolExecutor(max_workers=5) as pool:
    for result in pool.map(lambda url: inspect(url,args.outdir),urls):
        print(result,flush=True)
