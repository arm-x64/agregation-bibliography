
-- =====================================================
-- STEP 2.1: WORK
-- =====================================================

CREATE TABLE work (
    work_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    canonical_title VARCHAR(500) NOT NULL,

    description TEXT,

    notes TEXT
);


-- =====================================================
-- STEP 2.2: EDITION
-- =====================================================

CREATE TABLE edition (
    edition_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    work_id UUID,

    title VARCHAR(500) NOT NULL,

    subtitle VARCHAR(500),

    edition_number VARCHAR(100),

    publication_year INTEGER,

    isbn VARCHAR(20),

    publisher_id UUID,

    language VARCHAR(10),

    volume VARCHAR(100),

    notes TEXT,

    -- Foreign key to WORK
    CONSTRAINT fk_edition_work
        FOREIGN KEY (work_id)
        REFERENCES work(work_id)
        ON DELETE SET NULL,

    -- Publication year validation
    CONSTRAINT chk_edition_publication_year
        CHECK (
            publication_year IS NULL
            OR publication_year > 0
        )
);


-- =====================================================
-- STEP 2.3: INDEXES
-- =====================================================

CREATE INDEX idx_edition_work_id
    ON edition(work_id);

CREATE INDEX idx_edition_isbn
    ON edition(isbn);

CREATE INDEX idx_edition_title
    ON edition(title);


-- Create a work
INSERT INTO work (canonical_title)
VALUES ('Introduction to Algebra')
RETURNING *;


-- Create an edition without an identified work
INSERT INTO edition (
    title,
    publication_year,
    isbn
)
VALUES (
    'Introduction to Algebra',
    2020,
    NULL
)
RETURNING *;


-- List all editions and their associated works
SELECT
    e.edition_id,
    e.title,
    e.publication_year,
    w.canonical_title AS work_title
FROM edition e
LEFT JOIN work w
    ON e.work_id = w.work_id;
