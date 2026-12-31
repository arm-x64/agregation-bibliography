-- ids lists the survivor first, then retiring records in citation order.
-- The caller holds lock_edition.inc locks and supplies the exact edition predicate.
DO $$
DECLARE
    p edition_choice%ROWTYPE;
    retire bigint[];
BEGIN
    SELECT * INTO STRICT p FROM edition_choice;
    retire := p.ids[2:];
    IF current_database() <> 'zuily_merge_test' OR current_setting('server_version_num')::int/10000 <> 17
    OR (SELECT count(*) FROM book_record) <> p.total OR p.mismatch
    OR (SELECT array_agg(import_row_id ORDER BY array_position(p.ids,book_id), import_row_id)
        FROM book_source WHERE book_id = ANY(p.ids)) IS DISTINCT FROM p.citations
    OR (SELECT count(*) FROM book_availability WHERE book_id = ANY(p.ids)) <> p.holdings
    OR EXISTS(TABLE dependency) THEN
        RAISE EXCEPTION 'Unexpected baseline for edition %', p.ids;
    END IF;

    INSERT INTO editorial_book_merge_archive
    SELECT r.book_id, p.ids[1], to_jsonb(r),
           coalesce((SELECT jsonb_agg(to_jsonb(a) ORDER BY position)
                     FROM book_author a WHERE a.book_id = r.book_id), p.empty_credits),
           (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id)
            FROM book_source s WHERE s.book_id = r.book_id), p.reason
    FROM book_record r WHERE r.book_id = ANY(retire);
    UPDATE book_source SET book_id = p.ids[1] WHERE book_id = ANY(retire);
END $$;
