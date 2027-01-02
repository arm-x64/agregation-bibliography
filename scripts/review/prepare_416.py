from pathlib import Path
import re
for old,new in [('build_metadata_415.py','build_metadata_416.py'),('check_date_edition_415_queue.py','check_date_edition_416_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text().replace('415','416').replace('414','415')
 t=re.sub('b0c75d[0-9a-f]{58}','f530529869b400ccd1ec275966a6a637544708293fdfcbd3861951f633a1deb5',t)
 t=re.sub('a73091[0-9a-f]{58}','964beaeb03a058d397b8857add0357df54b4b118fc3633e0b7ff6aaf9996d425',t)
 t=t.replace('[796,1261,566]','[796,1261,576]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_415_sql_tests.py');t=p.read_text().replace('415','416').replace('1754-eds','1744-eds').replace("'55953','55533'","'55953','55534'").replace("'2320-383','2320-414'","'2320-383','2320-415'")
(p.parent/'build_416_sql_tests.py').write_text(t)
