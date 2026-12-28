"""Find the exact jury page and matching line surrounding Shapiro, using the repository PDF."""
from pathlib import Path
import subprocess
import sys
import re
pdf = Path('data/original/pdf/agreg.org__data__uploads__rapports__rapport_2026.pdf')
text = subprocess.check_output(['pdftotext','-layout',str(pdf),'-'], text=True)
found = False
for page,data in enumerate(text.split('\f'),1):
    for line in data.splitlines():
        if re.search(r'SHAPIRO|Introduction to the theory of numbers',line,re.I):
            print(f'PDF page {page}: {line}')
            found = True
if not found:
    sys.exit('No matching text; inspect scan visually')
