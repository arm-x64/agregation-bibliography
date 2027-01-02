from pathlib import Path
import re
for old,new in [('build_metadata_422.py','build_metadata_423.py'),('check_date_edition_422_queue.py','check_date_edition_423_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text().replace('422','423').replace('421','422')
 t=re.sub('88b8be58[0-9a-f]{56}','8562913bab5027bc18e0d48140a96541f90ad29999bccad48567a5b68dc5aff3',t)
 t=re.sub('45bd81f1[0-9a-f]{56}','c37a9fcff6175f6e79335456ceb82fa036cad6a0bc76021aa5bf62fb7e10f0ea',t)
 t=t.replace('[796,1262,615]','[796,1264,616]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_422_sql_tests.py');t=p.read_text().replace('422','423').replace('1058-years','1056-years').replace('1705-eds','1704-eds').replace("'55953','55540'","'55953','55541'").replace('2320-421','2320-422')
(p.parent/'build_423_sql_tests.py').write_text(t)
