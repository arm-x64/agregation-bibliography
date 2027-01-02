from pathlib import Path
import re
for old,new in [('build_metadata_418.py','build_metadata_419.py'),('check_date_edition_418_queue.py','check_date_edition_419_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text().replace('418','419').replace('417','418')
 t=re.sub('b38069[0-9a-f]{58}','49feb73feac7258a726f7dcf5a6874f17f81557cbcba5b0af01d537b5b6096b7',t)
 t=re.sub('8b00cc[0-9a-f]{58}','af3945fe2201c43f5e7e18996e4035911bf8235569c4af7989021a254addc30f',t)
 t=t.replace('[796,1261,591]','[796,1261,598]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_418_sql_tests.py');t=p.read_text().replace('418','419').replace('1729-eds','1722-eds').replace("'55953','55536'","'55953','55537'").replace("'2320-383','2320-417'","'2320-383','2320-418'")
(p.parent/'build_419_sql_tests.py').write_text(t)
