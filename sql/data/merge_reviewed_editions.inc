-- Within an explicit transaction, compare against the reviewed edition and source IDs.
LOCK TABLE book_record, authors, book_author, book_source, book_availability,
 dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE expected_books ON COMMIT DROP AS TABLE book_record;
CREATE TEMP TABLE expected_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE expected_credits ON COMMIT DROP AS TABLE book_author;
CREATE TEMP TABLE unchanged_inventory ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE unchanged_imports ON COMMIT DROP AS TABLE import_row;
CREATE TEMP TABLE unchanged_dependencies ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE unchanged_people ON COMMIT DROP AS TABLE authors;
CREATE TEMP VIEW reviewed_state AS
 SELECT b.book_id, jsonb_build_array(to_jsonb(b),
 (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=b.book_id),
 (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE h.book_id=b.book_id),
 (SELECT jsonb_agg(jsonb_build_array(s.import_row_id,i.raw_data) ORDER BY s.import_row_id) FROM book_source s JOIN import_row i USING(import_row_id) WHERE s.book_id=b.book_id)) AS snapshot
 FROM book b;
DO $$
DECLARE p record;
BEGIN
 SELECT * INTO STRICT p FROM merge_plan;
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>p.total OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564
 OR EXISTS(TABLE dependency)
 OR EXISTS(SELECT FROM reviewed r LEFT JOIN reviewed_state s USING(book_id) WHERE r.snapshot IS DISTINCT FROM s.snapshot)
 OR EXISTS(SELECT FROM book_availability WHERE book_id=ANY(p.retire))
 OR EXISTS(SELECT FROM unnest(p.retire) AS retired(id) WHERE
    EXISTS(SELECT author_id, position FROM book_author WHERE book_id=retired.id EXCEPT SELECT author_id, position FROM book_author WHERE book_id=p.keep)
 OR EXISTS(SELECT author_id, position FROM book_author WHERE book_id=p.keep EXCEPT SELECT author_id, position FROM book_author WHERE book_id=retired.id))
 OR (p.check_shared AND EXISTS(
    SELECT FROM book_source WHERE book_id=ANY(p.retire || ARRAY[p.keep])
    GROUP BY import_row_id HAVING count(*)>1))
 THEN RAISE EXCEPTION 'Catalog or reviewed source differs'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,p.keep,to_jsonb(r),
 (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),p.reason
 FROM book_record r WHERE r.book_id=ANY(p.retire);
 UPDATE expected_sources SET book_id=p.keep WHERE book_id=ANY(p.retire);
 DELETE FROM expected_credits WHERE book_id=ANY(p.retire);
 DELETE FROM expected_books WHERE book_id=ANY(p.retire);
 UPDATE expected_books SET publication_year=coalesce(p.yr,publication_year),isbn=coalesce(p.code,isbn),
 subject=coalesce(subject,(SELECT x.subject FROM book_record x WHERE x.book_id=ANY(p.retire) AND x.subject IS NOT NULL
                            ORDER BY CASE WHEN p.prefer_longest THEN length(x.subject) END DESC, x.book_id LIMIT 1)),
 notes=concat_ws(E'\n',notes,(SELECT string_agg(x.notes,E'\n' ORDER BY x.book_id) FROM book_record x WHERE x.book_id=ANY(p.retire)),p.reason) WHERE book_id=p.keep;
 UPDATE book_source SET book_id=p.keep WHERE book_id=ANY(p.retire);
 UPDATE book_record b SET publication_year=e.publication_year,isbn=e.isbn,subject=e.subject,notes=e.notes
 FROM expected_books e WHERE b.book_id=p.keep AND e.book_id=p.keep;
 DELETE FROM book_record WHERE book_id=ANY(p.retire);
 IF EXISTS(SELECT FROM reviewed r LEFT JOIN reviewed_state s USING(book_id)
           WHERE r.book_id<>p.keep AND r.book_id<>ALL(p.retire) AND r.snapshot IS DISTINCT FROM s.snapshot)
 THEN RAISE EXCEPTION 'Protected adjacent record changed'; END IF;
END $$;
DO $$ BEGIN
 IF EXISTS(TABLE book_record EXCEPT ALL TABLE expected_books) OR EXISTS(TABLE expected_books EXCEPT ALL TABLE book_record)
 THEN RAISE EXCEPTION 'Unexpected book_record change'; END IF;
END $$;
DO $$ BEGIN
 IF EXISTS(TABLE book_source EXCEPT ALL TABLE expected_sources) OR EXISTS(TABLE expected_sources EXCEPT ALL TABLE book_source)
 THEN RAISE EXCEPTION 'Unexpected book_source change'; END IF;
END $$;
DO $$ BEGIN
 IF EXISTS(TABLE book_author EXCEPT ALL TABLE expected_credits) OR EXISTS(TABLE expected_credits EXCEPT ALL TABLE book_author)
 THEN RAISE EXCEPTION 'Unexpected book_author change'; END IF;
END $$;
DO $$ BEGIN
 IF EXISTS(TABLE book_availability EXCEPT ALL TABLE unchanged_inventory) OR EXISTS(TABLE unchanged_inventory EXCEPT ALL TABLE book_availability)
 THEN RAISE EXCEPTION 'Unexpected book_availability change'; END IF;
END $$;
DO $$ BEGIN
 IF EXISTS(TABLE import_row EXCEPT ALL TABLE unchanged_imports) OR EXISTS(TABLE unchanged_imports EXCEPT ALL TABLE import_row)
 THEN RAISE EXCEPTION 'Unexpected import_row change'; END IF;
END $$;
DO $$ BEGIN
 IF EXISTS(TABLE dependency EXCEPT ALL TABLE unchanged_dependencies) OR EXISTS(TABLE unchanged_dependencies EXCEPT ALL TABLE dependency)
 THEN RAISE EXCEPTION 'Unexpected dependency change'; END IF;
END $$;
DO $$ BEGIN
 IF EXISTS(TABLE authors EXCEPT ALL TABLE unchanged_people) OR EXISTS(TABLE unchanged_people EXCEPT ALL TABLE authors)
 THEN RAISE EXCEPTION 'Unexpected authors change'; END IF;
END $$;
SELECT b.book_id,b.title,b.isbn,b.publication_year,
 (SELECT count(*) FROM book_source s WHERE s.book_id=b.book_id) AS citations,
 (SELECT sum(copies) FROM book_availability h WHERE h.book_id=b.book_id) AS copies
FROM book b JOIN reviewed USING(book_id) ORDER BY b.book_id;
DROP VIEW reviewed_state, merge_plan;
