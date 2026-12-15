-- ============================================================
-- 02_create_dependency.sql
-- DEPENDENCY: "book_id depends on prerequisite_id".
-- The graph must stay acyclic (see 03_prevent_dependency_cycles.sql).
-- ============================================================

CREATE TABLE dependency (
    book_id BIGINT NOT NULL,
    prerequisite_id BIGINT NOT NULL,

    kind TEXT NOT NULL DEFAULT 'ESSENTIAL',
    note TEXT,

    PRIMARY KEY (book_id, prerequisite_id),

    -- RESTRICT: a book with dependencies cannot be deleted silently.
    CONSTRAINT fk_dependency_book
        FOREIGN KEY (book_id)
        REFERENCES book (book_id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_dependency_prerequisite
        FOREIGN KEY (prerequisite_id)
        REFERENCES book (book_id)
        ON DELETE RESTRICT,

    CONSTRAINT chk_dependency_not_self
        CHECK (book_id <> prerequisite_id),

    CONSTRAINT chk_dependency_kind
        CHECK (kind IN ('ESSENTIAL', 'RECOMMENDED'))
);

-- The primary key already covers lookups by book_id.
CREATE INDEX idx_dependency_prerequisite ON dependency (prerequisite_id);
