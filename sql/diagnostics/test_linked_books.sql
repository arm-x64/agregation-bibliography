BEGIN;
WITH new_batch AS (
 INSERT INTO import_batch(source_filename,batch_status) VALUES ('test.csv','IMPORTED') RETURNING batch_id
)
INSERT INTO import_row(batch_id,source_row_number,raw_data)
SELECT batch_id,1,'{"title":"Test import 006","author":"Unverified credit"}' FROM new_batch;
\ir ../09_load_books_from_import.sql
DO $$
BEGIN
 IF NOT EXISTS (SELECT FROM book WHERE title='Test import 006' AND authors='Unverified credit')
 THEN RAISE EXCEPTION 'Lost incoming credit'; END IF;
 UPDATE authors SET first_name='Test' WHERE first_name='Daniel' AND last_name='PERRIN';
 IF (SELECT count(*) FROM book WHERE authors='Test PERRIN')<>14
 THEN RAISE EXCEPTION 'Expected 14 updated credits'; END IF;
END $$;
ROLLBACK;
