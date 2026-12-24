"""Retrieve the official 2019 jury report and extract the ISBN-bearing lines with context."""
import hashlib
import pathlib
import subprocess
import sys
import re
out = pathlib.Path(sys.argv[1])
out.mkdir(parents=True, exist_ok=True)
pdf = out / 'jury-2019.pdf'
url = 'https://www.devenirenseignant.gouv.fr/media/8945/download'
subprocess.run(['curl','-fL','--retry','1','--max-time','90',url,'-o',str(pdf)],check=True)
print('SHA256',hashlib.sha256(pdf.read_bytes()).hexdigest())
txt = out / 'jury-2019.txt'
subprocess.run(['pdftotext','-layout',str(pdf),str(txt)],check=True)
count = 0
with (out/'isbn-context.txt').open('w',encoding='utf-8') as target:
    for page, data in enumerate(txt.read_text().split('\f'), 1):
        lines = data.splitlines()
        for index, line in enumerate(lines):
            if re.search(r'ISBN|97[89][ -]?[0-9][0-9 -]{8,}', line,re.I):
                print(f'page {page}: '+ '\n'.join(lines[max(0,index-2):index+3]), file=target)
                count += 1
print('ISBN candidate lines:',count)
