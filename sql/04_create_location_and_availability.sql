-- ============================================================
-- 04_create_location_and_availability.sql
-- Exams, where each book physically exists, and how many copies.
--
-- EXAM: one agrégation option (Mathematics, Physics-Chemistry, ...).
--
-- LOCATION kinds:
--   EXAM_CENTER  the library available during the oral of ONE exam
--                (at most one center per exam; exam_id is required)
--   LIBRARY      any other library (public, university, ...)
--   PERSONAL     books you own or will buy: you can bring them
--   ONLINE       online access; never counted as copies
-- Two exams held on the same site get two EXAM_CENTER locations,
-- each with its own holdings list.
--
-- BOOK_AVAILABILITY.copies:
--   0     checked, the location has no copy
--   n > 0 number of copies
--   NULL  listed but count unknown, or not applicable (ONLINE)
-- No row at all means "not checked".
-- ============================================================

CREATE TABLE exam (
    exam_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    name TEXT NOT NULL,
    notes TEXT,

    CONSTRAINT uq_exam_name UNIQUE (name),
    CONSTRAINT chk_exam_name_not_blank CHECK (btrim(name) <> '')
);


CREATE TABLE location (
    location_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    name TEXT NOT NULL,
    kind TEXT NOT NULL,

    -- The exam this center serves. Required for EXAM_CENTER, NULL otherwise.
    exam_id BIGINT,

    -- CSV file listing this location's holdings; used by the loader to
    -- create availability rows. At most one location per file.
    source_filename TEXT,

    -- Postal address (several lines allowed) and phone number.
    address TEXT,
    phone TEXT,

    notes TEXT,

    CONSTRAINT uq_location_name UNIQUE (name),
    CONSTRAINT uq_location_source_filename UNIQUE (source_filename),

    CONSTRAINT fk_location_exam
        FOREIGN KEY (exam_id)
        REFERENCES exam (exam_id)
        ON DELETE RESTRICT,

    CONSTRAINT chk_location_kind
        CHECK (kind IN ('EXAM_CENTER', 'LIBRARY', 'PERSONAL', 'ONLINE')),

    CONSTRAINT chk_location_name_not_blank
        CHECK (btrim(name) <> ''),

    CONSTRAINT chk_location_exam
        CHECK ((kind = 'EXAM_CENTER') = (exam_id IS NOT NULL))
);

-- At most one exam center per exam.
CREATE UNIQUE INDEX uq_location_one_center_per_exam
    ON location (exam_id)
    WHERE kind = 'EXAM_CENTER';


CREATE TABLE book_availability (
    book_id BIGINT NOT NULL,
    location_id BIGINT NOT NULL,

    copies INTEGER,

    -- Link to the online copy (ONLINE) or to the library catalogue entry.
    url TEXT,

    note TEXT,
    checked_on DATE,

    PRIMARY KEY (book_id, location_id),

    CONSTRAINT fk_availability_book
        FOREIGN KEY (book_id)
        REFERENCES book (book_id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_availability_location
        FOREIGN KEY (location_id)
        REFERENCES location (location_id)
        ON DELETE RESTRICT,

    CONSTRAINT chk_availability_copies
        CHECK (copies IS NULL OR copies >= 0)
);

CREATE INDEX idx_availability_location ON book_availability (location_id);


-- Starting data. Rename or add rows as you like.
INSERT INTO exam (name) VALUES ('Mathematics');

INSERT INTO location (name, kind, exam_id, source_filename)
VALUES (
    'Exam center library',
    'EXAM_CENTER',
    (SELECT exam_id FROM exam WHERE name = 'Mathematics'),
    'agreg.org__data__uploads__rapports__rapport_2026.csv'
);

INSERT INTO location (name, kind)
VALUES
    ('My books', 'PERSONAL'),
    ('Online', 'ONLINE');
