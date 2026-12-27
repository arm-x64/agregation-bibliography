from metadata_sql import read_sql, write_pair
sql=read_sql("sql/data/228_metadata_dated_print.sql")
start=sql.index("INSERT INTO review_target VALUES")
end=sql.index("CREATE TEMP TABLE old_books")
values="""INSERT INTO review_target VALUES
(3017,'Calcul des probabilités','Dominique FOATA; Aimé FUCHS; Jacques FRANCHI','Dunod','Dunod',2012,2012,'Collection Sciences sup','3e édition (collection Sciences sup)','9782100574247'),
(3039,'Analyse pour la licence','Jean-Pierre MARCO','Dunod','Dunod',2002,2002,'2e édition','2e édition','9782100064045'),
(3067,'Trigonometric series','Antoni ZYGMUND','Cambridge Mathematical Library','Cambridge University Press',2003,2003,'3e édition, volumes I et II réunis','3e édition, volumes I et II réunis','9780521890533'),
(3094,'Basic Algebra','Nathan JACOBSON','W. H. Freeman & Co.','W. H. Freeman & Co.',1989,1989,'2nd ed., vol. II','2nd ed., vol. II','9780716719335'),
(3097,'A Classical Introduction to Modern Number Theory','Kenneth IRELAND; Michael ROSEN','Springer','Springer',1990,1990,'2nd ed.','2nd ed.','9780387973296'),
(3102,'An Introduction to the Theory of Groups','Joseph J. ROTMAN','Springer','Springer',1995,1995,'4th ed.','4th ed.','9780387942858'),
(3108,'Geometry','Michèle AUDIN','Springer','Springer',2002,2002,'Universitext','Universitext','9783540434986');
"""
sql=sql[:start]+values+sql[end:]
write_pair("sql/data/229_metadata_dated_print.sql", sql)
