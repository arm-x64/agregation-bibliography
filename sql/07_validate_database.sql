-- ============================================================
-- 08_validate_database.sql
-- Read-only database validation and diagnostic queries
--
-- This script does NOT modify or delete data.
-- Each section returns records requiring attention.
-- An empty result generally means that check passed.
-- ============================================================


-- ============================================================
-- 1. FOREIGN KEY VALIDATION
-- Check whether any foreign keys have not been validated.
-- ============================================================

SELECT
    conrelid::regclass AS table_name,
    conname AS constraint_name,
    contype AS constraint_type
FROM pg_constraint
WHERE contype = 'f'
  AND NOT convalidated
ORDER BY table_name, constraint_name;


-- ============================================================
-- 2. ORPHAN RECORDS
-- These should normally be impossible when foreign keys
-- are enabled and validated.
-- ============================================================

-- Editions referencing nonexistent works
SELECT
    e.edition_id,
    e.title,
    e.work_id
FROM edition e
LEFT JOIN work w
    ON w.work_id = e.work_id
WHERE e.work_id IS NOT NULL
  AND w.work_id IS NULL;


-- Editions referencing nonexistent publishers
SELECT
    e.edition_id,
    e.title,
    e.publisher_id
FROM edition e
LEFT JOIN publisher p
    ON p.publisher_id = e.publisher_id
WHERE e.publisher_id IS NOT NULL
  AND p.publisher_id IS NULL;


-- Physical copies referencing nonexistent editions
SELECT
    pc.copy_id,
    pc.edition_id
FROM physical_copy pc
LEFT JOIN edition e
    ON e.edition_id = pc.edition_id
WHERE e.edition_id IS NULL;


-- ============================================================
-- 3. MISSING BIBLIOGRAPHIC INFORMATION
-- These are warnings, not necessarily errors.
-- ============================================================

-- Editions without an identified work
SELECT
    edition_id,
    title,
    publication_year
FROM edition
WHERE work_id IS NULL
ORDER BY title;


-- Editions without an author
SELECT
    e.edition_id,
    e.title
FROM edition e
LEFT JOIN edition_author ea
    ON ea.edition_id = e.edition_id
WHERE ea.edition_id IS NULL
ORDER BY e.title;


-- Editions without a publisher
SELECT
    edition_id,
    title,
    publication_year
FROM edition
WHERE publisher_id IS NULL
ORDER BY title;


-- Editions without an ISBN
SELECT
    edition_id,
    title
FROM edition
WHERE isbn IS NULL
   OR BTRIM(isbn) = ''
ORDER BY title;


-- Editions without a publication year
SELECT
    edition_id,
    title
FROM edition
WHERE publication_year IS NULL
ORDER BY title;


-- ============================================================
-- 4. POSSIBLE DUPLICATES
-- These queries identify candidates for manual review.
-- They do NOT automatically merge records.
-- ============================================================

-- Potential duplicate editions:
-- same normalised title and publication year.
SELECT
    LOWER(BTRIM(title)) AS normalised_title,
    publication_year,
    COUNT(*) AS number_of_editions,
    ARRAY_AGG(edition_id) AS edition_ids
FROM edition
GROUP BY LOWER(BTRIM(title)), publication_year
HAVING COUNT(*) > 1
ORDER BY number_of_editions DESC;


-- Repeated ISBN values
-- An ISBN may legitimately occur more than once in imported data.
SELECT
    BTRIM(isbn) AS isbn,
    COUNT(*) AS number_of_editions,
    ARRAY_AGG(edition_id) AS edition_ids
FROM edition
WHERE isbn IS NOT NULL
  AND BTRIM(isbn) <> ''
GROUP BY BTRIM(isbn)
HAVING COUNT(*) > 1
ORDER BY number_of_editions DESC;


-- Potential duplicate authors
SELECT
    LOWER(BTRIM(display_name)) AS normalised_name,
    COUNT(*) AS number_of_records,
    ARRAY_AGG(author_id) AS author_ids
FROM author
GROUP BY LOWER(BTRIM(display_name))
HAVING COUNT(*) > 1
ORDER BY number_of_records DESC;


-- Potential duplicate publishers
SELECT
    LOWER(BTRIM(name)) AS normalised_name,
    COUNT(*) AS number_of_records,
    ARRAY_AGG(publisher_id) AS publisher_ids
FROM publisher
GROUP BY LOWER(BTRIM(name))
HAVING COUNT(*) > 1
ORDER BY number_of_records DESC;


-- ============================================================
-- 5. AUTHOR ASSOCIATION VALIDATION
-- Check whether two authors have the same order within
-- the same edition.
-- ============================================================

SELECT
    edition_id,
    author_order,
    COUNT(*) AS number_of_authors,
    ARRAY_AGG(author_id) AS author_ids
FROM edition_author
GROUP BY edition_id, author_order
HAVING COUNT(*) > 1
ORDER BY edition_id, author_order;


-- ============================================================
-- 6. SUBJECT VALIDATION
-- Find subjects that reference themselves indirectly
-- through their parent hierarchy.
-- ============================================================

WITH RECURSIVE subject_paths AS (

    SELECT
        subject_id AS start_subject_id,
        parent_subject_id AS current_subject_id,
        ARRAY[subject_id, parent_subject_id] AS path,
        subject_id = parent_subject_id AS is_cycle
    FROM subject
    WHERE parent_subject_id IS NOT NULL

    UNION ALL

    SELECT
        sp.start_subject_id,
        s.parent_subject_id,
        sp.path || s.parent_subject_id,
        s.parent_subject_id = ANY(sp.path)
    FROM subject_paths sp
    JOIN subject s
        ON s.subject_id = sp.current_subject_id
    WHERE sp.current_subject_id IS NOT NULL
      AND NOT sp.is_cycle
)

SELECT DISTINCT
    start_subject_id,
    path
FROM subject_paths
WHERE is_cycle;


-- Subjects not assigned to any edition
-- These may simply be newly created subjects.
SELECT
    s.subject_id,
    s.name
FROM subject s
LEFT JOIN edition_subject es
    ON es.subject_id = s.subject_id
WHERE es.subject_id IS NULL
ORDER BY s.name;


-- ============================================================
-- 7. DEPENDENCY VALIDATION
-- ============================================================

-- Dependencies involving editions with missing titles
-- (normally prevented by NOT NULL).
SELECT
    d.dependency_id,
    d.dependent_edition_id,
    d.prerequisite_edition_id
FROM dependency d
JOIN edition dependent
    ON dependent.edition_id = d.dependent_edition_id
JOIN edition prerequisite
    ON prerequisite.edition_id = d.prerequisite_edition_id
WHERE dependent.title IS NULL
   OR prerequisite.title IS NULL;


-- Dependency counts by type
SELECT
    dependency_type,
    COUNT(*) AS number_of_dependencies
FROM dependency
GROUP BY dependency_type
ORDER BY dependency_type;


-- Find editions with no prerequisites
SELECT
    e.edition_id,
    e.title
FROM edition e
LEFT JOIN dependency d
    ON d.dependent_edition_id = e.edition_id
WHERE d.dependency_id IS NULL
ORDER BY e.title;


-- Find editions that are prerequisites for other editions
SELECT
    e.edition_id,
    e.title,
    COUNT(d.dependency_id) AS number_of_dependent_editions
FROM edition e
JOIN dependency d
    ON d.prerequisite_edition_id = e.edition_id
GROUP BY e.edition_id, e.title
ORDER BY number_of_dependent_editions DESC;


-- ============================================================
-- 8. GLOBAL DEPENDENCY CYCLE CHECK
--
-- Independently check the entire dependency graph.
-- This is useful even though a trigger should prevent cycles.
-- ============================================================

WITH RECURSIVE dependency_paths AS (

    SELECT
        d.dependent_edition_id AS start_edition_id,
        d.prerequisite_edition_id AS current_edition_id,
        ARRAY[
            d.dependent_edition_id,
            d.prerequisite_edition_id
        ] AS path,
        d.dependent_edition_id = d.prerequisite_edition_id
            AS is_cycle
    FROM dependency d

    UNION ALL

    SELECT
        dp.start_edition_id,
        d.prerequisite_edition_id,
        dp.path || d.prerequisite_edition_id,
        d.prerequisite_edition_id = ANY(dp.path)
    FROM dependency_paths dp
    JOIN dependency d
        ON d.dependent_edition_id = dp.current_edition_id
    WHERE NOT dp.is_cycle
)

SELECT DISTINCT
    start_edition_id,
    path
FROM dependency_paths
WHERE is_cycle;


-- ============================================================
-- 9. PHYSICAL COPY VALIDATION
-- ============================================================

-- Copies without an acquisition date
SELECT
    copy_id,
    edition_id,
    location,
    status
FROM physical_copy
WHERE acquisition_date IS NULL;


-- Copies without a recorded location
SELECT
    copy_id,
    edition_id,
    status
FROM physical_copy
WHERE location IS NULL
   OR BTRIM(location) = '';


-- Number of physical copies per edition
SELECT
    e.edition_id,
    e.title,
    COUNT(pc.copy_id) AS number_of_copies
FROM edition e
LEFT JOIN physical_copy pc
    ON pc.edition_id = e.edition_id
GROUP BY e.edition_id, e.title
ORDER BY e.title;


-- ============================================================
-- END OF VALIDATION SCRIPT
-- ============================================================

-- ============================================================
-- 10. DATABASE SUMMARY
-- ============================================================

SELECT 'Works' AS entity, COUNT(*) AS total FROM work
UNION ALL
SELECT 'Editions', COUNT(*) FROM edition
UNION ALL
SELECT 'Authors', COUNT(*) FROM author
UNION ALL
SELECT 'Publishers', COUNT(*) FROM publisher
UNION ALL
SELECT 'Subjects', COUNT(*) FROM subject
UNION ALL
SELECT 'Physical copies', COUNT(*) FROM physical_copy
UNION ALL
SELECT 'Edition-author associations', COUNT(*) FROM edition_author
UNION ALL
SELECT 'Edition-subject associations', COUNT(*) FROM edition_subject
UNION ALL
SELECT 'Dependencies', COUNT(*) FROM dependency
ORDER BY entity;