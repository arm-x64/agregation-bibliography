from pathlib import Path
import re
for old,new in [('build_metadata_414.py','build_metadata_415.py'),('check_date_edition_414_queue.py','check_date_edition_415_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text().replace('414','415').replace('413','414')
 t=re.sub('8b39f2[0-9a-f]{58}','b0c75d597a5b20d4ffe39fd89b7338935c43e71f653e218f749a70bcf03da5e1',t)
 t=re.sub('17af06[0-9a-f]{58}','a730918910e2d83413962b0643ecf3cf9e2cae1130cb3eaf5bb93d882e531827',t)
 t=t.replace('[796,1261,551]','[796,1261,566]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_414_sql_tests.py');t=p.read_text().replace('414','415').replace('1769-eds','1754-eds').replace("'55953','55532'","'55953','55533'").replace("'2320-383','2320-413'","'2320-383','2320-414'")
(p.parent/'build_415_sql_tests.py').write_text(t)
