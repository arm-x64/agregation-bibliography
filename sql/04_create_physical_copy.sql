-- ============================================================
-- 04_create_physical_copy.sql
-- Create PHYSICAL_COPY table
-- ============================================================

CREATE TABLE physical_copy (
    copy_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    edition_id UUID NOT NULL,

    acquisition_date DATE,

    acquisition_price NUMERIC(10,2),

    condition VARCHAR(100),

    location VARCHAR(200),

    status VARCHAR(100),

    notes TEXT,

    CONSTRAINT fk_physical_copy_edition
        FOREIGN KEY (edition_id)
        REFERENCES edition(edition_id)
        ON DELETE RESTRICT,

    CONSTRAINT chk_physical_copy_price
        CHECK (acquisition_price IS NULL OR acquisition_price >= 0)
);

-- Index for retrieving copies of a particular edition
CREATE INDEX idx_physical_copy_edition_id
    ON physical_copy(edition_id);

-- Index for filtering copies by status
CREATE INDEX idx_physical_copy_status
    ON physical_copy(status);