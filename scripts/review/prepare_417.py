from pathlib import Path
import re
for old,new in [('build_metadata_416.py','build_metadata_417.py'),('check_date_edition_416_queue.py','check_date_edition_417_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text().replace('416','417').replace('415','416')
 t=re.sub('f53052[0-9a-f]{58}','0955f684328b1551e945706e3b932ca6fa73474b6ac72a6220c9be0e9375396d',t)
 t=re.sub('964bea[0-9a-f]{58}','1e780903ee84100e0aee3c4b5ea184ef5de975f2f3d7ff7c1cb8f06ae79c062d',t)
 t=t.replace('[796,1261,576]','[796,1261,582]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_416_sql_tests.py');t=p.read_text().replace('416','417').replace('1744-eds','1738-eds').replace("'55953','55534'","'55953','55535'").replace("'2320-383','2320-415'","'2320-383','2320-416'")
(p.parent/'build_417_sql_tests.py').write_text(t)
