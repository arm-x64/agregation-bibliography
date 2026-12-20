CREATE OR REPLACE VIEW book_normalized AS
SELECT
    b.book_id,
    b.title,
    b.subtitle,
    b.authors,
    b.publisher,
    b.publication_year,
    b.edition_label,
    b.volume,
    b."language",
    b.isbn,
    b.subject,
    b.notes,
 
    NULLIF(
        TRIM(
            REGEXP_REPLACE(
                LOWER(b.title),
                '[^[:alnum:]]+',
                ' ',
                'g'
            )
        ),
        ''
    ) AS title_key,
 
    NULLIF(
        TRIM(
            REGEXP_REPLACE(
                LOWER(b.authors),
                '[^[:alnum:]]+',
                ' ',
                'g'
            )
        ),
        ''
    ) AS authors_key,
 
    NULLIF(
        LOWER(TRIM(REGEXP_REPLACE(b.title, '\s+', ' ', 'g'))),
        ''
    ) AS original_title_key,
 
    NULLIF(
        LOWER(TRIM(REGEXP_REPLACE(b.authors, '\s+', ' ', 'g'))),
        ''
    ) AS original_authors_key,
 
    LOWER(TRIM(b.publisher)) AS publisher_key,
 
    LOWER(TRIM(b.edition_label)) AS edition_key,
 
    LOWER(TRIM(b.volume)) AS volume_key,
 
    NULLIF(
        REGEXP_REPLACE(
            UPPER(b.isbn),
            '[-[:space:]]',
            '',
            'g'
        ),
        ''
    ) AS isbn_key,
 
    NULLIF(LOWER(TRIM(b.subtitle)), '') AS subtitle_key,
 
    NULLIF(LOWER(TRIM(b."language")), '') AS language_key,
 
    NULLIF(LOWER(TRIM(b.subject)), '') AS subject_key,
 
    NULLIF(TRIM(b.notes), '') AS notes_key
 
FROM public.book AS b;