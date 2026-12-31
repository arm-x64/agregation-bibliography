BEGIN READ ONLY;
SELECT (SELECT count(*) FROM book_record) AS records,
       (SELECT count(*) FROM import_row) AS raw_rows,
       (SELECT count(*) FROM book_source) AS citation_links,
       (SELECT count(*) FROM book_availability) AS stock_rows,
       (SELECT sum(copies) FROM book_availability) AS declared_copies,
       (SELECT count(*) FROM authors) AS author_authorities,
       (SELECT count(*) FROM book_author) AS contributor_links;
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS fingerprint FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t;
ROLLBACK;
