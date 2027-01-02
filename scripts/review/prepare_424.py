from pathlib import Path
import re
for old,new in [('build_metadata_423.py','build_metadata_424.py'),('check_date_edition_423_queue.py','check_date_edition_424_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text().replace('423','424').replace('422','423')
 t=re.sub('8562913b[0-9a-f]{56}','504d0385d121f9715920bb958c43462cac62096c3d6ac0195ff6bfe04b2eb8c9',t)
 t=re.sub('c37a9fcf[0-9a-f]{56}','4db97affab1c810587447640a097a5c6c1212498bf020166bf9084daccd0ec5c',t)
 t=t.replace('[796,1264,616]','[796,1264,619]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_423_sql_tests.py');t=p.read_text().replace('423','424').replace('1704-eds','1701-eds').replace("'55953','55541'","'55953','55542'").replace('2320-422','2320-423')
(p.parent/'build_424_sql_tests.py').write_text(t)
