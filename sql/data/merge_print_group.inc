-- Steps 26–70. Each print_group row describes one reviewed edition and its evidence.
-- Keep the original citations and the single holding, including when its book retires.
LOCK TABLE book_record, book_author, book_source, book_availability, dependency,
           import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;

DO $$
DECLARE
    plan print_group%ROWTYPE;
    members bigint[];
BEGIN
    SELECT * INTO STRICT plan FROM print_group;
    members := array_prepend(plan.keep_id, plan.retired_ids);

    IF (SELECT count(*) FROM book
        WHERE book_id = ANY(members) AND authors = plan.credit
          AND publisher = ANY(plan.publishers)
          AND regexp_replace(lower(title),'[^[:alnum:]]','','g') = plan.title_key
          AND volume IS NULL AND edition_label IS NULL
          AND isbn IS NOT DISTINCT FROM CASE WHEN book_id = plan.keep_id THEN plan.old_isbn END
          AND publication_year IS NOT DISTINCT FROM CASE WHEN book_id = plan.keep_id THEN plan.old_year END
       ) <> cardinality(members)
    OR (SELECT count(*) FROM book_author WHERE book_id = ANY(members))
       <> cardinality(members) * cardinality(plan.author_ids)
    OR EXISTS (SELECT FROM book_author WHERE book_id = ANY(members)
               AND author_id IS DISTINCT FROM plan.author_ids[position])
    OR (SELECT count(*) FROM book_source WHERE book_id = ANY(members)) <> plan.citations
    OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id = ANY(members)) <> plan.citations
    OR (SELECT count(*) FROM book_availability WHERE book_id = ANY(members)) <> 1
    OR NOT EXISTS (SELECT FROM book_availability WHERE book_id = plan.holder AND book_id = ANY(members)
                   AND location_id = 1 AND copies = plan.copies)
    OR EXISTS (SELECT FROM dependency WHERE book_id = ANY(members) OR prerequisite_id = ANY(members))
    THEN
        RAISE EXCEPTION 'Unexpected print group or related records for %', plan.keep_id;
    END IF;

    CREATE TEMP TABLE expected_sources ON COMMIT DROP AS TABLE book_source;
    CREATE TEMP TABLE expected_holdings ON COMMIT DROP AS TABLE book_availability;
    CREATE TEMP TABLE other_books ON COMMIT DROP AS
        SELECT * FROM book_record WHERE NOT (book_id = ANY(members));
    CREATE TEMP TABLE expected_authors ON COMMIT DROP AS
        SELECT * FROM book_author WHERE NOT (book_id = ANY(plan.retired_ids));
    CREATE TEMP TABLE original_dependencies ON COMMIT DROP AS TABLE dependency;
    CREATE TEMP TABLE original_imports ON COMMIT DROP AS TABLE import_row;

    INSERT INTO editorial_book_merge_archive
    SELECT r.book_id, plan.keep_id, to_jsonb(r),
           (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id = r.book_id),
           (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id = r.book_id),
           plan.reason
    FROM book_record r WHERE r.book_id = ANY(plan.retired_ids);

    UPDATE expected_sources SET book_id = plan.keep_id WHERE book_id = ANY(plan.retired_ids);
    UPDATE book_source SET book_id = plan.keep_id WHERE book_id = ANY(plan.retired_ids);
    IF plan.holder <> plan.keep_id THEN
        UPDATE expected_holdings SET book_id = plan.keep_id WHERE book_id = plan.holder;
        UPDATE book_availability SET book_id = plan.keep_id WHERE book_id = plan.holder;
    END IF;
    UPDATE book_record SET title = coalesce(plan.new_title, title),
                           publication_year = coalesce(plan.new_year, publication_year),
                           edition_label = coalesce(plan.new_edition, edition_label),
                           isbn = coalesce(plan.new_isbn, isbn),
                           notes = concat_ws(E'\n', notes, plan.note)
    WHERE book_id = plan.keep_id;
    DELETE FROM book_record WHERE book_id = ANY(plan.retired_ids);

    IF EXISTS (TABLE book_source EXCEPT ALL TABLE expected_sources)
    OR EXISTS (TABLE expected_sources EXCEPT ALL TABLE book_source)
    OR EXISTS (TABLE book_availability EXCEPT ALL TABLE expected_holdings)
    OR EXISTS (TABLE expected_holdings EXCEPT ALL TABLE book_availability)
    OR EXISTS (TABLE dependency EXCEPT ALL TABLE original_dependencies)
    OR EXISTS (TABLE original_dependencies EXCEPT ALL TABLE dependency)
    OR EXISTS (TABLE import_row EXCEPT ALL TABLE original_imports)
    OR EXISTS (TABLE original_imports EXCEPT ALL TABLE import_row)
    OR EXISTS (TABLE book_author EXCEPT ALL TABLE expected_authors)
    OR EXISTS (TABLE expected_authors EXCEPT ALL TABLE book_author)
    OR EXISTS (SELECT * FROM book_record WHERE book_id <> plan.keep_id EXCEPT ALL TABLE other_books)
    OR EXISTS (TABLE other_books EXCEPT ALL SELECT * FROM book_record WHERE book_id <> plan.keep_id)
    THEN
        RAISE EXCEPTION 'Merge into % changed protected records', plan.keep_id;
    END IF;
END $$;
