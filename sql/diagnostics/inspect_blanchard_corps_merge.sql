\set merge_inspect_ids '521,2590'
\set merge_inspect_extra ''
\set merge_inspect_left '1373'
\set merge_inspect_right '2879'
\ir inspect_merge_citations.inc
SELECT s.book_id,r.source_row_number,to_jsonb(i)-'notes' AS batch_metadata
FROM book_source s JOIN import_row r USING(import_row_id) JOIN import_batch i USING(batch_id)
WHERE s.book_id IN (521,2590,525,2592,613,2657,450,962,487,2570)
ORDER BY s.book_id;
