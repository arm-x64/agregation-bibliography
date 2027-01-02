from pathlib import Path
for old,new in [('build_metadata_437.py','build_metadata_438.py'),('check_date_edition_437_queue.py','check_date_edition_438_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text()
 t=t.replace('49ac52b8006e69eb3a90480ea78f60cc2b9357b801b90b4a69b4778c478d1c73','BASE_SHA').replace('b4d245a57206c1dd13147f5bc6f9f96f339710ce900b56649508126e4bc8acb6','QUEUE_SHA')
 t=t.replace('437','438').replace('436','437')
 t=t.replace('BASE_SHA','d66132a299bb749afc0c7c5a233bcb4640a7167c824930a0ebca0ae8a3240ad0').replace('QUEUE_SHA','e8b86041e9bb428a847ab5a63839a0f85898380b1803a54cc3c0e535a8f632ad')
 t=t.replace('[796,1268,694]','[796,1268,708]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_437_sql_tests.py');t=p.read_text().replace('437','438').replace('1626-eds','1612-eds').replace("'55953','55555'","'55953','55556'").replace('2320-436','2320-437')
(p.parent/'build_438_sql_tests.py').write_text(t)
