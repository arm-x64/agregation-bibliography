from pathlib import Path
sql=Path("sql/data/227_metadata_dated_print.sql").read_text()
start=sql.index("INSERT INTO review_target VALUES")
end=sql.index("CREATE TEMP TABLE old_books")
values="""INSERT INTO review_target VALUES
(1470,'Algèbre linéaire : Réduction des endomorphismes','Roger MANSUY; Rached MNEIMNÉ','De Boeck','Vuibert',2016,2016,'2e édition','2e édition','9782311404050'),
(2219,'Probability: Theory and Examples','Rick DURRETT','Cambridge University Press','Cambridge University Press',2019,2019,'5th edition','5th edition','9781108473682'),
(3026,'Analyse mathématique II','Roger GODEMENT','Springer','Springer',2003,2003,'2e édition corrigée','2e édition corrigée','9783540006558'),
(3053,'Petit guide de calcul différentiel à l’usage de la licence et de l’agrégation','François ROUVIÈRE','Cassini','Cassini',2003,2003,'2e édition revue et augmentée','2e édition revue et augmentée','9782842250690'),
(3059,'Topologie, calcul différentiel et variable complexe — Cours et exercices','Jean SAINT RAYMOND','Calvage & Mounet','Calvage & Mounet',2008,2008,'Nouvelle édition','Nouvelle édition','9782916352077'),
(3089,'Algebra','Serge LANG','Springer','Springer',2002,2002,'Revised 3rd ed.','Revised 3rd ed.','9780387953854'),
(3115,'Topology from the Differentiable Viewpoint','John W. MILNOR','Princeton','Princeton',1997,1997,'Revised reprint','Revised reprint','9780691048338');
"""
sql=sql[:start]+values+sql[end:]
Path("sql/data/228_metadata_dated_print.sql").write_text(sql)
Path("sql/data/228_metadata_dated_print_preview.sql").write_text(sql.replace("\nCOMMIT;\n","\nROLLBACK;\n"))
