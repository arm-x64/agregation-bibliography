-- ============================================================
-- 07_create_analysis_views.sql
-- Read-only views for choosing what to study first.
-- Edges of both kinds (ESSENTIAL and RECOMMENDED) are included.
-- ============================================================

-- Every (book, prerequisite) pair, direct or indirect.
CREATE OR REPLACE VIEW book_closure AS
WITH RECURSIVE closure(book_id, prerequisite_id) AS (
    SELECT book_id, prerequisite_id
    FROM dependency

    UNION

    SELECT c.book_id, d.prerequisite_id
    FROM closure c
    JOIN dependency d ON d.book_id = c.prerequisite_id
)
SELECT book_id, prerequisite_id
FROM closure;


-- Length of the longest prerequisite chain below each book.
-- 0 = foundation (no prerequisites).
CREATE OR REPLACE VIEW book_depth AS
WITH RECURSIVE chain(start_id, current_id, steps) AS (
    SELECT book_id, book_id, 0
    FROM book

    UNION

    SELECT c.start_id, d.prerequisite_id, c.steps + 1
    FROM chain c
    JOIN dependency d ON d.book_id = c.current_id
)
SELECT start_id AS book_id, MAX(steps) AS depth
FROM chain
GROUP BY start_id;


-- One row per book with its position in the graph.
-- total_dependents is the main indicator of a good starting point.
CREATE OR REPLACE VIEW book_graph_stats AS
SELECT
    b.book_id,
    b.title,
    b.authors,
    b.publication_year,
    b.edition_label,
    dp.depth,
    (SELECT COUNT(*) FROM dependency d WHERE d.book_id = b.book_id)
        AS direct_prerequisites,
    (SELECT COUNT(*) FROM book_closure c WHERE c.book_id = b.book_id)
        AS total_prerequisites,
    (SELECT COUNT(*) FROM dependency d WHERE d.prerequisite_id = b.book_id)
        AS direct_dependents,
    (SELECT COUNT(*) FROM book_closure c WHERE c.prerequisite_id = b.book_id)
        AS total_dependents
FROM book b
JOIN book_depth dp ON dp.book_id = b.book_id;


-- Foundations that unlock the most books.
CREATE OR REPLACE VIEW book_starting_points AS
SELECT *
FROM book_graph_stats
WHERE total_prerequisites = 0
  AND total_dependents > 0
ORDER BY total_dependents DESC, direct_dependents DESC, title;


-- A valid study order: a book always comes after all its prerequisites.
CREATE OR REPLACE VIEW book_study_order AS
SELECT
    ROW_NUMBER() OVER (
        ORDER BY depth, total_dependents DESC, title, book_id
    ) AS study_position,
    *
FROM book_graph_stats;
