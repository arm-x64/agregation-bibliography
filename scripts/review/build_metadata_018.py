from pathlib import Path
sql=Path("sql/data/230_metadata_partial_rosters.sql").read_text()
start=sql.index("INSERT INTO roster_target VALUES")
end=sql.index("CREATE TEMP TABLE old_books")
values="""INSERT INTO roster_target VALUES
(376,'Mathématiques L1','Jean-Pierre MARCO; Laurent LAZZARINI; Hassan BOUALEM; Robert BROUZET et al.'),
(499,'Math L2, Cours complet avec 700 tests et exercices corrigés','Joël BENOIST et al.'),
(1029,'MATHS MPSI-MP2I','Michaël BAGES et al.'),
(1033,'Mathématique L1','Hassan BOUALEM; Robert BROUZET; Bernhard ELSNER; Laurent KACZMAREK et al.'),
(1081,'Mathématiques : Algèbre L3','Aviva SZPIRGLAS et al.');
CREATE TEMP TABLE roster_credit(id bigint,position int,first_name text,last_name text,PRIMARY KEY(id,position),UNIQUE(id,first_name,last_name)) ON COMMIT DROP;
INSERT INTO roster_credit VALUES
(376,1,'Jean-Pierre','MARCO'),(376,2,'Laurent','LAZZARINI'),(376,3,'Hassan','BOUALEM'),(376,4,'Robert','BROUZET'),(376,5,'Bernhard','ELSNER'),(376,6,'Laurent','KACZMAREK'),(376,7,'Denis','PENNEQUIN'),
(499,1,'Joël','BENOIST'),(499,2,'Hassan','BOUALEM'),(499,3,'Robert','BROUZET'),(499,4,'Alexandre','CABOT'),(499,5,'Marie-Line','CHABANOL'),(499,6,'Jacques','FÉJOZ'),(499,7,'Laurent','LAZZARINI'),(499,8,'Roger','MANSUY'),(499,9,'Laurent','MESNAGER'),(499,10,'Sihem','MESNAGER'),(499,11,'Denis','PENNEQUIN'),(499,12,'Alain','YGER'),(499,13,'Mohamed','ZARRABI'),
(1029,1,'Michaël','BAGES'),(1029,2,'Pierre','BERNARD'),(1029,3,'Christine','LAGRANGE'),(1029,4,'Jérôme','LEVIE'),(1029,5,'Mathieu','MANSUY'),(1029,6,'Julien','FRESLON'),(1029,7,'Marie','HÉZARD'),(1029,8,'Jérôme','POINEAU'),(1029,9,'Amaury','FRESLON'),
(1033,1,'Hassan','BOUALEM'),(1033,2,'Robert','BROUZET'),(1033,3,'Bernhard','ELSNER'),(1033,4,'Laurent','KACZMAREK'),(1033,5,'Denis','PENNEQUIN'),
(1081,1,'Aviva','SZPIRGLAS'),(1081,2,'François','ARNAULT'),(1081,3,'Gilles','BAILLY-MAÎTRE'),(1081,4,'Yves','BENJAMIN'),(1081,5,'Philippe','DU BOIS'),(1081,6,'Lionel','DUCOS'),(1081,7,'Aurélien','GALATEAU'),(1081,8,'Henri','LOMBARDI'),(1081,9,'Cécile','POIRIER'),(1081,10,'Claude','QUITTÉ'),(1081,11,'Maxime','REBOUT'),(1081,12,'Matthieu','ROMAGNY'),(1081,13,'Julien','ROQUES');
"""
sql=sql[:start]+values+sql[end:]
sql=sql.replace("authors)<>1144","authors)<>1147").replace("book_author)<>3531","book_author)<>3585")
Path("sql/data/231_metadata_partial_rosters.sql").write_text(sql)
Path("sql/data/231_metadata_partial_rosters_preview.sql").write_text(sql.replace("\nCOMMIT;\n","\nROLLBACK;\n"))
