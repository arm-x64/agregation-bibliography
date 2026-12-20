-- Run from repository root in psql on the reviewed snapshot.
CREATE TEMP TABLE reviewed(id bigint PRIMARY KEY, credit text, evidence text);
\copy reviewed FROM 'data/review/authors/00.tsv' WITH (FORMAT csv, DELIMITER E'\t', QUOTE E'\x01')
\copy reviewed FROM 'data/review/authors/01.tsv' WITH (FORMAT csv, DELIMITER E'\t', QUOTE E'\x01')
\copy reviewed FROM 'data/review/authors/02.tsv' WITH (FORMAT csv, DELIMITER E'\t', QUOTE E'\x01')
CREATE TEMP VIEW checked AS
SELECT book_id,authors,credit, evidence,
 CASE WHEN authors IS NULL THEN 'missing'
 WHEN credit='?' THEN 'unresolved'
 WHEN credit IS DISTINCT FROM authors THEN 'drift'
 WHEN authors LIKE '% et al.' THEN 'partial list'
 ELSE 'named' END AS status
FROM book FULL JOIN reviewed ON id=book_id;
SELECT status,count(*) FROM checked GROUP BY status ORDER BY status;
CREATE TEMP VIEW parts AS
SELECT book_id,ord,name,
 regexp_match(name, '^([[:upper:]][[:alpha:].’''-]*(?: [[:upper:]][[:lower:].’''-][[:alpha:].’''-]*)*) ([[:upper:]’''-]+(?: [[:upper:]’''-]+)*)( Jr[.])?$') AS fields
FROM checked CROSS JOIN LATERAL
 unnest(string_to_array(regexp_replace(authors,' et al[.]$',''),'; ')) WITH ORDINALITY p(name,ord)
WHERE status IN ('named','partial list');
SELECT DISTINCT name FROM parts WHERE fields IS NULL;
