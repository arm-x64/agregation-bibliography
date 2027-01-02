from pathlib import Path
import re
for old,new in [('build_metadata_421.py','build_metadata_422.py'),('check_date_edition_421_queue.py','check_date_edition_422_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text().replace('421','422').replace('420','421')
 t=re.sub('6d19c7d9[0-9a-f]{56}','88b8be58b207e0092f88c4085a646eddd3e17bb819846c3836676fa012ac68e9',t)
 t=re.sub('5fd48a8e[0-9a-f]{56}','45bd81f171b331d4f208cadd403b75ccb46d553d274b8c23d9b27739afdd34d3',t)
 t=t.replace('[796,1262,603]','[796,1262,615]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_421_sql_tests.py');t=p.read_text().replace('421','422').replace('1717-eds','1705-eds').replace("'55953','55539'","'55953','55540'").replace('2320-420','2320-421')
(p.parent/'build_422_sql_tests.py').write_text(t)
# Keep baseline fixture literals intact, not checkpoint-number replacements.
p=Path('scripts/review/build_422_sql_tests.py')
p.write_text(p.read_text().replace('9783540314229','9783540314219').replace('3540314220','3540314210'))
