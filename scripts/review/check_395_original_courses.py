"""Inspect title pages of exact linked academic documents, without republishing content."""
import re,sys,hashlib,subprocess
from pathlib import Path
from urllib.request import urlopen,Request
from urllib.parse import urlsplit
p=Path("data/original/html/nicolas.patrois.free.fr__maths__agregation__index.xhtml")
data=p.read_text()
out=Path(sys.argv[1]);out.mkdir(exist_ok=True,parents=True)
targets={2093:"Cougnard",2094:"Moret-Bailly",2096:"analyse-fonctionnelle-Droniou",2127:"exercices-int",2139:"introduction-scilab",2149:"nombres-p-adiques-Merel",2154:"produit-tensoriel",2164:"topologie-Droniou"}
for i,needle in targets.items():
    urls=[x for x in re.findall(r'href="([^"]+)"',data) if needle in x and x.endswith(".pdf")]
    assert len(urls)==1,(i,urls)
    original=urls[0]; url=original.replace("http://","https://",1)
    print(f"\n--- {i} {original} ---",flush=True)
    try:
        with urlopen(Request(url,headers={"User-Agent":"BibliographicalReview/1.0"}),timeout=12) as res:
            if res.status!=200:raise ValueError(res.status)
            final=res.geturl(); b=res.read(16*1024*1024+1)
        if not b.startswith(b"%PDF-") or len(b)>16*1024*1024:raise ValueError("not bounded PDF")
        fp=out/f"{i}.pdf";fp.write_bytes(b)
        print(f"SHA256 {hashlib.sha256(b).hexdigest()} {len(b)} bytes, final {final}",flush=True)
        s=subprocess.run(["pdftotext","-f","1","-l","1","-layout",str(fp),"-"],capture_output=True,check=True,text=True).stdout
        lines=[l.strip() for l in s.splitlines() if l.strip()]
        for l in lines[:12]:print(l)
    except Exception as e:print(type(e).__name__,str(e),flush=True)
