"""Generate exact H&K roster SQL from manually verified publisher data."""
import csv
from pathlib import Path
src=Path('data/review/metadata/009_hk_rosters.tsv')
rows=list(csv.DictReader(src.open(),delimiter='\t'))
def literal(v):
 return str(v) if isinstance(v,int) else "'"+v.replace("'","''")+"'"
def tuple_sql(*vals):return '('+','.join(map(literal,vals))+')'
credits=[]; targets=[]
for r in rows:
 id=int(r['book_id']);names=[x.split('|') for x in r['authors'].split(';')]
 assert names.count(['Antoine','BARRIER'])==1
 targets.append(tuple_sql(id,r['title'],r['isbn'],int(r['year']),names.index(['Antoine','BARRIER'])+1))
 for pos,(first,last) in enumerate(names,1):credits.append(tuple_sql(id,pos,first,last))
s="""BEGIN;
CREATE TEMP TABLE roster_target(id bigint PRIMARY KEY,title text,isbn text,year int,barrier_position int) ON COMMIT DROP;
INSERT INTO roster_target VALUES
"""+',\n'.join(targets)+""";
CREATE TEMP TABLE roster_credit(id bigint,position int,first_name text,last_name text,PRIMARY KEY(id,position)) ON COMMIT DROP;
INSERT INTO roster_credit VALUES
"""+',\n'.join(credits)+""";
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_authors ON COMMIT DROP AS SELECT * FROM authors;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1139 OR (SELECT count(*) FROM book_author)<>3504 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF NOT EXISTS(SELECT FROM authors WHERE author_id=67 AND first_name='Antoine' AND last_name='BARRIER' AND suffix IS NULL) THEN RAISE EXCEPTION 'Original authority changed'; END IF;
 IF EXISTS(SELECT FROM roster_target v LEFT JOIN book_record b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.isbn IS DISTINCT FROM v.isbn OR b.publication_year IS DISTINCT FROM v.year OR b.publisher IS DISTINCT FROM 'H&K' OR NOT b.additional_authors OR b.unresolved_authors IS NOT NULL OR (SELECT count(*) FROM book_author a WHERE a.book_id=v.id)<>1 OR NOT EXISTS(SELECT FROM book_author a WHERE a.book_id=v.id AND a.author_id=67 AND a.position=1)) THEN RAISE EXCEPTION 'Roster precondition failed'; END IF;
 IF EXISTS(SELECT FROM roster_credit v WHERE (SELECT count(*) FROM authors a WHERE a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL)>1) THEN RAISE EXCEPTION 'Exact-author ambiguity'; END IF;
END $$;
CREATE TEMP TABLE new_author ON COMMIT DROP AS
SELECT DISTINCT v.first_name,v.last_name FROM roster_credit v WHERE NOT EXISTS(SELECT FROM authors a WHERE a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL);
DO $$
BEGIN
 IF EXISTS(SELECT FROM new_author n JOIN authors a ON lower(translate(a.last_name,'ÉÈÊËÀÂÄÎÏÔÖÙÛÜÇ','EEEEAAA IIOOUUUC'))=lower(translate(n.last_name,'ÉÈÊËÀÂÄÎÏÔÖÙÛÜÇ','EEEEAAA IIOOUUUC')) AND lower(left(a.first_name,1))=lower(left(n.first_name,1))) THEN RAISE EXCEPTION 'Possible existing author authority'; END IF;
END $$;
CREATE TEMP TABLE inserted_authors (LIKE authors INCLUDING DEFAULTS) ON COMMIT DROP;
WITH ins AS (INSERT INTO authors(first_name,last_name) SELECT first_name,last_name FROM new_author ORDER BY last_name,first_name RETURNING *) INSERT INTO inserted_authors SELECT * FROM ins;
CREATE TEMP TABLE expected_credits ON COMMIT DROP AS SELECT v.id AS book_id,a.author_id,v.position FROM roster_credit v JOIN authors a ON a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL;
DO $$
BEGIN
 IF (SELECT count(*) FROM expected_credits)<>(SELECT count(*) FROM roster_credit) THEN RAISE EXCEPTION 'Author identity resolution failed'; END IF;
END $$;
-- Preserve original book-author relationship; only its position changes to the publisher order.
UPDATE book_author a SET position=v.barrier_position FROM roster_target v WHERE a.book_id=v.id AND a.author_id=67;
INSERT INTO book_author(book_id,author_id,position) SELECT book_id,author_id,position FROM expected_credits WHERE author_id<>67;
UPDATE book_record SET additional_authors=false WHERE book_id IN (SELECT id FROM roster_target);
DO $$
BEGIN
 IF EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'additional_authors') IS DISTINCT FROM (to_jsonb(b)-'additional_authors') OR b.additional_authors IS DISTINCT FROM (s.additional_authors AND NOT EXISTS(SELECT FROM roster_target v WHERE v.id=s.book_id))) THEN RAISE EXCEPTION 'Unexpected record change'; END IF;
 IF EXISTS(SELECT * FROM old_authors EXCEPT SELECT * FROM authors) OR EXISTS(SELECT * FROM authors EXCEPT (SELECT * FROM old_authors UNION ALL SELECT * FROM inserted_authors)) THEN RAISE EXCEPTION 'Unexpected authority change'; END IF;
 IF EXISTS(SELECT book_id,author_id FROM old_credits EXCEPT SELECT book_id,author_id FROM book_author) OR EXISTS(SELECT * FROM old_credits WHERE book_id NOT IN (SELECT id FROM roster_target) EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits WHERE book_id NOT IN (SELECT id FROM roster_target) UNION ALL SELECT * FROM expected_credits)) OR EXISTS(SELECT * FROM expected_credits EXCEPT SELECT * FROM book_author) OR (SELECT count(*) FROM book_author)<>(SELECT count(*) FROM old_credits)+(SELECT count(*) FROM expected_credits)-(SELECT count(*) FROM roster_target) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t)) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT count(*) AS inserted_author_count FROM inserted_authors;
SELECT count(*) AS added_links FROM expected_credits WHERE author_id<>67;
SELECT book_id,title,authors,isbn FROM book WHERE book_id IN (SELECT id FROM roster_target) ORDER BY book_id;
COMMIT;
"""
# Accent comparison should preserve mapping length and match all common accent variants.
s=s.replace('EEEEAAA IIOOUUUC','EEEEAAAIIOOUUUC')
Path('sql/data/222_metadata_hk_rosters.sql').write_text(s)
Path('sql/data/222_metadata_hk_rosters_preview.sql').write_text(s.replace('COMMIT;','ROLLBACK;'))
print(len(rows),'records',len(credits),'total links')
