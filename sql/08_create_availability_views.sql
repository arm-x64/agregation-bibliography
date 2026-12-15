-- ============================================================
-- 08_create_availability_views.sql
-- Read-only views combining physical availability with the graph.
-- Availability is computed per exam: one row per (book, exam).
-- ============================================================

-- exam_day_copies = copies at that exam's center + copies you own.
-- exam_day_status:
--   AVAILABLE      at least one copy on exam day
--   COUNT_UNKNOWN  listed at the exam center but the count is unknown
--   MUST_BUY       no copy on exam day (libraries and online do not help)
-- A book absent from the exam-center list counts as 0 copies there,
-- so load the complete list before relying on MUST_BUY.
-- Other exams' centers are ignored.
CREATE OR REPLACE VIEW book_access AS
WITH per_book_exam AS (
    SELECT
        b.book_id,
        e.exam_id,
        e.name AS exam,

        COALESCE(SUM(a.copies) FILTER (
            WHERE l.kind = 'EXAM_CENTER' AND l.exam_id = e.exam_id
        ), 0) AS exam_center_copies,
        COALESCE(SUM(a.copies) FILTER (WHERE l.kind = 'PERSONAL'), 0)
            AS owned_copies,
        COALESCE(SUM(a.copies) FILTER (WHERE l.kind = 'LIBRARY'), 0)
            AS other_library_copies,
        COUNT(*) FILTER (
            WHERE l.kind = 'LIBRARY' AND COALESCE(a.copies, 1) > 0
        ) AS other_libraries,

        COALESCE(BOOL_OR(l.kind = 'ONLINE'), FALSE)
            AS available_online,
        COALESCE(BOOL_OR(
            l.kind = 'EXAM_CENTER' AND l.exam_id = e.exam_id
            AND a.copies IS NULL
        ), FALSE) AS exam_center_count_unknown
    FROM book b
    CROSS JOIN exam e
    LEFT JOIN book_availability a ON a.book_id = b.book_id
    LEFT JOIN location l ON l.location_id = a.location_id
    GROUP BY b.book_id, e.exam_id, e.name
)
SELECT
    b.book_id,
    p.exam_id,
    p.exam,
    b.title,
    b.volume,
    b.authors,
    b.edition_label,
    b.publication_year,

    p.exam_center_copies,
    p.owned_copies,
    p.exam_center_copies + p.owned_copies AS exam_day_copies,
    p.other_library_copies,
    p.other_libraries,
    p.available_online,

    CASE
        WHEN p.exam_center_copies + p.owned_copies > 0 THEN 'AVAILABLE'
        WHEN p.exam_center_count_unknown THEN 'COUNT_UNKNOWN'
        ELSE 'MUST_BUY'
    END AS exam_day_status
FROM book b
JOIN per_book_exam p ON p.book_id = b.book_id;


-- Graph position and availability side by side, per exam. Filter to taste:
--   WHERE exam = 'Mathematics' AND total_prerequisites = 0
--     AND exam_day_status = 'AVAILABLE'
CREATE OR REPLACE VIEW book_study_candidates AS
SELECT
    s.book_id,
    a.exam,
    s.title,
    a.volume,
    s.authors,
    s.edition_label,
    s.publication_year,

    s.depth,
    s.total_prerequisites,
    s.total_dependents,

    a.exam_day_copies,
    a.exam_day_status,
    a.other_library_copies,
    a.available_online
FROM book_graph_stats s
JOIN book_access a ON a.book_id = s.book_id
ORDER BY a.exam, s.total_dependents DESC, a.exam_day_copies DESC, s.title, a.volume;
