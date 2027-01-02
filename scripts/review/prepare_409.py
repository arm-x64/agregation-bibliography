from pathlib import Path
import re
for old,new in [('build_metadata_408.py','build_metadata_409.py'),('check_date_edition_408_queue.py','check_date_edition_409_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text().replace('408','409').replace('407','408')
 t=re.sub('d17a92[0-9a-f]{58}','7fa3b1bf1fa990c83605357d686bcdeb5f64f0932243bcb3b8752642478db5b9',t)
 t=re.sub('fb30bd[0-9a-f]{58}','910bcaaeaf59e4688fca073d800f77e95f063b373f8e83afe9d42435787b59df',t)
 t=t.replace('[796,1250,509]','[796,1255,512]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_408_sql_tests.py');t=p.read_text().replace('408','409').replace('1070-years','1065-years').replace('1811-eds','1808-eds').replace("'55953','55526'","'55953','55527'").replace("'2320-383','2320-407'","'2320-383','2320-408'")
(p.parent/'build_409_sql_tests.py').write_text(t)
