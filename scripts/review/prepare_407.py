from pathlib import Path
import re
for old,new in [('build_metadata_406.py','build_metadata_407.py'),('check_date_edition_406_queue.py','check_date_edition_407_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text().replace('406','407').replace('405','406')
 t=re.sub('1786cd[0-9a-f]{58}','98a55368f442c045d04d5bb44f28d61ed9d7da7523436fc47255d996e912d058',t)
 t=re.sub('6b20e9[0-9a-f]{58}','c00873174a3812beab15ea1a68e7f928ae80bfebc0d983fb521f569b4be9d974',t)
 t=t.replace('[796,1244,498]','[796,1247,503]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_406_sql_tests.py');t=p.read_text().replace('406','407').replace('1076-years','1073-years').replace('1822-eds','1817-eds').replace("'55953','55524'","'55953','55525'").replace("'2320-383','2320-405'","'2320-383','2320-406'")
(p.parent/'build_407_sql_tests.py').write_text(t)
