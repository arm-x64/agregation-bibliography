from pathlib import Path
import re
for old,new in [('build_metadata_407.py','build_metadata_408.py'),('check_date_edition_407_queue.py','check_date_edition_408_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text().replace('407','408').replace('406','407')
 t=re.sub('98a553[0-9a-f]{58}','d17a92702ab23ffdef796386a22b06afbc819c7d506393a892dc4b5cfdbe6cda',t)
 t=re.sub('c00873[0-9a-f]{58}','fb30bd32a0978b2ded89c13513026f576f4b9c0fe11d6d6ac72f3d442bb9d202',t)
 t=t.replace('[796,1247,503]','[796,1250,509]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_407_sql_tests.py');t=p.read_text().replace('407','408').replace('1073-years','1070-years').replace('1817-eds','1811-eds').replace("'55953','55525'","'55953','55526'").replace("'2320-383','2320-406'","'2320-383','2320-407'")
(p.parent/'build_408_sql_tests.py').write_text(t)
