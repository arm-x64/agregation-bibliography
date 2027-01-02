from pathlib import Path
import re
for old,new in [('build_metadata_427.py','build_metadata_428.py'),('check_date_edition_427_queue.py','check_date_edition_428_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text().replace('427','428').replace('426','427')
 t=re.sub('dacd9887[0-9a-f]{56}','137f90aa5c86c196fcd42d7e59b41bc4260389f62903d7c6f1175cf5db03b803',t)
 t=re.sub('ec28c6fd[0-9a-f]{56}','9e91af0c213f636ecece8b05799c04ff71ec44d30b0fd86c3ea77163f8e12c48',t)
 t=t.replace('[796,1265,628]','[796,1265,632]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_427_sql_tests.py');t=p.read_text().replace('427','428').replace('1692-eds','1688-eds').replace("'55953','55545'","'55953','55546'").replace('2320-426','2320-427')
(p.parent/'build_428_sql_tests.py').write_text(t)
