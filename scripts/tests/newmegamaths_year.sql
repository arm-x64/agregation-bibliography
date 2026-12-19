INSERT INTO import_batch (source_filename)
VALUES ('sites.google.com__view__newmegamaths__agregation.csv');
INSERT INTO import_row (batch_id, source_row_number, raw_data, processing_status)
SELECT batch_id, 116, '{}'::jsonb, 'IMPORTED' FROM import_batch
UNION ALL SELECT batch_id, 117, '{"author":"2022"}', 'REVIEW_REQUIRED' FROM import_batch;
INSERT INTO book (authors, title, publication_year)
VALUES ('J.-E. Rombaldi; O. Rodot',
        'Formulaire de maths : avec résumés de cours : Licence, prépas, CAPES', 2019);
INSERT INTO book_source SELECT book_id, import_row_id FROM book CROSS JOIN import_row
WHERE source_row_number = 116;
WITH source AS (
    INSERT INTO import_batch (source_filename)
    VALUES ('sites.google.com__site__lauragaymath__agregation__bibliographie.csv')
    RETURNING batch_id
)
INSERT INTO import_row (batch_id, source_row_number, raw_data, processing_status)
SELECT batch_id, 2, '{"author":"Al Fakir"}', 'REVIEW_REQUIRED' FROM source;
UPDATE import_batch SET batch_status = 'IMPORTED';
