from pathlib import Path
import re
for old,new in [('build_metadata_426.py','build_metadata_427.py'),('check_date_edition_426_queue.py','check_date_edition_427_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text().replace('426','427').replace('425','426')
 t=re.sub('3408f92e[0-9a-f]{56}','dacd9887ee59ac2ba005ac306d0359c31b937f5173402c26f1b025b5ac37f4e5',t)
 t=re.sub('35340e33[0-9a-f]{56}','ec28c6fdaecc183c7b82dcdec680f959e2d859990fe2f62206e3030d47c28908',t)
 t=t.replace('[796,1265,622]','[796,1265,628]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_426_sql_tests.py');t=p.read_text().replace('426','427').replace('1698-eds','1692-eds').replace("'55953','55544'","'55953','55545'").replace('2320-425','2320-426')
(p.parent/'build_427_sql_tests.py').write_text(t)
