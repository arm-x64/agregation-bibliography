from pathlib import Path
import csv,hashlib
rows=list(csv.DictReader(Path('data/review/editions-413.csv').open()))
fields=rows[0].keys()
hash_=hashlib.sha256('\n'.join('\t'.join(r[k] for k in fields) for r in rows).encode()).hexdigest()
n=len(rows); years=sum(not r['publication_year'] and bool(r['proposed_publication_year']) for r in rows); eds=sum(not r['edition_label'] and bool(r['proposed_edition_label']) for r in rows)
fixture=str(next((r for r in rows if r['isbn']),next(r for r in rows if r['book_id']=='1250'))['book_id'])
def cp(src,dest=None):
    text=Path(src).read_text().replace('384','413').replace('342','413').replace('375','413')
    return text
def save(p,t): Path(p).write_text(t)
for tail in ['sql','preview.sql','undo.sql']:
    suffix='.'+tail if tail=='sql' else '_'+tail
    save('sql/data/413_metadata'+suffix,cp('sql/data/384_metadata'+suffix))
inc=cp('sql/data/384_metadata.inc')
inc=inc.replace('<> 1\n','<> '+str(n)+'\n',1).replace('isbn IS NULL AND proposed_isbn IS NOT NULL) <> 1','isbn IS DISTINCT FROM proposed_isbn) <> 0').replace('publication_year IS NULL AND proposed_publication_year IS NOT NULL) <> 0','publication_year IS NULL AND proposed_publication_year IS NOT NULL) <> '+str(years)).replace('edition_label IS NULL AND proposed_edition_label IS NOT NULL) <> 0','edition_label IS NULL AND proposed_edition_label IS NOT NULL) <> '+str(eds))
inc=inc.replace(" OR (SELECT count(*) FROM pg_temp.metadata_413 WHERE publisher IS NULL) <> 0\n",'')
inc=inc.replace('203f4f62caa91291092de19d433645c2095c0c8ac0f36ab6d5579e8cb5fc385c',hash_)
# cp blanket replacements can modify hash; explicit regex safer.
import re
inc=re.sub(r"IS DISTINCT FROM '[a-f0-9]{64}'","IS DISTINCT FROM '"+hash_+"'",inc)
inc=inc.replace('subject text NOT NULL','subject text').replace("coalesce(isbn,''),subject,coalesce(proposed_isbn,'')","coalesce(isbn,''),coalesce(subject,''),coalesce(proposed_isbn,'')")
inc=inc.replace('IF changed <> 1 OR','IF changed <> '+str(n)+' OR')
# Target only intended columns. ISBN remains an exact predicate, never SET.
inc=inc.replace('SET isbn=c.new_isbn, publication_year=c.new_year, edition_label=c.new_edition','SET publication_year=c.new_year, edition_label=c.new_edition')
save('sql/data/413_metadata.inc',inc)
t=cp('scripts/tests/384_metadata.sql').replace('FROM expected_metadata_413) <> 1','FROM expected_metadata_413) <> '+str(n)).replace('isbn IS NULL) <> 1525','isbn IS NULL) <> 1524').replace('publication_year IS NULL) <> 1328','publication_year IS NULL) <> '+str(1060-years)).replace('edition_label IS NULL) <> 1960','edition_label IS NULL) <> '+str(1778-eds))
save('scripts/tests/413_metadata.sql',t)
t=cp('scripts/tests/384_non_metadata.sql')
a=t.index('SELECT CASE'); z=t.index('FROM public.book',a)
t=t[:a]+"""SELECT to_jsonb(b)
 - CASE WHEN m.publication_year IS DISTINCT FROM m.proposed_publication_year THEN ARRAY['publication_year'] ELSE ARRAY[]::text[] END
 - CASE WHEN m.edition_label IS DISTINCT FROM m.proposed_edition_label THEN ARRAY['edition_label'] ELSE ARRAY[]::text[] END
"""+t[z:]
save('scripts/tests/413_non_metadata.sql',t)
t=cp('scripts/tests/384_metadata_reject.sql')
t=t.replace("-- ISBN-10 equivalent of newly proposed 9783540314219 (normalized stem).","-- Mutated original ISBN (including NULL); batch must fail guarded predicate.").replace("SET isbn='3540314210' WHERE book_id=3","SET isbn='test-conflict' WHERE book_id="+fixture)
save('scripts/tests/413_metadata_reject.sql',t.replace('1162',fixture).replace("publisher='Vuibert'","publisher=COALESCE(publisher,'')||' [test]'"))
save('scripts/tests/413_metadata_publisher_reject.sql',cp('scripts/tests/384_metadata_publisher_reject.sql').replace('1162',fixture).replace("publisher='Vuibert'","publisher=COALESCE(publisher,'')||' [test]'"))
t=Path('scripts/bash/restore_384_metadata_test.sh').read_text().replace('384','413').replace('55953','55531').replace('2320-383','2320-412').replace("reject collision '413 metadata: ISBN collision'","reject collision '413 metadata: unexpected old values'").replace('== 1 ]]','== '+str(n)+' ]]').replace('1 ISBN additions only',f'{years} publication years and {eds} edition labels, zero ISBN changes')
save('scripts/bash/restore_413_metadata_test.sh',t)
print(n,years,eds,hash_)
