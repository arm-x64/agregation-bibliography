-- ============================================================
-- 10_validate_database.sql
-- Read-only checks. An empty result means the check passed.
-- ============================================================

-- 1. Foreign keys that are not validated
SELECT conrelid::regclass AS table_name, conname AS constraint_name
FROM pg_constraint
WHERE contype = 'f' AND NOT convalidated;


-- 2. Dependency cycles (should be impossible while the trigger is enabled)
WITH RECURSIVE walk(start_id, current_id, path, is_cycle) AS (
    SELECT book_id, prerequisite_id, ARRAY[book_id, prerequisite_id], FALSE
    FROM dependency

    UNION ALL

    SELECT w.start_id, d.prerequisite_id,
           w.path || d.prerequisite_id,
           d.prerequisite_id = ANY (w.path)
    FROM walk w
    JOIN dependency d ON d.book_id = w.current_id
    WHERE NOT w.is_cycle
)
SELECT DISTINCT start_id AS book_in_cycle
FROM walk
WHERE is_cycle;


-- 3. Cycle trigger missing or disabled
SELECT 'cycle trigger missing or disabled' AS problem
WHERE NOT EXISTS (
    SELECT 1
    FROM pg_trigger
    WHERE tgrelid = 'dependency'::regclass
      AND tgname = 'trg_prevent_dependency_cycles'
      AND tgenabled <> 'D'
);


-- 4. Books sharing an ISBN (possible duplicates)
SELECT isbn, COUNT(*) AS books, ARRAY_AGG(book_id ORDER BY book_id) AS book_ids
FROM book
WHERE isbn IS NOT NULL
GROUP BY isbn
HAVING COUNT(*) > 1;


-- 5. ISBNs that are not 10 or 13 characters long
SELECT book_id, title, isbn
FROM book
WHERE isbn IS NOT NULL
  AND length(isbn) NOT IN (10, 13);


-- 6. Implausible publication years
SELECT book_id, title, publication_year
FROM book
WHERE publication_year NOT BETWEEN 1400 AND EXTRACT(YEAR FROM CURRENT_DATE) + 1;


-- 7. Staged rows marked IMPORTED that produced no book
SELECT r.import_row_id, r.batch_id, r.source_row_number
FROM import_row r
WHERE r.processing_status = 'IMPORTED'
  AND NOT EXISTS (
      SELECT 1 FROM book_source s WHERE s.import_row_id = r.import_row_id
  );


-- 8. Online access recorded with a copy count (online is never counted)
SELECT a.book_id, l.name, a.copies
FROM book_availability a
JOIN location l ON l.location_id = a.location_id
WHERE l.kind = 'ONLINE' AND a.copies IS NOT NULL;


-- 9. Summary
SELECT
    (SELECT COUNT(*) FROM book) AS books,
    (SELECT COUNT(*) FROM dependency) AS dependencies,
    (SELECT COUNT(*) FROM dependency WHERE kind = 'ESSENTIAL') AS essential,
    (SELECT COUNT(*) FROM book
      WHERE NOT EXISTS (SELECT 1 FROM dependency d
                        WHERE d.book_id = book.book_id
                           OR d.prerequisite_id = book.book_id)) AS isolated_books,
    (SELECT COUNT(*) FROM import_row) AS staged_rows,
    (SELECT COUNT(*) FROM import_row
      WHERE processing_status IN ('PENDING', 'REVIEW_REQUIRED')) AS rows_to_handle;


-- 10. Exam-day availability, per exam
SELECT exam, exam_day_status, COUNT(*) AS books
FROM book_access
GROUP BY exam, exam_day_status
ORDER BY exam, exam_day_status;


-- 11. Exams without an exam center
SELECT e.name AS exam_without_center
FROM exam e
WHERE NOT EXISTS (
    SELECT 1 FROM location l
    WHERE l.kind = 'EXAM_CENTER' AND l.exam_id = e.exam_id
);
