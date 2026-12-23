from pathlib import Path
sql=Path("sql/data/225_metadata_dated_isbn.sql").read_text()
sql=sql.replace("isbn text NOT NULL UNIQUE","old_isbn text,isbn text NOT NULL UNIQUE")
start=sql.index("INSERT INTO review_target VALUES")
end=sql.index("CREATE TEMP TABLE old_books")
values="""INSERT INTO review_target VALUES
(963,'Arithmétique et cryptologie','Gilles BAILLY-MAÎTRE','Ellipses','Ellipses',2021,2021,'2e édition','2e édition','9782340046191','9782340046726'),
(981,'Analyse numérique','Francis FILBET','Dunod','Dunod',2013,2013,'2e édition','2e édition',NULL,'9782100600540'),
(982,'Algèbre et calcul formel','Loïc FOISSY; Odile FLEURY; Alain NINET','Ellipses','Ellipses',2023,2023,'2e édition','2e édition',NULL,'9782340080010'),
(997,'Exercices et problèmes de cryptographie','Damien VERGNAUD','Dunod','Dunod',2018,2018,'3e édition','3e édition',NULL,'9782100787111'),
(3204,'De l''intégration aux probabilités','Olivier GARET; Aline KURTZMANN','Ellipses','Ellipses',2019,2019,'2e édition augmentée','2e édition augmentée',NULL,'9782340057005');
"""
sql=sql[:start]+values+sql[end:]
sql=sql.replace("b.isbn IS NOT NULL","b.isbn IS DISTINCT FROM v.old_isbn")
sql=sql.replace(" IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id<>v.id"," IF EXISTS(SELECT FROM book_availability WHERE book_id IN (SELECT id FROM review_target)) OR NOT EXISTS(SELECT FROM book_record WHERE book_id=486 AND isbn IS NULL AND publication_year=2012) OR NOT EXISTS(SELECT FROM book_record WHERE book_id=651 AND isbn='9782100599103') OR NOT EXISTS(SELECT FROM book_record WHERE book_id=656 AND isbn='9782340016682') OR NOT EXISTS(SELECT FROM book_record WHERE book_id=1006 AND isbn='2340078563') OR NOT EXISTS(SELECT FROM book_record WHERE book_id=938 AND isbn='9782100784615') OR NOT EXISTS(SELECT FROM book_record WHERE book_id=676 AND isbn='9782340030206') THEN RAISE EXCEPTION 'Digital or print sibling precondition failed'; END IF;\n IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id<>v.id")
Path("sql/data/226_metadata_digital_isbn.sql").write_text(sql)
Path("sql/data/226_metadata_digital_isbn_preview.sql").write_text(sql.replace("\nCOMMIT;\n","\nROLLBACK;\n"))
