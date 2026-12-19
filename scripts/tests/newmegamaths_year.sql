-- Test fixture only. Use sql/data/06_resolve_missing_titles.sql for the catalog.
-- MégaMaths PDF entry 83 wraps after CAPES. Keep both raw rows as evidence.
-- Run after 09_load_books_from_import.sql. A reviewed continuation is skipped.
DO $$
DECLARE
    continuation record;
    target bigint;
BEGIN
    FOR continuation IN
        SELECT r.import_row_id, r.batch_id
        FROM import_row r JOIN import_batch b USING (batch_id)
        WHERE b.source_filename = 'sites.google.com__view__newmegamaths__agregation.csv'
          AND r.source_row_number = 117
          AND r.processing_status = 'REVIEW_REQUIRED'
          AND r.raw_data->>'author' = '2022'
          AND coalesce(r.raw_data->>'title', '') = ''
        FOR UPDATE OF r
    LOOP
        -- Fail atomically if the preceding row has no unique matching book.
        SELECT b.book_id INTO STRICT target
        FROM import_row r JOIN book_source s USING (import_row_id)
        JOIN book b USING (book_id)
        WHERE r.batch_id = continuation.batch_id AND r.source_row_number = 116
          AND b.authors = 'J.-E. Rombaldi; O. Rodot'
          AND b.title = 'Formulaire de maths : avec résumés de cours : Licence, prépas, CAPES'
          AND (b.publication_year IS NULL OR b.publication_year = 2022)
        FOR UPDATE OF b;

        UPDATE book SET publication_year = 2022 WHERE book_id = target;
        INSERT INTO book_source (book_id, import_row_id)
        VALUES (target, continuation.import_row_id);
        UPDATE import_row SET processing_status = 'REVIEWED',
            processing_notes = concat_ws('; ', processing_notes,
                'Publication year for row 116, verified in MégaMaths PDF entry 83.')
        WHERE import_row_id = continuation.import_row_id;
    END LOOP;
END;
$$;
