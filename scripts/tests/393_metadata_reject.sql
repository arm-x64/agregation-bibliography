\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=455;
 \set undo393metadata false
\elif :collision
 -- Mutated original assigned ISBN; batch must fail guarded predicate.
 UPDATE public.book_record SET isbn='test-conflict' WHERE book_id=455;
 \set undo393metadata false
\else
 UPDATE public.book_record SET publication_year=COALESCE(publication_year,2004)+1 WHERE book_id=455;
 \set undo393metadata true
\endif
\ir ../../sql/data/393_metadata.inc
ROLLBACK;
