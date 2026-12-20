CREATE TABLE IF NOT EXISTS public.book_author_alias (
    alias_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    alias_name TEXT NOT NULL,
    canonical_name TEXT NOT NULL,
    title_key TEXT,
    verified BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    CONSTRAINT book_author_alias_unique
        UNIQUE NULLS NOT DISTINCT (alias_name, title_key),
 
    CONSTRAINT book_author_alias_name_not_empty
        CHECK (BTRIM(alias_name) <> ''),
 
    CONSTRAINT book_author_canonical_name_not_empty
        CHECK (BTRIM(canonical_name) <> '')
)