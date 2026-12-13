-- ============================================================
-- 03_create_subject_and_edition_subject.sql
-- Create SUBJECT hierarchy and EDITION_SUBJECT association
-- ============================================================

-- 1. SUBJECT
CREATE TABLE subject (
    subject_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(300) NOT NULL,
    parent_subject_id UUID,

    CONSTRAINT fk_subject_parent
        FOREIGN KEY (parent_subject_id)
        REFERENCES subject(subject_id)
        ON DELETE RESTRICT
);

-- Index for retrieving child subjects
CREATE INDEX idx_subject_parent_subject_id
    ON subject(parent_subject_id);

-- Index for searching subjects by name
CREATE INDEX idx_subject_name
    ON subject(name);


-- 2. EDITION_SUBJECT
CREATE TABLE edition_subject (
    edition_id UUID NOT NULL,
    subject_id UUID NOT NULL,

    CONSTRAINT pk_edition_subject
        PRIMARY KEY (edition_id, subject_id),

    CONSTRAINT fk_edition_subject_edition
        FOREIGN KEY (edition_id)
        REFERENCES edition(edition_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_edition_subject_subject
        FOREIGN KEY (subject_id)
        REFERENCES subject(subject_id)
        ON DELETE CASCADE
);

-- Index for finding editions associated with a subject
CREATE INDEX idx_edition_subject_subject_id
    ON edition_subject(subject_id);

INSERT INTO subject (name)
VALUES ('Mathematics')
RETURNING *;

/*
INSERT INTO subject (
    name,
    parent_subject_id
)
VALUES (
    'Analysis',
    'YOUR_MATHEMATICS_UUID'
)
RETURNING *;
*/