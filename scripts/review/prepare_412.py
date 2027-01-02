from pathlib import Path
import re
for old,new in [('build_metadata_411.py','build_metadata_412.py'),('check_date_edition_411_queue.py','check_date_edition_412_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text().replace('411','412').replace('410','411')
 t=re.sub('2ca0ea[0-9a-f]{58}','554628d0e84209cd71a7cc895c01883afe418001d48f155eb39158ebd5a923c7',t)
 t=re.sub('0e66bb[0-9a-f]{58}','9228e9e9f18bd13f1e875f1708e5408f34abf8639a3fc65a067923429886e95f',t)
 t=t.replace('[796,1257,527]','[796,1258,535]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_411_sql_tests.py');t=p.read_text().replace('411','412').replace('1063-years','1062-years').replace('1793-eds','1785-eds').replace("'55953','55529'","'55953','55530'").replace("'2320-383','2320-410'","'2320-383','2320-411'")
(p.parent/'build_412_sql_tests.py').write_text(t)
