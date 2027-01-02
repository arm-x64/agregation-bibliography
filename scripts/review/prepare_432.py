from pathlib import Path
for old,new in [('build_metadata_431.py','build_metadata_432.py'),('check_date_edition_431_queue.py','check_date_edition_432_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text()
 t=t.replace('5007c12a6ea1d6166b987f4e7d0d634c574c28fe12c219b81d62c8c2d51cb188','BASE_SHA').replace('f49a5ee2bf2fd2e737866315d433edec9e562bce16daf34db023813f6f35f67e','QUEUE_SHA')
 t=t.replace('431','432').replace('430','431')
 t=t.replace('BASE_SHA','2b13fd7d556b8735498c5e0d90723a6fc22d3bad7fd4c6db0d1aaa0d3938df7b').replace('QUEUE_SHA','28320658ebad46b1787468e3e23f50828bcb2289f639030551f655d9149a81c0')
 t=t.replace('[796,1268,647]','[796,1268,651]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_431_sql_tests.py');t=p.read_text().replace('431','432').replace('1673-eds','1669-eds').replace("'55953','55549'","'55953','55550'").replace('2320-430','2320-431')
(p.parent/'build_432_sql_tests.py').write_text(t)
