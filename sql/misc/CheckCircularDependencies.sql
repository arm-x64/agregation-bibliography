-- Check the database
WITH RECURSIVE dependency_closure AS (
    SELECT
        book_id,
        prerequisite_id
    FROM public.dependency
 
    UNION
 
    SELECT
        dc.book_id,
        d.prerequisite_id
    FROM dependency_closure AS dc
    INNER JOIN public.dependency AS d
        ON d.book_id = dc.prerequisite_id
)
SELECT
    b.book_id,
    b.title,
    b.authors
FROM dependency_closure AS dc
INNER JOIN public.book AS b
    ON b.book_id = dc.book_id
WHERE dc.book_id = dc.prerequisite_id
ORDER BY b.title;