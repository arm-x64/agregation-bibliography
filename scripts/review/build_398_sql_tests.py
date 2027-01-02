from pathlib import Path
import csv,hashlib
rows=list(csv.DictReader(Path('data/review/editions-398.csv').open()))
fields=rows[0].keys()
hash_=hashlib.sha256('\n'.join('\t'.join(r[k] for k in fields) for r in rows).encode()).hexdigest()
isbn_new=[r for r in rows if not r['isbn'] and r['proposed_isbn']]; assert len(isbn_new)==1 and isbn_new[0]['book_id']=='2899' and isbn_new[0]['proposed_isbn']=='9782903594121'
n=len(rows); years=sum(not r['publication_year'] and bool(r['proposed_publication_year']) for r in rows); eds=sum(not r['edition_label'] and bool(r['proposed_edition_label']) for r in rows)
fixture=str(rows[0]['book_id'])
def cp(src,dest=None):
    text=Path(src).read_text().replace('384','398').replace('342','398').replace('375','398')
    return text
def save(p,t): Path(p).write_text(t)
for tail in ['sql','preview.sql','undo.sql']:
    suffix='.'+tail if tail=='sql' else '_'+tail
    save('sql/data/398_metadata'+suffix,cp('sql/data/384_metadata'+suffix))
inc=cp('sql/data/384_metadata.inc')
inc=inc.replace('<> 1\n','<> '+str(n)+'\n',1).replace('publication_year IS NULL AND proposed_publication_year IS NOT NULL) <> 0','publication_year IS NULL AND proposed_publication_year IS NOT NULL) <> '+str(years)).replace('edition_label IS NULL AND proposed_edition_label IS NOT NULL) <> 0','edition_label IS NULL AND proposed_edition_label IS NOT NULL) <> '+str(eds))
inc=inc.replace(" OR (SELECT count(*) FROM pg_temp.metadata_398 WHERE publisher IS NULL) <> 0\n",'')
inc=inc.replace('203f4f62caa91291092de19d433645c2095c0c8ac0f36ab6d5579e8cb5fc385c',hash_)
# cp blanket replacements can modify hash; explicit regex safer.
import re
inc=re.sub(r"IS DISTINCT FROM '[a-f0-9]{64}'","IS DISTINCT FROM '"+hash_+"'",inc)
inc=inc.replace('subject text NOT NULL','subject text').replace("coalesce(isbn,''),subject,coalesce(proposed_isbn,'')","coalesce(isbn,''),coalesce(subject,''),coalesce(proposed_isbn,'')")
inc=inc.replace('IF changed <> 1 OR','IF changed <> '+str(n)+' OR')
# Target only intended columns. ISBN remains an exact predicate, never SET.
# Mixed-field checkpoint preserves old ISBNs and updates only one reviewed ISBN.
save('sql/data/398_metadata.inc',inc)
t=cp('scripts/tests/384_metadata.sql').replace('FROM expected_metadata_398) <> 1','FROM expected_metadata_398) <> '+str(n)).replace('isbn IS NULL) <> 1525','isbn IS NULL) <> 1524').replace('publication_year IS NULL) <> 1328','publication_year IS NULL) <> '+str(1094-years)).replace('edition_label IS NULL) <> 1960','edition_label IS NULL) <> '+str(1876-eds))
save('scripts/tests/398_metadata.sql',t)
t=cp('scripts/tests/384_non_metadata.sql')
a=t.index('SELECT CASE'); z=t.index('FROM public.book',a)
t=t[:a]+"""SELECT to_jsonb(b)
 - CASE WHEN m.isbn IS DISTINCT FROM m.proposed_isbn THEN ARRAY['isbn'] ELSE ARRAY[]::text[] END
 - CASE WHEN m.publication_year IS DISTINCT FROM m.proposed_publication_year THEN ARRAY['publication_year'] ELSE ARRAY[]::text[] END
 - CASE WHEN m.edition_label IS DISTINCT FROM m.proposed_edition_label THEN ARRAY['edition_label'] ELSE ARRAY[]::text[] END
"""+t[z:]
save('scripts/tests/398_non_metadata.sql',t)
t=cp('scripts/tests/384_metadata_reject.sql')
t=t.replace("-- ISBN-10 equivalent of newly proposed 9783540314219 (normalized stem).","-- ISBN-10 equivalent of newly assigned 9782903594121 (normalized stem).").replace("SET isbn='3540314210' WHERE book_id=3","SET isbn='2903594120' WHERE book_id=3")
save('scripts/tests/398_metadata_reject.sql',t.replace('1162',fixture))
save('scripts/tests/398_metadata_publisher_reject.sql',cp('scripts/tests/384_metadata_publisher_reject.sql').replace('1162',fixture))
t=Path('scripts/bash/restore_384_metadata_test.sh').read_text().replace('384','398').replace('55953','55975').replace('2320-383','2320-397').replace('== 1 ]]','== '+str(n)+' ]]').replace('1 ISBN additions only',f'{years} publication years and {eds} edition labels, one ISBN addition')
save('scripts/bash/restore_398_metadata_test.sh',t)
print(n,years,eds,hash_)
