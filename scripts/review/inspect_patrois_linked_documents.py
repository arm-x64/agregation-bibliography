"""Inspect title pages of specific PDFs linked by the saved Patrois bibliography."""
import argparse
import concurrent.futures
import hashlib
from html.parser import HTMLParser
from pathlib import Path
import subprocess
from urllib.parse import urlparse, unquote

class Links(HTMLParser):
    def __init__(self):
        super().__init__()
        self.links = []
    def handle_starttag(self, tag, attrs):
        if tag != "a":
            return
        href = dict(attrs).get("href", "")
        p = urlparse(href)
        if p.hostname == "nicolas.patrois.free.fr" and p.path.lower().endswith(".pdf") and "/agr" in p.path:
            if href not in self.links:
                self.links.append(href)

def inspect(url, outdir):
    name = unquote(urlparse(url).path.rsplit("/", 1)[-1])
    path = outdir / name
    cmd = ["curl", "--silent", "--show-error", "--fail", "--max-time", "50",
           "--max-filesize", "30000000", "--output", str(path), url]
    res = subprocess.run(cmd, capture_output=True, text=True)
    if res.returncode:
        return f"FAILED {url} curl={res.returncode} {res.stderr.strip()[:300]}"
    data = path.read_bytes()
    if not data.startswith(b"%PDF"):
        return f"FAILED {url} not PDF"
    info = subprocess.run(["pdfinfo", str(path)], capture_output=True, text=True)
    page = subprocess.run(["pdftotext", "-f", "1", "-l", "1", "-layout", str(path), "-"],
                          capture_output=True, text=True)
    meta = "\n".join(line for line in info.stdout.splitlines()
                       if line.startswith(("Title:", "Author:", "Subject:", "Pages:", "CreationDate:")))
    first = "\n".join(line.strip() for line in page.stdout.splitlines() if line.strip())[:1600]
    return f"SOURCE {url}\nsha256={hashlib.sha256(data).hexdigest()} pdfinfo={info.returncode} pdftotext={page.returncode}\n{meta}\nPAGE 1\n{first}\n"

if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("html", type=Path)
    p.add_argument("outdir", type=Path)
    p.add_argument("start", type=int)
    p.add_argument("stop", type=int)
    args = p.parse_args()
    parser = Links()
    parser.feed(args.html.read_text(encoding="utf-8"))
    args.outdir.mkdir(parents=True, exist_ok=True)
    with concurrent.futures.ThreadPoolExecutor(max_workers=5) as pool:
        for result in pool.map(lambda url: inspect(url, args.outdir), parser.links[args.start:args.stop]):
            print(result, flush=True)
