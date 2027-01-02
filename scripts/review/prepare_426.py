from pathlib import Path
import re
for old,new in [('build_metadata_425.py','build_metadata_426.py'),('check_date_edition_425_queue.py','check_date_edition_426_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text().replace('425','426').replace('424','425')
 t=re.sub('e8926295[0-9a-f]{56}','3408f92e2ed1a622cb39beb92968aff3274d167b09eb7208d4850f7a89f0d432',t)
 t=re.sub('63349645[0-9a-f]{56}','35340e33cda6c988431d8c55aaea6727a27c2c3ebfc50507891540f1d2e1e9bc',t)
 t=t.replace('[796,1264,622]','[796,1265,622]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_425_sql_tests.py');t=p.read_text().replace('425','426').replace('1056-years','1055-years').replace("'55953','55543'","'55953','55544'").replace('2320-424','2320-425')
(p.parent/'build_426_sql_tests.py').write_text(t)
