"""List exact annotated public links for selected academic catalogue records."""
from pathlib import Path
import fitz
p=Path("data/original/pdf/webusers.imj-prg.fr__jimmy.lamboley__fichiers__Poly-Agreg.pdf")
keys=("gontier","minerbe","fejoz","féjoz","matheron","tonon","perrin","methodesnumeriques")
for i,page in enumerate(fitz.open(p)):
    for l in page.get_links():
        uri=l.get("uri","")
        if uri and any(x in uri.lower() for x in keys):
            print(i+1, uri, page.get_textbox(l["from"]).strip(),sep=" | ")
