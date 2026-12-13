-- ============================================================
-- 06_create_dependencies.sql
-- Create DEPENDENCY table
-- ============================================================

CREATE TABLE dependency (
    dependency_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    dependent_edition_id UUID NOT NULL,

    prerequisite_edition_id UUID NOT NULL,

    dependency_type VARCHAR(20) NOT NULL,

    relationship_context VARCHAR(50),

    prerequisite_scope TEXT,

    explanation TEXT,

    -- Foreign key: edition that depends on another edition
    CONSTRAINT fk_dependency_dependent
        FOREIGN KEY (dependent_edition_id)
        REFERENCES edition(edition_id)
        ON DELETE RESTRICT,

    -- Foreign key: prerequisite edition
    CONSTRAINT fk_dependency_prerequisite
        FOREIGN KEY (prerequisite_edition_id)
        REFERENCES edition(edition_id)
        ON DELETE RESTRICT,

    -- An edition cannot depend on itself
    CONSTRAINT chk_dependency_not_self
        CHECK (dependent_edition_id <> prerequisite_edition_id),

    -- Only two dependency types are allowed
    CONSTRAINT chk_dependency_type
        CHECK (dependency_type IN ('ESSENTIAL', 'RECOMMENDED')),

    -- Only one relationship per ordered pair
    CONSTRAINT uq_dependency_pair
        UNIQUE (dependent_edition_id, prerequisite_edition_id)
);

-- Indexes for graph traversal and dependency queries
CREATE INDEX idx_dependency_dependent
    ON dependency(dependent_edition_id);

CREATE INDEX idx_dependency_prerequisite
    ON dependency(prerequisite_edition_id);

CREATE INDEX idx_dependency_type
    ON dependency(dependency_type);