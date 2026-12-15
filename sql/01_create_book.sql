-- ============================================================
-- 01_create_book.sql
-- BOOK: one row per edition. Two editions of the same title are
-- two distinct books.
-- ============================================================

CREATE TABLE book (
    book_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    title TEXT NOT NULL,
    subtitle TEXT,

    -- Free text for now; split into tables later only if needed.
    authors TEXT,
    publisher TEXT,

    -- Edition designation as written in the source, e.g. '2e édition'.
    edition_label TEXT,
    volume TEXT,
    publication_year INTEGER,
    language TEXT,

    -- Optional and deliberately NOT unique while the data is being cleaned.
    isbn TEXT,

    subject TEXT,
    notes TEXT,

    CONSTRAINT chk_book_title_not_blank
        CHECK (btrim(title) <> ''),

    CONSTRAINT chk_book_publication_year
        CHECK (publication_year IS NULL OR publication_year > 0)
);

CREATE INDEX idx_book_isbn ON book (isbn);
CREATE INDEX idx_book_title ON book (lower(title));
