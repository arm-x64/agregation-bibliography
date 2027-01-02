from pathlib import Path
for old,new in [('build_metadata_432.py','build_metadata_433.py'),('check_date_edition_432_queue.py','check_date_edition_433_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text()
 t=t.replace('2b13fd7d556b8735498c5e0d90723a6fc22d3bad7fd4c6db0d1aaa0d3938df7b','BASE_SHA').replace('28320658ebad46b1787468e3e23f50828bcb2289f639030551f655d9149a81c0','QUEUE_SHA')
 t=t.replace('432','433').replace('431','432')
 t=t.replace('BASE_SHA','b8ed60d966ca6923a81127b52d3aeb75180cf720d57432c1b7fc81ea877c65d8').replace('QUEUE_SHA','9df64e2aa57e5cc048f3e2997216eaf70d8a639be8d2a1dc9c7290dc94b2a0c6')
 t=t.replace('[796,1268,651]','[796,1268,659]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_432_sql_tests.py');t=p.read_text().replace('432','433').replace('1669-eds','1661-eds').replace("'55953','55550'","'55953','55551'").replace('2320-431','2320-432')
(p.parent/'build_433_sql_tests.py').write_text(t)
