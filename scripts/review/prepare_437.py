from pathlib import Path
for old,new in [('build_metadata_436.py','build_metadata_437.py'),('check_date_edition_436_queue.py','check_date_edition_437_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text()
 t=t.replace('82fe1a7d6627adaba53a08ada3d748e98c50d4eb8e5b61478f98c5ec3b4bb334','BASE_SHA').replace('6d7ec1479bb594c81447886ec3d31b2271ffae35a5164a667fb0059e296226cc','QUEUE_SHA')
 t=t.replace('436','437').replace('435','436')
 t=t.replace('BASE_SHA','49ac52b8006e69eb3a90480ea78f60cc2b9357b801b90b4a69b4778c478d1c73').replace('QUEUE_SHA','b4d245a57206c1dd13147f5bc6f9f96f339710ce900b56649508126e4bc8acb6')
 t=t.replace('[796,1268,685]','[796,1268,694]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_436_sql_tests.py');t=p.read_text().replace('436','437').replace('1635-eds','1626-eds').replace("'55953','55554'","'55953','55555'").replace('2320-435','2320-436')
(p.parent/'build_437_sql_tests.py').write_text(t)
