LOCK TABLE book_record, book_source, book_author, book_availability, dependency, import_row IN SHARE ROW EXCLUSIVE MODE;
CREATE TABLE IF NOT EXISTS editorial_reference_archive (
    retired_book_id bigint PRIMARY KEY,
    source_id uuid NOT NULL REFERENCES import_row(import_row_id) ON DELETE RESTRICT,
    target_book_ids bigint[] NOT NULL,
    original_book jsonb NOT NULL,
    original_processing_notes text,
    decision text NOT NULL,
    CHECK (cardinality(target_book_ids) >= 2)
);
CREATE TEMP TABLE ramis_inventory_before ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE ramis_dependencies_before ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE ramis_links_expected ON COMMIT DROP AS TABLE book_source;
DO $$
DECLARE src uuid; original jsonb; msg constant text :=
    'Décision éditoriale : cette citation abrégée vise les deux ouvrages, le cours d’algèbre (2389) et le recueil d’exercices (2396). La source ne précise aucune édition.';
BEGIN
 SELECT c.import_row_id,r.raw_data INTO STRICT src,original
 FROM import_book_candidate c JOIN import_row r USING(import_row_id)
 WHERE c.source_filename='agreg-maths.fr__livres.csv' AND c.source_row_number=138;
 IF original->>'author' IS DISTINCT FROM 'Ramis' OR original->>'title' IS DISTINCT FROM 'Algèbre'
 OR NOT EXISTS (SELECT 1 FROM book_record WHERE book_id=138 AND title='Algèbre' AND unresolved_authors='Ramis')
 OR NOT EXISTS (SELECT 1 FROM book_record WHERE book_id=2389
     AND title='Cours de mathématiques spéciales : Volume 1 : Algèbre' AND publisher='Masson' AND publication_year=1989)
 OR NOT EXISTS (SELECT 1 FROM book_record WHERE book_id=2396
     AND title='Exercices avec solutions : CPGE : tome 3 : Algèbre' AND publisher='Masson' AND publication_year=1988)
 OR (SELECT array_agg(book_id ORDER BY book_id) FROM book_source WHERE import_row_id=src) IS DISTINCT FROM ARRAY[138]::bigint[]
 OR (SELECT count(*) FROM book_source WHERE book_id=138)<>1
 OR EXISTS (SELECT 1 FROM book_author WHERE book_id=138)
 OR EXISTS (SELECT 1 FROM book_availability WHERE book_id=138)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id=138 OR prerequisite_id=138)
 THEN RAISE EXCEPTION 'Ramis review preconditions differ from the inspected citation and catalogue'; END IF;

 INSERT INTO editorial_reference_archive
 SELECT 138,src,ARRAY[2389,2396]::bigint[],to_jsonb(b),r.processing_notes,msg
 FROM book_record b CROSS JOIN import_row r WHERE b.book_id=138 AND r.import_row_id=src;
 INSERT INTO book_source VALUES (2389,src),(2396,src);
 DELETE FROM book_source WHERE book_id=138 AND import_row_id=src;
 DELETE FROM book_record WHERE book_id=138;
 UPDATE import_row SET processing_notes=concat_ws(E'\n',nullif(processing_notes,''),msg) WHERE import_row_id=src;

 DELETE FROM ramis_links_expected WHERE book_id=138 AND import_row_id=src;
 INSERT INTO ramis_links_expected VALUES (2389,src),(2396,src);
 IF (SELECT raw_data FROM import_row WHERE import_row_id=src) IS DISTINCT FROM original
 OR EXISTS ((TABLE book_source EXCEPT ALL TABLE ramis_links_expected)
            UNION ALL (TABLE ramis_links_expected EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE ramis_inventory_before)
            UNION ALL (TABLE ramis_inventory_before EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE ramis_dependencies_before)
            UNION ALL (TABLE ramis_dependencies_before EXCEPT ALL TABLE dependency))
 THEN RAISE EXCEPTION 'Unexpected change to source links, holdings, or dependencies'; END IF;
END $$;
