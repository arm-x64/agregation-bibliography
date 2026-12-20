DO $$
BEGIN
 IF NOT EXISTS (SELECT 1 FROM import_book_candidate c JOIN import_row r USING(import_row_id)
    WHERE c.source_filename='agreg.org__data__uploads__rapports__rapport_2026.csv'
      AND c.source_row_number=136 AND r.processing_notes LIKE '%1 exemplaire (1042)%')
 OR NOT EXISTS (SELECT 1 FROM import_book_candidate c JOIN import_row r USING(import_row_id)
    WHERE c.source_filename='agreg.org__data__uploads__rapports__rapport_2026.csv'
      AND c.source_row_number=137 AND r.processing_notes LIKE '%Théorie des groupes (1043)%')
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=1042 AND location_id=1 AND copies=1)
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=1043 AND location_id=1 AND copies=2)
 THEN RAISE EXCEPTION 'Delcourt provenance or holdings not verified'; END IF;
END $$;
