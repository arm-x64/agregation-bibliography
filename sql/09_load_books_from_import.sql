-- ============================================================
-- 09_load_books_from_import.sql
-- Turns unmapped staging rows into books (and availability rows).
-- Safe to re-run: only PENDING rows without a book_source entry are
-- processed.
--
-- Rules:
--   * a row without a title becomes REVIEW_REQUIRED;
--   * a row from a file linked to a location (location.source_filename)
--     is a holdings list. Its title may list volumes separated by an
--     em dash ("Series — Tome 1 — Tome 2") and its copy column holds one
--     number per volume ("3ex.; 1ex."). One book is created per volume,
--     with its own copy count at that location. If the number of volumes
--     and counts differ, the row becomes REVIEW_REQUIRED and nothing is
--     guessed. No count at all gives copies = NULL (listed, count unknown);
--   * otherwise a row whose normalised ISBN already belongs to a book is
--     linked to that book, and any other row creates a new book. Books
--     are never merged on title alone.
-- To skip a row, set its processing_status to 'IGNORED' beforehand.
-- Rows needing review: diagnostics/review_import_mismatches.sql
-- ============================================================

DO $$
DECLARE
    rec RECORD;
    holdings_location_id BIGINT;
    parts TEXT[];
    copy_counts INTEGER[];
    volume_count INTEGER;
    i INTEGER;
    clean_isbn TEXT;
    clean_year INTEGER;
    target_book_id BIGINT;
BEGIN
    FOR rec IN
        SELECT c.*
        FROM import_book_candidate c
        WHERE c.processing_status = 'PENDING'
          AND NOT EXISTS (
              SELECT 1 FROM book_source s
              WHERE s.import_row_id = c.import_row_id
          )
        ORDER BY c.source_filename, c.source_row_number
    LOOP
        SELECT l.location_id INTO holdings_location_id
        FROM location l
        WHERE l.source_filename = rec.source_filename;

        IF holdings_location_id IS NOT NULL THEN
            -- chr(8212) is the em dash separating volumes
            parts := regexp_split_to_array(
                btrim(coalesce(rec.title_raw, '')),
                '\s+' || chr(8212) || '\s+'
            );
        ELSE
            parts := ARRAY[btrim(coalesce(rec.title_raw, ''))];
        END IF;

        IF NULLIF(parts[1], '') IS NULL THEN
            UPDATE import_row
            SET processing_status = 'REVIEW_REQUIRED',
                processing_notes = 'Missing title'
            WHERE import_row_id = rec.import_row_id;
            CONTINUE;
        END IF;

        volume_count := GREATEST(array_length(parts, 1) - 1, 1);

        SELECT coalesce(array_agg((m.x)[1]::INTEGER ORDER BY m.n), '{}')
        INTO copy_counts
        FROM regexp_matches(
            coalesce(rec.copy_count_raw, ''), '(\d+)\s*ex', 'g'
        ) WITH ORDINALITY AS m(x, n);

        IF holdings_location_id IS NOT NULL
           AND cardinality(copy_counts) > 0
           AND cardinality(copy_counts) <> volume_count THEN
            UPDATE import_row
            SET processing_status = 'REVIEW_REQUIRED',
                processing_notes = format(
                    '%s volume(s) in the title but %s copy count(s)',
                    volume_count, cardinality(copy_counts)
                )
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

        FOR i IN 1..volume_count LOOP
            target_book_id := NULL;

            IF clean_isbn IS NOT NULL AND volume_count = 1 THEN
                SELECT b.book_id INTO target_book_id
                FROM book b
                WHERE b.isbn = clean_isbn
                ORDER BY b.book_id
                LIMIT 1;
            END IF;

            IF target_book_id IS NULL THEN
                INSERT INTO book (
                    title, volume, authors, publisher, edition_label,
                    publication_year, isbn, subject
                )
                VALUES (
                    parts[1],
                    CASE WHEN array_length(parts, 1) > 1 THEN parts[i + 1] END,
                    NULLIF(btrim(rec.author_raw), ''),
                    NULLIF(btrim(rec.publisher_raw), ''),
                    NULLIF(btrim(rec.edition_raw), ''),
                    clean_year,
                    clean_isbn,
                    NULLIF(btrim(rec.subject_raw), '')
                )
                RETURNING book_id INTO target_book_id;
            END IF;

            INSERT INTO book_source (book_id, import_row_id)
            VALUES (target_book_id, rec.import_row_id)
            ON CONFLICT DO NOTHING;

            IF holdings_location_id IS NOT NULL THEN
                INSERT INTO book_availability (book_id, location_id, copies)
                VALUES (
                    target_book_id,
                    holdings_location_id,
                    CASE WHEN cardinality(copy_counts) > 0 THEN copy_counts[i] END
                )
                ON CONFLICT (book_id, location_id) DO NOTHING;
            END IF;
        END LOOP;

        UPDATE import_row
        SET processing_status = 'IMPORTED'
        WHERE import_row_id = rec.import_row_id;
    END LOOP;
END;
$$;

SELECT
    processing_status,
    COUNT(*) AS rows
FROM import_row
GROUP BY processing_status
ORDER BY processing_status;
