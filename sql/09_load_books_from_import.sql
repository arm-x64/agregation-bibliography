-- ============================================================
-- 06_load_books_from_import.sql
-- Turns unmapped staging rows into books. Safe to re-run: only rows
-- with book_id IS NULL and status PENDING are processed.
--
-- Rules:
--   * rows without a title are marked REVIEW_REQUIRED;
--   * a row whose normalised ISBN already belongs to a book is linked
--     to that book (the ISBN identifies an edition);
--   * otherwise a new book is created. Nothing is merged on title alone;
--     use diagnostics/find_duplicate_book_candidates.sql, then merge
--     manually (see docs/database_design.md).
-- To skip a row, set its processing_status to 'IGNORED' beforehand.
-- ============================================================

DO $$
DECLARE
    rec RECORD;
    clean_isbn TEXT;
    clean_year INTEGER;
    target_book_id BIGINT;
BEGIN
    FOR rec IN
        SELECT *
        FROM import_book_candidate
        WHERE book_id IS NULL
          AND processing_status = 'PENDING'
        ORDER BY source_filename, source_row_number
    LOOP
        IF NULLIF(btrim(rec.title_raw), '') IS NULL THEN
            UPDATE import_row
            SET processing_status = 'REVIEW_REQUIRED',
                processing_notes = 'Missing title'
            WHERE import_row_id = rec.import_row_id;
            CONTINUE;
        END IF;

        clean_isbn := NULLIF(
            upper(regexp_replace(coalesce(rec.isbn_raw, ''), '[^0-9Xx]', '', 'g')),
            ''
        );

        clean_year := substring(rec.publication_year_raw FROM '\d{4}')::INTEGER;
        IF clean_year = 0 THEN
            clean_year := NULL;
        END IF;

        target_book_id := NULL;
        IF clean_isbn IS NOT NULL THEN
            SELECT book_id INTO target_book_id
            FROM book
            WHERE isbn = clean_isbn
            ORDER BY book_id
            LIMIT 1;
        END IF;

        IF target_book_id IS NULL THEN
            INSERT INTO book (
                title, authors, publisher, edition_label,
                publication_year, isbn, subject
            )
            VALUES (
                btrim(rec.title_raw),
                NULLIF(btrim(rec.author_raw), ''),
                NULLIF(btrim(rec.publisher_raw), ''),
                NULLIF(btrim(rec.edition_raw), ''),
                clean_year,
                clean_isbn,
                NULLIF(btrim(rec.subject_raw), '')
            )
            RETURNING book_id INTO target_book_id;
        END IF;

        UPDATE import_row
        SET book_id = target_book_id,
            processing_status = 'IMPORTED'
        WHERE import_row_id = rec.import_row_id;
    END LOOP;
END;
$$;

SELECT
    processing_status,
    COUNT(*) AS rows,
    COUNT(book_id) AS rows_linked_to_a_book
FROM import_row
GROUP BY processing_status
ORDER BY processing_status;
