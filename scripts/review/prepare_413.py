from pathlib import Path
import re
for old,new in [('build_metadata_412.py','build_metadata_413.py'),('check_date_edition_412_queue.py','check_date_edition_413_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text().replace('412','413').replace('411','412')
 t=re.sub('554628[0-9a-f]{58}','79c6a36f2101cb97fe0e273a851ff763c5036bb7eff11d170958896bcfd5ea1b',t)
 t=re.sub('9228e9[0-9a-f]{58}','0db1b10327242cdbdec0915454c4514f74e20010e1b708e02a0bdde19c5919e7',t)
 t=t.replace('[796,1258,535]','[796,1260,542]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_412_sql_tests.py');t=p.read_text().replace('412','413').replace('1062-years','1060-years').replace('1785-eds','1778-eds').replace("'55953','55530'","'55953','55531'").replace("'2320-383','2320-411'","'2320-383','2320-412'")
(p.parent/'build_413_sql_tests.py').write_text(t)
