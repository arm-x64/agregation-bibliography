#!/usr/bin/env python3
import urllib.request,json
url='https://www.googleapis.com/books/v1/volumes/KyZOCwAAQBAJ'
try:
 with urllib.request.urlopen(url,timeout=20) as f:d=json.load(f)
 for section in ('volumeInfo','saleInfo','accessInfo'):
  x=d.get(section,{})
  print(section, {k:x[k] for k in ('title','authors','publisher','publishedDate','industryIdentifiers','printType','isEbook','saleability','pdf','epub','viewability') if k in x})
except Exception as e:print(type(e).__name__,e)
