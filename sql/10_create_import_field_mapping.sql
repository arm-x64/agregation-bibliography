-- 11_create_import_field_mapping.sql
-- Documents how source CSV columns map to catalogue attributes.

CREATE TABLE import_field_mapping (
    mapping_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    source_filename VARCHAR(500) NOT NULL,
    source_column VARCHAR(300) NOT NULL,

    target_table VARCHAR(100),
    target_column VARCHAR(100),

    transformation_rule TEXT,
    requires_review BOOLEAN NOT NULL DEFAULT FALSE,

    notes TEXT,

    CONSTRAINT uq_import_field_mapping
        UNIQUE (source_filename, source_column)
);

CREATE INDEX idx_import_field_mapping_source
    ON import_field_mapping(source_filename);