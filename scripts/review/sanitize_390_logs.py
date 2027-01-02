from pathlib import Path
import re
p=Path('logs/metadata/390_publisher_authority.txt')
data=p.read_text(); Path('..','390_publisher_authority.raw').write_text(data)
out=[]
for line in data.splitlines():
    if line.startswith(('---','ERROR')) or re.match(r'^\d+ https://',line):
        out.append(line); continue
    if re.search(r'(?i)@[\w.-]+\.[a-z]{2,}|\{\{|\\u00|\bfunction\b|\bjavascript\b|Copyright ©|script|cart|privacy|themeId|prefetch|promo_boxes|ProductId|CopyrightYear|PermissionFlag|pageType|--wp--|copyrightHolder',line):continue
    if len(line)>350: continue
    if re.search(r'(?i)edition number|hardcover ISBN|softcover ISBN|first published by Saunders|reprinted by Dover|Published 2016 Pages|Edition 3e édition|Seconde édition|ISBN : 2-85629-032-9',line):out.append(line)
p.write_text('\n'.join(out)+'\n')
print(len(data.splitlines()),'->',len(out))
