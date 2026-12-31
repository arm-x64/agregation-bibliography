BEGIN READ ONLY;
SELECT last_value, is_called, (SELECT max(book_id) FROM public.book_record)
FROM public.book_book_id_seq;
SELECT last_value, is_called, (SELECT max(author_id) FROM public.authors)
FROM public.authors_author_id_seq;
SELECT * FROM public.authors
WHERE last_name ~ '^(STRANG|LAY|MCDONALD|BOYCE|DI[ -]?PRIMA|SNIDER|SAFF|NAGLE|FARLOW|STRAUSS)$';
SELECT language, count(*) FROM public.book GROUP BY language ORDER BY 2 DESC LIMIT 8;
SELECT * FROM public.book WHERE book_id IN (788,1105,3144);
SELECT conrelid::regclass, pg_get_constraintdef(oid)
FROM pg_constraint WHERE contype='f' AND confrelid IN
('public.book_record'::regclass,'public.authors'::regclass,'public.import_row'::regclass);
COMMIT;
