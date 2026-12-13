-- ============================================================
-- 02_create_author_and_publisher.sql
-- Create AUTHOR and PUBLISHER tables
-- Add the publisher foreign key to EDITION
-- ============================================================

-- 1. AUTHOR
CREATE TABLE author (
    author_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    display_name VARCHAR(300) NOT NULL
);

-- 2. PUBLISHER
CREATE TABLE publisher (
    publisher_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(300) NOT NULL
);

-- 3. Connect EDITION to PUBLISHER
ALTER TABLE edition
ADD CONSTRAINT fk_edition_publisher
    FOREIGN KEY (publisher_id)
    REFERENCES publisher(publisher_id)
    ON DELETE SET NULL;

-- ============================================================
-- Associate AUTHORS with EDITIONS
-- ============================================================

CREATE TABLE edition_author (
    edition_id UUID NOT NULL,
    author_id UUID NOT NULL,
    author_order INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT pk_edition_author
        PRIMARY KEY (edition_id, author_id),

    CONSTRAINT fk_edition_author_edition
        FOREIGN KEY (edition_id)
        REFERENCES edition(edition_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_edition_author_author
        FOREIGN KEY (author_id)
        REFERENCES author(author_id)
        ON DELETE CASCADE,

    CONSTRAINT chk_edition_author_order
        CHECK (author_order > 0)
);

-- Index for finding all editions associated with an author
CREATE INDEX idx_edition_author_author_id
    ON edition_author(author_id);

-- 4. Indexes
CREATE INDEX idx_author_display_name
    ON author(display_name);

CREATE INDEX idx_publisher_name
    ON publisher(name);

CREATE INDEX idx_edition_publisher_id
    ON edition(publisher_id);

-- Create an author
INSERT INTO author (display_name)
VALUES ('Nicolas Bourbaki')
RETURNING *;

-- Create a publisher
INSERT INTO publisher (name)
VALUES ('Springer')
RETURNING *;

-- Inspect the tables
SELECT * FROM author;
SELECT * FROM publisher;