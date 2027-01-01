#!/usr/bin/env python3
"""Read-only full ledger key/abbreviation audit, retaining source lines and exact joins."""
import csv,json,re,subprocess,hashlib,collections,unicodedata
from pathlib import Path
R=Path('.'); raw=Path('../catalogue379-root.json').read_bytes(); assert hashlib.sha256(raw).hexdigest()=='22ff5a82d3a45c6a639dd242fc678b16da33f6223f104f5c68c68af61cf69207'
qp=R/'data/review/isbn-queue-379.csv'; assert hashlib.sha256(qp.read_bytes()).hexdigest()=='bad9d15003ad7a22bb45088c5efe678788efa91b207b2ae128dab6dd27104ae9'
q={int(r['book_id']):r for r in csv.DictReader(qp.open()) if r['status']=='HOLD_CONCRET'}; assert len(q)==1533
proj=json.loads(raw); refs=collections.defaultdict(list)
for r in proj['sources']:
 if r['book_id'] in q:refs[r['source_filename']].append((r['book_id'],int(r['row'])))
key=re.compile(r'\[([A-Za-zÀ-ÿ][A-Za-zÀ-ÿ0-9._-]{1,14}(?:\d{2,4}[a-z]?)?)\]')
yearkey=re.compile(r'(?<!\w)[A-ZÀ-Ö]{2,8}\d{2,4}[a-z]?(?!\w)')
def norm(s):return ' '.join(re.findall(r'[a-z0-9]+',''.join(c for c in unicodedata.normalize('NFKD',s.casefold()) if not unicodedata.combining(c))))
rows=[]; cov=[]; pdfhit=[]
for src,ids in sorted(refs.items()):
 orig=R/'data/csv'/src; rep=R/'data/csv_repaired'/src; p=rep if rep.exists() else orig
 data=list(csv.DictReader(p.open(errors='replace'))); assert max(n for _,n in ids)<=len(data),(src,len(data))
 for i,n in ids:
  d=data[n-1]; strs=' | '.join(str(v) for v in d.values()); namekey=[k for k in d if k and re.search(r'(key|clef|clé|code|reference)',k,re.I)]
  # Include every row in the audit even if no key was retained by CSV parser.
  rows.append([i,src,n,';'.join(namekey),';'.join(key.findall(strs)), ';'.join(yearkey.findall(strs)),strs])
 pdf=R/'data/original/pdf'/src.replace('.csv','.pdf');
 if not pdf.exists():continue
 proc=subprocess.run(['pdftotext','-layout',str(pdf),'-'],capture_output=True,text=True,errors='replace'); assert proc.returncode==0,(pdf,proc.stderr)
 pages=proc.stdout.split('\f'); count=0
 for pn,page in enumerate(pages,1):
  lines=page.splitlines()
  for j,l in enumerate(lines):
   ks=key.findall(l); ks=[k for k in ks if any(c.isdigit() for c in k)]
   if not ks:continue
   ctx=' '.join(lines[max(0,j-1):j+3]); cn=norm(ctx); matches=[]
   for i,n in ids:
    r=q[i]; title=norm(r['title']); surnames=[norm(a.strip().split()[-1]) for a in r['authors'].split(';') if a.strip()]
    if len(title)>=8 and title in cn and any(re.search(r'\b'+re.escape(sn)+r'\b',cn) for sn in surnames if sn):matches.append(i)
   pdfhit.append([src,pn,j+1,';'.join(ks),';'.join(map(str,sorted(set(matches)))),ctx[:1000]]);count+=1
 cov.append([src,len(ids),len(data),str(p),len(pages),count])
# Full bibliography external original already stored and verified by earlier 072/379.
b=Path('../bib-379-barbenchon-original/Agregation.pdf');assert hashlib.sha256(b.read_bytes()).hexdigest()=='dfffd5eed2c02dbe3f0a9bb93a135463d3784e5038d1505b6863328b075c785c'
pages=subprocess.run(['pdftotext','-layout','-f','524',str(b),'-'],capture_output=True,text=True,check=True).stdout.split('\f'); full=[]
for pn,page in enumerate(pages,524):
 lines=page.splitlines(); starts=[j for j,l in enumerate(lines) if re.match(r'^\s*\[[A-Z][A-Za-z0-9]+\]',l)]
 for k,j in enumerate(starts):
  entry=' '.join(lines[j:starts[k+1] if k+1<len(starts) else len(lines)]); full.append([pn,key.findall(lines[j])[0], ' '.join(entry.split())])
for path,header,body in [('380_key_csv.tsv',['book_id','source','row','field_names','bracket_keys','year_keys','raw_fields'],rows),('380_key_pdf.tsv',['source','page','line','keys','possible_ids','context'],pdfhit),('380_key_coverage.tsv',['source','projected_refs','csv_rows','csv_path','pdf_pages','key_lines'],cov),('380_key_full_barbenchon.tsv',['pdf_page','key','reference'],full)]:
 with (R/'logs/metadata'/path).open('w') as f:w=csv.writer(f,delimiter='\t');w.writerow(header);w.writerows(body)
print('HOLD',len(q),'projected_refs',len(rows),'source_files',len(refs),'PDF_sources',len(cov),'CSV_bracket_rows',sum(bool(r[4]) for r in rows),'CSV_yearkey_rows',sum(bool(r[5]) for r in rows),'reference_fields',sum(bool(r[3]) for r in rows),'PDF_key_lines',len(pdfhit),'PDF_matched',sum(bool(r[4]) for r in pdfhit),'full_barbenchon_keys',len(full))
for r in cov:
 if r[-1]:print('KEY_SOURCE',r)
for r in rows:
 if r[3] or r[4] or r[5]:print('CSV_KEY', *r)
