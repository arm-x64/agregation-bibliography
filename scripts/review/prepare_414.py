from pathlib import Path
import re
for old,new in [('build_metadata_413.py','build_metadata_414.py'),('check_date_edition_413_queue.py','check_date_edition_414_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text().replace('413','414').replace('412','413')
 t=re.sub('79c6a3[0-9a-f]{58}','8b39f2d204deb7540dcccbdbf6844298694da78685fb2cf32264332e70888c89',t)
 t=re.sub('0db1b1[0-9a-f]{58}','17af06c4d06418e6457bfd183d5a282f7cc6eaeec7cf67437a19e8c99f205b1c',t)
 t=t.replace('[796,1260,542]','[796,1261,551]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_413_sql_tests.py');t=p.read_text().replace('413','414').replace('1060-years','1059-years').replace('1778-eds','1769-eds').replace("'55953','55531'","'55953','55532'").replace("'2320-383','2320-412'","'2320-383','2320-413'").replace("next((r for r in rows if r['isbn']),next(r for r in rows if r['book_id']=='1250'))","next((r for r in rows if r['isbn']),rows[0])")
(p.parent/'build_414_sql_tests.py').write_text(t)
