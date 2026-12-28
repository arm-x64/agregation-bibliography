"""Inspect a plausible corrected Bernstein link and the original PostScript link."""
from pathlib import Path
import argparse
import hashlib
import subprocess
from inspect_patrois_linked_documents import inspect

p = argparse.ArgumentParser()
p.add_argument("outdir", type=Path)
args = p.parse_args()
args.outdir.mkdir(parents=True, exist_ok=True)
url = "http://nicolas.patrois.free.fr/maths/agr%C3%A9gation/documents/bernstein-Mourrain-Rouillier-Roy.pdf"
print(inspect(url, args.outdir), flush=True)
url = "http://nicolas.patrois.free.fr/maths/agr%C3%A9gation/documents/d%C3%A9veloppements.ps"
ps = args.outdir / "developpements.ps"
result = subprocess.run(["curl", "--silent", "--show-error", "--fail", "--max-time", "50",
                         "--max-filesize", "30000000", "--output", str(ps), url],
                        capture_output=True, text=True)
if result.returncode:
    print(f"FAILED {url} curl={result.returncode} {result.stderr[:300]}")
elif not ps.read_bytes().startswith(b"%!PS"):
    print(f"FAILED {url}: not PostScript")
else:
    print(f"SOURCE {url}\nsha256={hashlib.sha256(ps.read_bytes()).hexdigest()}")
    print("\n".join(line for line in ps.read_text(errors="replace").splitlines()[:60]
                    if line.startswith(("%%Title:", "%%Creator:", "%%CreationDate:", "%%Pages:", "%%Author:"))))
    pdf = args.outdir / "developpements.pdf"
    # Render the document with Ghostscript's file sandbox; do not run it as shell code.
    try:
        conv = subprocess.run(["gs", "-dSAFER", "-dBATCH", "-dNOPAUSE",
                               "-sDEVICE=pdfwrite", f"-sOutputFile={pdf}", str(ps)],
                              capture_output=True, text=True, timeout=30)
        print(f"Ghostscript status {conv.returncode}")
        if conv.returncode == 0:
            page = subprocess.run(["pdftotext", "-f", "1", "-l", "1", "-layout", str(pdf), "-"],
                                  capture_output=True, text=True)
            print(page.stdout[:1600])
    except (FileNotFoundError, subprocess.TimeoutExpired) as exc:
        print(f"PS conversion unavailable: {type(exc).__name__}")
