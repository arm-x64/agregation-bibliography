from pathlib import Path
import re
for old,new in [('build_metadata_405.py','build_metadata_406.py'),('check_date_edition_405_queue.py','check_date_edition_406_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text().replace('405','406').replace('404','405')
 t=re.sub('e508b2[0-9a-f]{58}','1786cdac92aa78ff52904f043a12550b64d459315446934a3d80b9c5e09ad40f',t)
 t=re.sub('d44c1d[0-9a-f]{58}','6b20e9733cd900faf1f765535518be24e7c05ced6b8473e1eb0c17aec2143a85',t)
 t=t.replace('[796,1242,491]','[796,1244,498]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_405_sql_tests.py');t=p.read_text().replace('405','406').replace('1078-years','1076-years').replace('1829-eds','1822-eds').replace("'55953','55523'","'55953','55524'").replace("'2320-383','2320-404'","'2320-383','2320-405'")
# Guard source references are from 384, whose ISBN literal is not changed by replacing 405.
(p.parent/'build_406_sql_tests.py').write_text(t)
