"""Generate this exact ISBN batch from the previously tested guard."""
from pathlib import Path
sql = Path("sql/data/214_metadata_isbn.sql").read_text()
start = sql.index("INSERT INTO isbn_review VALUES")
end = sql.index("CREATE TEMP TABLE snapshot_books")
values = """INSERT INTO isbn_review VALUES
(662,NULL,'9782842250317','Exercices de mathématiques Oraux X-ens Analyse 1'),
(663,NULL,'9782842250331','Exercices de mathématiques Oraux X-ens Analyse 2'),
(676,NULL,'9782340030206','De l’intégration aux probabilités'),
(735,NULL,'9782842251611','Séries de Fourier et ondelettes'),
(882,NULL,'9782868834256','Analyse matricielle — Cours et exercices résolus'),
(933,NULL,'9782340057241','Théorie des groupes'),
(938,NULL,'9782100784615','Exercices et problèmes de cryptographie'),
(3019,NULL,'9782842251352','Exercices de mathématiques oraux X-ENS, analyse 1');
"""
sql = sql[:start] + values + sql[end:]
# The preceding applied batch is an explicit precondition.
sql = sql.replace("IF (SELECT count(*) FROM book_record) <> 2310 OR", "IF NOT EXISTS (SELECT FROM book_record WHERE book_id=791 AND isbn='9782225686405') OR\n    NOT EXISTS (SELECT FROM book_record WHERE book_id=1013 AND isbn='9782364936737') OR\n    (SELECT count(*) FROM book_record) <> 2310 OR")
Path("sql/data/215_metadata_isbn.sql").write_text(sql)
Path("sql/data/215_metadata_isbn_preview.sql").write_text(sql.replace("\nCOMMIT;\n","\nROLLBACK;\n"))
