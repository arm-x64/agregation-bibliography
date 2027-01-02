from pathlib import Path
for old,new in [('build_metadata_429.py','build_metadata_430.py'),('check_date_edition_429_queue.py','check_date_edition_430_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text().replace('429','430').replace('428','429')
 t=t.replace('c0e7054724279ec0dac7fc82bf2d77c98754d9179fc96264714ce8d9a529a188','aed09e264f05218d94d9190b85631c33616091d2ead565a99a5b4e9c092bc739')
 # previous text replacements can mutate embedded hash
 import re
 t=re.sub("(?<=SHA=')[0-9a-f]{64}",'aed09e264f05218d94d9190b85631c33616091d2ead565a99a5b4e9c092bc739',t)
 t=re.sub("(?<=hexdigest\(\)==')[0-9a-f]{64}",lambda m:'3cd5db7cbd2bcc5d754827c4318928562484e625977fe92e6eb27159d5fb32db' if m.group().startswith('c6c73f') else 'aed09e264f05218d94d9190b85631c33616091d2ead565a99a5b4e9c092bc739',t)
 t=t.replace('[796,1265,638]','[796,1268,642]')
 t=t.replace("assert b[field] is None and (q['status']=='A_REVOIR' or (i in {490,510,1420} and field=='publication_year' and q['status']=='HOLD_DATE'))","assert b[field] is None and q['status']=='A_REVOIR'")
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_429_sql_tests.py');t=p.read_text().replace('429','430').replace('1055-years','1052-years').replace('1682-eds','1678-eds').replace("'55953','55547'","'55953','55548'").replace('2320-428','2320-429')
(p.parent/'build_430_sql_tests.py').write_text(t)
