-- Check the database
SELECT
    'Books without title' AS check_name,
    COUNT(*) AS affected_rows
FROM public.book
WHERE NULLIF(TRIM(title), '') IS NULL
 
UNION ALL
 
SELECT
    'Books without authors',
    COUNT(*)
FROM public.book
WHERE NULLIF(TRIM(authors), '') IS NULL
 
UNION ALL
 
SELECT
    'Books without ISBN',
    COUNT(*)
FROM public.book
WHERE NULLIF(TRIM(isbn), '') IS NULL
 
UNION ALL
 
SELECT
    'Books without availability',
    COUNT(*)
FROM public.book AS b
WHERE NOT EXISTS (
    SELECT 1
    FROM public.book_availability AS ba
    WHERE ba.book_id = b.book_id
)
 
UNION ALL
 
SELECT
    'Books without import provenance',
    COUNT(*)
FROM public.book AS b
WHERE NOT EXISTS (
    SELECT 1
    FROM public.book_source AS bs
    WHERE bs.book_id = b.book_id
)
 
UNION ALL
 
SELECT
    'Self-referencing dependencies',
    COUNT(*)
FROM public.dependency
WHERE book_id = prerequisite_id
 
UNION ALL
 
SELECT
    'Negative copy counts',
    COUNT(*)
FROM public.book_availability
WHERE copies < 0
 
UNION ALL
 
SELECT
    'Duplicate ISBN groups',
    COUNT(*)
FROM (
    SELECT TRIM(isbn)
    FROM public.book
    WHERE NULLIF(TRIM(isbn), '') IS NOT NULL
    GROUP BY TRIM(isbn)
    HAVING COUNT(*) > 1
) AS duplicates