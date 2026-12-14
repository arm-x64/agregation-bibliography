-- ============================================================
-- 09_create_import_staging.sql
-- Create CSV import staging tables
-- ============================================================

-- 1. IMPORT_BATCH
-- One record per import operation.

CREATE TABLE import_batch (
    batch_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    source_filename VARCHAR(500) NOT NULL,

    source_format VARCHAR(20) NOT NULL DEFAULT 'CSV',

    source_description TEXT,

    file_checksum VARCHAR(128),

    imported_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    batch_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',

    notes TEXT,

    CONSTRAINT chk_import_batch_status
        CHECK (
            batch_status IN (
                'PENDING',
                'IMPORTED',
                'FAILED',
                'REVIEW_REQUIRED'
            )
        )
);


-- 2. IMPORT_ROW
-- One record per original data row.
-- raw_data preserves the original column names and values.

CREATE TABLE import_row (
    import_row_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    batch_id UUID NOT NULL,

    source_row_number INTEGER NOT NULL,

    raw_data JSONB NOT NULL,

    processing_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',

    processing_notes TEXT,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_import_row_batch
        FOREIGN KEY (batch_id)
        REFERENCES import_batch(batch_id)
        ON DELETE RESTRICT,

    CONSTRAINT uq_import_row_source_position
        UNIQUE (batch_id, source_row_number),

    CONSTRAINT chk_import_row_number
        CHECK (source_row_number > 0),

    CONSTRAINT chk_import_row_status
        CHECK (
            processing_status IN (
                'PENDING',
                'REVIEW_REQUIRED',
                'REVIEWED',
                'IMPORTED',
                'IGNORED',
                'ERROR'
            )
        )
);


-- 3. Indexes

CREATE INDEX idx_import_row_batch_id
    ON import_row(batch_id);

CREATE INDEX idx_import_row_processing_status
    ON import_row(processing_status);

-- Useful for searching within original JSON data
CREATE INDEX idx_import_row_raw_data
    ON import_row USING GIN(raw_data);