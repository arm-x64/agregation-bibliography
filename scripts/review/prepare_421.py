from pathlib import Path
import re
for old,new in [('build_metadata_420.py','build_metadata_421.py'),('check_date_edition_420_queue.py','check_date_edition_421_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text().replace('420','421').replace('419','420')
 t=re.sub('d14e3bdf[0-9a-f]{56}','6d19c7d9412cc8ad3632c64f41a07db3e2179ddd360257610ab60061cdde5c27',t)
 t=re.sub('d9c38ce7[0-9a-f]{56}','5fd48a8e440374219ea5ee666e35d703c36ce13f441434e5f5967435bbac227c',t)
 t=t.replace('[796,1261,603]','[796,1262,603]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_420_sql_tests.py');t=p.read_text().replace('420','421').replace('1059-years','1058-years').replace("'55953','55538'","'55953','55539'").replace('2320-419','2320-420')
(p.parent/'build_421_sql_tests.py').write_text(t)
