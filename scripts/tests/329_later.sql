-- The real undo must not erase later, unrelated work or rewind its sequences.
INSERT INTO public.book_record (title) VALUES ('Independent addition');
INSERT INTO public.authors (first_name,last_name) VALUES ('Test','AUTHOR');
INSERT INTO public.book_author (book_id,author_id,position) VALUES (3215,1252,1);
\ir ../../sql/data/329_candidates_undo.sql
DO $$
BEGIN
 IF NOT EXISTS (SELECT FROM public.book WHERE book_id=3215 AND authors='Test AUTHOR')
 OR (SELECT count(*) FROM public.book)<>2317
 OR nextval('public.book_book_id_seq')<>3216 OR nextval('public.authors_author_id_seq')<>1253
 THEN RAISE EXCEPTION 'Later work lost or sequence rewound'; END IF;
END $$;
