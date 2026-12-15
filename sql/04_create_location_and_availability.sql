-- ============================================================
-- 04_create_location_and_availability.sql
-- Where each book physically exists, and how many copies.
--
-- LOCATION kinds:
--   EXAM_CENTER  the library available during the oral (at most one)
--   LIBRARY      any other library (public, university, ...)
--   PERSONAL     books you own or will buy: you can bring them
--   ONLINE       online access; never counted as copies
--
-- BOOK_AVAILABILITY.copies:
--   0     checked, the location has no copy
--   n > 0 number of copies
--   NULL  listed but count unknown, or not applicable (ONLINE)
-- No row at all means "not checked".
-- ============================================================

CREATE TABLE location (
    location_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    name TEXT NOT NULL,
    kind TEXT NOT NULL,

    -- CSV file listing this location's holdings; used by the loader to
    -- create availability rows. At most one location per file.
    source_filename TEXT,

    -- Postal address (several lines allowed) and phone number.
    address TEXT,
    phone TEXT,

    notes TEXT,

    CONSTRAINT uq_location_name UNIQUE (name),
    CONSTRAINT uq_location_source_filename UNIQUE (source_filename),

    CONSTRAINT chk_location_kind
        CHECK (kind IN ('EXAM_CENTER', 'LIBRARY', 'PERSONAL', 'ONLINE')),

    CONSTRAINT chk_location_name_not_blank
        CHECK (btrim(name) <> '')
);

-- There is a single exam center. Drop this index to compare several centers.
CREATE UNIQUE INDEX uq_location_one_exam_center
    ON location (kind)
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


-- Starting locations. Rename them or add libraries as you like.
INSERT INTO location (name, kind, source_filename)
VALUES
    ('Exam center library', 'EXAM_CENTER', 'bibliographie_agregation_2026.csv'),
    ('My books', 'PERSONAL', NULL),
    ('Online', 'ONLINE', NULL);
