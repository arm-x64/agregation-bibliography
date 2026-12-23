from pathlib import Path
sql=Path("sql/data/231_metadata_partial_rosters.sql").read_text()
start=sql.index("INSERT INTO roster_target VALUES")
end=sql.index("CREATE TEMP TABLE old_books")
values="""INSERT INTO roster_target VALUES
(2533,'Cours et exercices d’informatique','Luc ALBERT et al.');
CREATE TEMP TABLE roster_credit(id bigint,position int,first_name text,last_name text,PRIMARY KEY(id,position),UNIQUE(id,first_name,last_name)) ON COMMIT DROP;
INSERT INTO roster_credit VALUES
(2533,1,'Luc','ALBERT'),(2533,2,'Paul','GASTIN'),(2533,3,'Bruno','PETAZZONI'),(2533,4,'Antoine','PETIT'),(2533,5,'Nicolas','PUECH'),(2533,6,'Pascal','WEIL');
"""
sql=sql[:start]+values+sql[end:]
sql=sql.replace("authors)<>1147","authors)<>1159").replace("book_author)<>3585","book_author)<>3621")
Path("sql/data/232_metadata_albert_roster.sql").write_text(sql)
Path("sql/data/232_metadata_albert_roster_preview.sql").write_text(sql.replace("\nCOMMIT;\n","\nROLLBACK;\n"))
sql=Path("sql/data/229_metadata_dated_print.sql").read_text()
start=sql.index("INSERT INTO review_target VALUES")
end=sql.index("CREATE TEMP TABLE old_books")
values="""INSERT INTO review_target VALUES
(1279,'Analyse MP. Cours, méthodes et exercices corrigés','Jean-Marie MONIER','Dunod','Dunod',NULL,2013,'5','5e édition','9782100701162'),
(1284,'Exercices d''algèbre','Pascal ORTIZ',NULL,'Ellipses',NULL,2004,NULL,NULL,'9782729818579'),
(1651,'Mathématiques pour le CAPES et l''agrégation interne','Jean DE BIASI','Ellipses','Ellipses',NULL,2004,'3e édition','3e édition','9782729818555'),
(2533,'Cours et exercices d’informatique','Luc ALBERT; Paul GASTIN; Bruno PETAZZONI; Antoine PETIT; Nicolas PUECH; Pascal WEIL','Vuibert','Vuibert',NULL,1998,NULL,NULL,'9782711786213');
"""
sql=sql[:start]+values+sql[end:]
sql=sql.replace("authors)<>1144","authors)<>1160").replace("book_author)<>3531","book_author)<>3626")
Path("sql/data/233_metadata_print_identifiers.sql").write_text(sql)
Path("sql/data/233_metadata_print_identifiers_preview.sql").write_text(sql.replace("\nCOMMIT;\n","\nROLLBACK;\n"))
