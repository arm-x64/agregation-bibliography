LOCK TABLE book_record, book_source, book_availability, import_row IN SHARE ROW EXCLUSIVE MODE;
DO $$
DECLARE combined uuid; credit uuid; msg text;
BEGIN
 SELECT import_row_id INTO STRICT combined FROM import_book_candidate
 WHERE source_filename='agreg.org__data__uploads__rapports__rapport_2026.csv' AND source_row_number=136;
 SELECT import_row_id INTO STRICT credit FROM import_book_candidate
 WHERE source_filename='agreg.org__data__uploads__rapports__rapport_2026.csv' AND source_row_number=137;
 IF NOT EXISTS (SELECT 1 FROM book WHERE book_id=1042 AND title='Introduction à la théorie des nombres' AND authors='Jean-Marie DE KONINCK; Armel MERCIER')
 OR NOT EXISTS (SELECT 1 FROM book WHERE book_id=1043 AND title='Théorie des groupes' AND authors='Jean DELCOURT')
 OR (SELECT array_agg(book_id ORDER BY book_id) FROM book_source WHERE import_row_id=combined) IS DISTINCT FROM ARRAY[1042,1043]::bigint[]
 OR (SELECT array_agg(book_id ORDER BY book_id) FROM book_source WHERE import_row_id=credit) IS DISTINCT FROM ARRAY[1043]::bigint[]
 OR NOT EXISTS (SELECT 1 FROM import_row WHERE import_row_id=combined AND raw_data::text LIKE '%DE KONNINCK%' AND raw_data::text LIKE '%Théorie des groupes%')
 OR NOT EXISTS (SELECT 1 FROM import_row WHERE import_row_id=credit AND raw_data::text LIKE '%DELCOURT%' AND raw_data::text LIKE '%Dunod%')
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=1042 AND location_id=1 AND copies=1)
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=1043 AND location_id=1 AND copies=2)
 THEN RAISE EXCEPTION 'Delcourt jury provenance or holdings no longer match the reviewed snapshot'; END IF;
 msg := 'Rapport du jury 2026, p. 163–164 : cette ligne extraite réunit deux notices. De Koninck et Mercier : Introduction à la théorie des nombres, Modulo, 1 exemplaire (1042). Le titre et les 2 exemplaires de Théorie des groupes appartiennent à Jean Delcourt (1043), dont le crédit et Dunod figurent dans la ligne importée suivante.';
 UPDATE import_row SET processing_notes=concat_ws(E'\n',nullif(processing_notes,''),msg)
 WHERE import_row_id=combined AND strpos(coalesce(processing_notes,''),msg)=0;
 msg := 'Rapport du jury 2026, p. 164 : DELCOURT J. et Dunod complètent la notice Théorie des groupes (1043), dont le titre et les 2 exemplaires ont été extraits à la fin de la ligne importée précédente. Ne pas attribuer ce titre à De Koninck et Mercier.';
 UPDATE import_row SET processing_notes=concat_ws(E'\n',nullif(processing_notes,''),msg)
 WHERE import_row_id=credit AND strpos(coalesce(processing_notes,''),msg)=0;
 IF NOT EXISTS (SELECT 1 FROM import_row WHERE import_row_id=combined AND processing_notes LIKE '%1 exemplaire (1042)%')
 OR NOT EXISTS (SELECT 1 FROM import_row WHERE import_row_id=credit AND processing_notes LIKE '%Théorie des groupes (1043)%')
 THEN RAISE EXCEPTION 'Delcourt provenance notes not stored'; END IF;
END $$;
SELECT book_id,location_id,copies FROM book_availability WHERE book_id IN (1042,1043) ORDER BY book_id,location_id;
