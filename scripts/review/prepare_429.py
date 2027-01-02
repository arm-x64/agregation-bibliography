from pathlib import Path
import re
for old,new in [('build_metadata_428.py','build_metadata_429.py'),('check_date_edition_428_queue.py','check_date_edition_429_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text().replace('428','429').replace('427','428')
 t=re.sub('137f90aa[0-9a-f]{56}','c0e7054724279ec0dac7fc82bf2d77c98754d9179fc96264714ce8d9a529a188',t)
 t=re.sub('9e91af0c[0-9a-f]{56}','c6c73f7432372debc5cb2175b17926e178cfc3d4134ab0aa4b410e4c14f8d31d',t)
 t=t.replace('[796,1265,632]','[796,1265,638]')
 t=t.replace("assert b[field] is None and q['status']=='A_REVOIR'","assert b[field] is None and (q['status']=='A_REVOIR' or (i in {490,510,1420} and field=='publication_year' and q['status']=='HOLD_DATE'))")
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_428_sql_tests.py');t=p.read_text().replace('428','429').replace('1688-eds','1682-eds').replace("'55953','55546'","'55953','55547'").replace('2320-427','2320-428')
(p.parent/'build_429_sql_tests.py').write_text(t)
