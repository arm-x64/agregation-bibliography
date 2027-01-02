from pathlib import Path
for old,new in [('build_metadata_435.py','build_metadata_436.py'),('check_date_edition_435_queue.py','check_date_edition_436_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text()
 t=t.replace('cac490f4d0a9a4f5d553e45f7807175d4ce757bf10163513276e7682f52da1b6','BASE_SHA').replace('4c71c83879a160793ed4e7acd7da605e2415262e74faa2c1ec7f23b66518016b','QUEUE_SHA')
 t=t.replace('435','436').replace('434','435')
 t=t.replace('BASE_SHA','82fe1a7d6627adaba53a08ada3d748e98c50d4eb8e5b61478f98c5ec3b4bb334').replace('QUEUE_SHA','6d7ec1479bb594c81447886ec3d31b2271ffae35a5164a667fb0059e296226cc')
 t=t.replace('[796,1268,673]','[796,1268,685]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_435_sql_tests.py');t=p.read_text().replace('435','436').replace('1647-eds','1635-eds').replace("'55953','55553'","'55953','55554'").replace('2320-434','2320-435')
(p.parent/'build_436_sql_tests.py').write_text(t)
