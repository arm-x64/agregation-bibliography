-- find_duplicate_book_candidates.sql
-- Books that may be the same edition. Diagnostic only: nothing is merged.
--
-- Same normalised title, or same non-empty ISBN.

SELECT
    'SAME_TITLE' AS reason,
    lower(btrim(title)) AS match_key,
    COUNT(*) AS books,
    STRING_AGG(book_id::TEXT, ', ' ORDER BY book_id) AS book_ids
FROM book
GROUP BY lower(btrim(title))
HAVING COUNT(*) > 1

UNION ALL

SELECT
    'SAME_ISBN',
    isbn,
    COUNT(*),
    STRING_AGG(book_id::TEXT, ', ' ORDER BY book_id)
FROM book
WHERE isbn IS NOT NULL
GROUP BY isbn
HAVING COUNT(*) > 1

ORDER BY books DESC, match_key;
