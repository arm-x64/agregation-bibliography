-- review_import_mismatches.sql
-- Staged rows the loader could not turn into books automatically
-- (missing title, a different number of volumes and copy counts, or one
-- ISBN supplied for multiple volumes).
-- The OCR transcription is shown to help fix each row by hand;
-- see "Fixing a row by hand" in docs/database_design.md.

\x on

SELECT
    c.source_filename,
    c.source_row_number,
    r.import_row_id,
    r.processing_notes,
    c.author_raw,
    c.title_raw,
    c.copy_count_raw,
    c.ocr_transcription_raw
FROM import_book_candidate c
JOIN import_row r ON r.import_row_id = c.import_row_id
WHERE c.processing_status = 'REVIEW_REQUIRED'
ORDER BY c.source_filename, c.source_row_number;
