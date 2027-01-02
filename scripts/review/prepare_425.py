from pathlib import Path
import re
for old,new in [('build_metadata_424.py','build_metadata_425.py'),('check_date_edition_424_queue.py','check_date_edition_425_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text().replace('424','425').replace('423','424')
 t=re.sub('504d0385[0-9a-f]{56}','e8926295aa95f0f8c86fa0f0692f01e00082e737f1f482266e3151111bb8b6cb',t)
 t=re.sub('4db97aff[0-9a-f]{56}','633496458f9cf2804e3a1e3f95efabd029d0950420bb9329801c51f4d936d495',t)
 t=t.replace('[796,1264,619]','[796,1264,622]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_424_sql_tests.py');t=p.read_text().replace('424','425').replace('1701-eds','1698-eds').replace("'55953','55542'","'55953','55543'").replace('2320-423','2320-424')
(p.parent/'build_425_sql_tests.py').write_text(t)
