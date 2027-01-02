from pathlib import Path
import re
for old,new in [('build_metadata_410.py','build_metadata_411.py'),('check_date_edition_410_queue.py','check_date_edition_411_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text().replace('410','411').replace('409','410')
 t=re.sub('b5b8a0[0-9a-f]{58}','2ca0ea4d5767f745b67075ce10f9855ed35fec9f1fa46fa6b5859c0ea0ca4194',t)
 t=re.sub('27202f[0-9a-f]{58}','0e66bb17fd307e2d0acdb032d68d772fdf1c1de6ed0f141fb5ebd524fe1634c2',t)
 t=t.replace('[796,1257,518]','[796,1257,527]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_410_sql_tests.py');t=p.read_text().replace('410','411').replace('1802-eds','1793-eds').replace("'55953','55528'","'55953','55529'").replace("'2320-383','2320-409'","'2320-383','2320-410'")
(p.parent/'build_411_sql_tests.py').write_text(t)
