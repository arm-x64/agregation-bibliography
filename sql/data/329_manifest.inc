-- Reuse the SHA-pinned reader and table locks. 326_manifest only stages temp tables.
\ir 326_manifest.inc
\set review_hash `sha256sum data/review/editions-329.csv`
CREATE TEMP TABLE review_329 (
 position_329 integer GENERATED ALWAYS AS IDENTITY,
 repere text PRIMARY KEY, ligne_325 text NOT NULL, id_drawio text NOT NULL,
 isbn_13 text UNIQUE NOT NULL, choix text NOT NULL, source text NOT NULL,
 controle text NOT NULL, distinction text NOT NULL
) ON COMMIT DROP;
\copy pg_temp.review_329 (repere,ligne_325,id_drawio,isbn_13,choix,source,controle,distinction) FROM 'data/review/editions-329.csv' WITH (FORMAT csv, HEADER, DELIMITER ';', ENCODING 'UTF8')

CREATE TEMP TABLE batch_329 (LIKE public.import_batch) ON COMMIT DROP;
INSERT INTO pg_temp.batch_329 (batch_id,source_filename,source_format,source_description,
                              file_checksum,imported_at,batch_status)
VALUES ('ce024329-c386-43fb-b64d-13e54b804329','editions-329.csv','CSV',
        '329 · Imprimés choisis hors diagramme. Renvois aux lignes 1, 6, 9 et 10 de ouvrages-candidats-325.csv.',
        split_part(:'review_hash',' ',1),current_timestamp,'IMPORTED');
DO $$
BEGIN
 IF (SELECT file_checksum FROM pg_temp.batch_329) IS DISTINCT FROM
    'f90660c9b77944e38058b276a9fe19f83f2152ef81f5af0702a56d1b2167511e'
 OR (SELECT array_agg(repere ORDER BY position_329)
     FROM pg_temp.review_329 JOIN pg_temp.csv_326 USING (repere,id_drawio,isbn_13)
     WHERE n::text=ligne_325 AND edition_indiquee_dans_drawio='Non')
    IS DISTINCT FROM ARRAY['Z50','Z58','L4','L6']
 THEN RAISE EXCEPTION '329: review or cross-reference mismatch'; END IF;
END $$;

UPDATE pg_temp.batch_329 b SET imported_at=i.imported_at
FROM public.import_batch i WHERE i.batch_id=b.batch_id;
CREATE TEMP TABLE rows_329 (LIKE public.import_row) ON COMMIT DROP;
INSERT INTO pg_temp.rows_329 (import_row_id,batch_id,source_row_number,raw_data,processing_status,
                              processing_notes,created_at)
SELECT ('ce024329-c386-43fb-b64d-' || lpad(r.position_329::text,12,'0'))::uuid,
       b.batch_id, r.position_329, to_jsonb(r)-'position_329','IMPORTED',
       concat('325 · ',c.titre_drawio,' / ',c.auteurs_drawio,' — ',c.source_drawio),b.imported_at
FROM pg_temp.review_329 r JOIN pg_temp.csv_326 c USING (repere) CROSS JOIN pg_temp.batch_329 b;

CREATE TEMP TABLE books_329 (LIKE public.book_record) ON COMMIT DROP;
INSERT INTO pg_temp.books_329 (book_id,title,publisher,edition_label,publication_year,
                               language,isbn,subject,notes,additional_authors)
SELECT 3210+position_329,titre_candidat,editeur,edition || ' édition',annee::integer,
       langue,isbn_13,domaine,concat('[329 ',repere,'] Édition non précisée dans le diagramme. ',choix),false
FROM pg_temp.review_329 JOIN pg_temp.csv_326 USING (repere,isbn_13);

CREATE TEMP TABLE sources_329 (LIKE public.book_source) ON COMMIT DROP;
INSERT INTO pg_temp.sources_329 (book_id,import_row_id)
SELECT b.book_id,r.import_row_id FROM pg_temp.books_329 b
JOIN pg_temp.rows_329 r ON r.raw_data->>'isbn_13'=b.isbn;

CREATE TEMP TABLE credits_329 ON COMMIT DROP AS
SELECT * FROM (VALUES
 (3211,1,1244,'Howard','ANTON'),
 (3211,2,1245,'Chris','RORRES'),
 (3212,1,1246,'Dennis G.','ZILL'),
 (3212,2,1247,'Warren S.','WRIGHT'),
 (3212,3,1248,'Michael R.','CULLEN'),
 (3213,1,1249,'Tyn','MYINT-U'),
 (3213,2,1250,'Lokenath','DEBNATH'),
 (3214,1,1251,'Mark A.','PINSKY')
) c(book_id,position,author_id,first_name,last_name);
CREATE TEMP TABLE authors_329 (LIKE public.authors) ON COMMIT DROP;
INSERT INTO pg_temp.authors_329 (author_id,first_name,last_name)
SELECT author_id,first_name,last_name FROM pg_temp.credits_329;
CREATE TEMP TABLE links_329 (LIKE public.book_author) ON COMMIT DROP;
INSERT INTO pg_temp.links_329 (book_id,author_id,position)
SELECT book_id,author_id,position FROM pg_temp.credits_329;
