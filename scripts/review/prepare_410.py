from pathlib import Path
import re
for old,new in [('build_metadata_409.py','build_metadata_410.py'),('check_date_edition_409_queue.py','check_date_edition_410_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text().replace('409','410').replace('408','409')
 t=re.sub('7fa3b1[0-9a-f]{58}','b5b8a06b26ba84d14de226152a4a4326de5bae7e57b9b11a52d7a580b52d5e73',t)
 t=re.sub('910bca[0-9a-f]{58}','27202f66694fda0302b447f8f115937489350840dae160bfffe0c13f811b4b5c',t)
 t=t.replace('[796,1255,512]','[796,1257,518]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_409_sql_tests.py');t=p.read_text().replace('409','410').replace('1065-years','1063-years').replace('1808-eds','1802-eds').replace("'55953','55527'","'55953','55528'").replace("'2320-383','2320-408'","'2320-383','2320-409'")
(p.parent/'build_410_sql_tests.py').write_text(t)
