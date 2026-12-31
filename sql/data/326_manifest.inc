-- psql, from the repository root. Shared by preview, apply and guarded undo.
SET LOCAL search_path = pg_catalog, public, pg_temp;
SET LOCAL lock_timeout = '5s';
SET LOCAL TIME ZONE 'UTC';
\set csv_hash `sha256sum data/review/ouvrages-candidats-325.csv`
CREATE TEMP TABLE batch_326 (LIKE public.import_batch) ON COMMIT DROP;
INSERT INTO pg_temp.batch_326 (batch_id,source_filename,source_format,source_description,
                              file_checksum,imported_at,batch_status)
SELECT id, 'ouvrages-candidats-325.csv', 'CSV',
       '326 · Six imprimés de confiance forte sur dix candidats. Éditions choisies hors Draw.io.',
       split_part(:'csv_hash',' ',1), current_timestamp, 'IMPORTED'
FROM (VALUES ('ce024326-c386-43fb-b64d-13e54b804326'::uuid)) batch(id);

CREATE TEMP TABLE csv_326 (
 n integer GENERATED ALWAYS AS IDENTITY,
 repere text NOT NULL, domaine text NOT NULL, titre_drawio text NOT NULL, auteurs_drawio text NOT NULL,
 titre_candidat text NOT NULL, auteurs_candidats text NOT NULL, editeur text NOT NULL, annee text NOT NULL,
 nature_annee text NOT NULL, edition text NOT NULL, isbn_13 text NOT NULL, isbn_10 text NOT NULL,
 langue text NOT NULL, support text NOT NULL, choix_edition text NOT NULL, edition_indiquee_dans_drawio text NOT NULL,
 confiance_oeuvre text NOT NULL, variantes_et_distinctions text NOT NULL, incertitude text NOT NULL, controle_catalogue text NOT NULL,
 source_edition text NOT NULL, source_complementaire text NOT NULL, source_distinction text NOT NULL, statut_catalogue text NOT NULL,
 id_drawio text NOT NULL, id_parent text NOT NULL, source_drawio text NOT NULL, source_revue text NOT NULL,
 source_filtre text NOT NULL, date_verification text NOT NULL
) ON COMMIT DROP;
\copy pg_temp.csv_326 (repere,domaine,titre_drawio,auteurs_drawio,titre_candidat,auteurs_candidats,editeur,annee,nature_annee,edition,isbn_13,isbn_10,langue,support,choix_edition,edition_indiquee_dans_drawio,confiance_oeuvre,variantes_et_distinctions,incertitude,controle_catalogue,source_edition,source_complementaire,source_distinction,statut_catalogue,id_drawio,id_parent,source_drawio,source_revue,source_filtre,date_verification) FROM 'data/review/ouvrages-candidats-325.csv' WITH (FORMAT csv, HEADER, DELIMITER ';', ENCODING 'UTF8')

DO $$
BEGIN
 IF current_setting('server_version_num')::int / 10000 <> 17
 OR current_setting('session_replication_role') = 'replica'
 OR (SELECT file_checksum FROM pg_temp.batch_326) IS DISTINCT FROM
    '7023db22af59fa1c191b086e6d9a9da7cfe661a1c2220e2eece49bda736809e7'
 OR (SELECT count(*) FROM pg_temp.csv_326) <> 10
 OR (SELECT array_agg(repere ORDER BY n) FROM pg_temp.csv_326 WHERE confiance_oeuvre='Forte')
    IS DISTINCT FROM ARRAY['Z51','Z52','Z55','Z57','L2','L3']
 THEN RAISE EXCEPTION '326: unexpected environment or CSV'; END IF;
END $$;

LOCK TABLE public.book_record, public.authors, public.book_author, public.import_batch,
 public.import_row, public.book_source, public.book_availability, public.dependency
 IN SHARE ROW EXCLUSIVE MODE;

-- Use the batch timestamp when checking an existing import, including all six row timestamps.
UPDATE pg_temp.batch_326 b SET imported_at=i.imported_at
FROM public.import_batch i WHERE i.batch_id=b.batch_id;
CREATE TEMP TABLE rows_326 (LIKE public.import_row) ON COMMIT DROP;
INSERT INTO pg_temp.rows_326 (import_row_id,batch_id,source_row_number,raw_data,processing_status,created_at)
SELECT ('ce024326-c386-43fb-b64d-' || lpad(c.n::text,12,'0'))::uuid,
       b.batch_id, c.n, to_jsonb(c)-'n', 'IMPORTED', b.imported_at
FROM pg_temp.csv_326 c CROSS JOIN pg_temp.batch_326 b WHERE c.confiance_oeuvre='Forte';

CREATE TEMP TABLE books_326 (LIKE public.book_record) ON COMMIT DROP;
INSERT INTO pg_temp.books_326 (book_id,title,publisher,edition_label,publication_year,
                               language,isbn,subject,notes,additional_authors)
SELECT 3204+row_number() OVER (ORDER BY n), titre_candidat, editeur,
       CASE WHEN repere='L2' THEN edition ELSE edition || ' édition' END,
       annee::integer, langue, isbn_13, domaine,
       concat('[326 ',repere,'] ',nature_annee,'. ISBN-10: ',isbn_10), false
FROM pg_temp.csv_326 WHERE confiance_oeuvre='Forte';

CREATE TEMP TABLE sources_326 (LIKE public.book_source) ON COMMIT DROP;
INSERT INTO pg_temp.sources_326 (book_id,import_row_id)
SELECT b.book_id,r.import_row_id FROM pg_temp.books_326 b
JOIN pg_temp.rows_326 r ON r.raw_data->>'isbn_13'=b.isbn;

-- Ordered credits of the printed editions, including the two distinct Lays.
CREATE TEMP TABLE credits_326 ON COMMIT DROP AS
SELECT * FROM (VALUES
 (3205,1,1233,'Gilbert','STRANG'),
 (3206,1,1234,'David C.','LAY'),
 (3206,2,1235,'Steven R.','LAY'),
 (3206,3,1236,'Judi J.','MCDONALD'),
 (3207,1,1237,'William E.','BOYCE'),
 (3207,2,1238,'Richard C.','DIPRIMA'),
 (3208,1,1239,'R. Kent','NAGLE'),
 (3208,2,1240,'Edward B.','SAFF'),
 (3208,3,1241,'Arthur David','SNIDER'),
 (3209,1,1242,'Stanley J.','FARLOW'),
 (3210,1,1243,'Walter A.','STRAUSS')
) c(book_id,position,author_id,first_name,last_name);
CREATE TEMP TABLE authors_326 (LIKE public.authors) ON COMMIT DROP;
INSERT INTO pg_temp.authors_326 (author_id,first_name,last_name)
SELECT author_id,first_name,last_name FROM pg_temp.credits_326;
CREATE TEMP TABLE links_326 (LIKE public.book_author) ON COMMIT DROP;
INSERT INTO pg_temp.links_326 (book_id,author_id,position)
SELECT book_id,author_id,position FROM pg_temp.credits_326;
