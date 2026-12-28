from pathlib import Path
src=Path("sql/data/232_metadata_albert_roster.sql").read_text()
src=src.replace("(2533,'Cours et exercices d’informatique','Luc ALBERT et al.');","(403,'Tout-en-un MP/MP* MPI/MPI*','Claude DESCHAMPS; François MOULIN et al.');")
src=src.replace("(2533,1,'Luc','ALBERT'),(2533,2,'Paul','GASTIN'),(2533,3,'Bruno','PETAZZONI'),(2533,4,'Antoine','PETIT'),(2533,5,'Nicolas','PUECH'),(2533,6,'Pascal','WEIL');","(403,1,'Claude','DESCHAMPS'),(403,2,'François','MOULIN'),(403,3,'Emmanuel','DELSINNE'),(403,4,'François','LUSSIER'),(403,5,'Chloé','MULLAERT'),(403,6,'Serge','NICOLAS'),(403,7,'Jean','NOUGAYRÈDE'),(403,8,'Claire','TÊTE');")
src=src.replace("<>1159","<>1162").replace("<>3621","<>3629")
src=src.replace("OR NOT r.additional_authors", "OR b.publisher IS NOT NULL OR b.publication_year IS NOT NULL OR b.edition_label IS NOT NULL OR b.isbn IS NOT NULL OR NOT r.additional_authors")
src=src.replace(" IF EXISTS(SELECT FROM roster_credit v WHERE", """ IF (SELECT count(*) FROM book_source WHERE book_id=403)<>1 OR NOT EXISTS(SELECT FROM book_source s JOIN import_row i USING(import_row_id) JOIN import_batch ib USING(batch_id) WHERE s.book_id=403 AND ib.source_filename='agreg-maths.fr__livres.csv' AND i.raw_data->>'title'='Tout-en-un MP/MP* MPI/MPI*' AND i.raw_data->>'author'='Claude Deschamps, François Moulin, et al.') THEN RAISE EXCEPTION 'Source identity mismatch'; END IF;
 IF EXISTS(SELECT FROM roster_credit v WHERE""",1)
src=src.replace("SET additional_authors=false", "SET additional_authors=false,publisher='Dunod',publication_year=2022,edition_label='6e édition'")
src=src.replace("(to_jsonb(s)-'additional_authors') IS DISTINCT FROM (to_jsonb(b)-'additional_authors')","(to_jsonb(s)-'additional_authors'-'publisher'-'publication_year'-'edition_label') IS DISTINCT FROM (to_jsonb(b)-'additional_authors'-'publisher'-'publication_year'-'edition_label') OR (s.book_id<>403 AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))")
src=src.replace(" IF EXISTS(SELECT * FROM old_authors", """ IF NOT EXISTS(SELECT FROM book_record WHERE book_id=403 AND publisher='Dunod' AND publication_year=2022 AND edition_label='6e édition' AND isbn IS NULL AND NOT additional_authors) THEN RAISE EXCEPTION 'Metadata update failed'; END IF;
 IF EXISTS(SELECT * FROM old_authors""",1)
src=src.replace("SELECT book_id,title,authors,isbn FROM book", "SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book")
assert "2533" not in src and "1159" not in src and "3621" not in src
p=Path("sql/data/235_metadata_deschamps_roster.sql")
p.write_text(src)
p.with_name("235_metadata_deschamps_roster_preview.sql").write_text(src.replace("COMMIT;","ROLLBACK;"))
