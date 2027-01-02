from pathlib import Path
for old,new in [('build_metadata_433.py','build_metadata_434.py'),('check_date_edition_433_queue.py','check_date_edition_434_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text()
 t=t.replace('b8ed60d966ca6923a81127b52d3aeb75180cf720d57432c1b7fc81ea877c65d8','BASE_SHA').replace('9df64e2aa57e5cc048f3e2997216eaf70d8a639be8d2a1dc9c7290dc94b2a0c6','QUEUE_SHA')
 t=t.replace('433','434').replace('432','433')
 t=t.replace('BASE_SHA','5936dac058fd007feec04180a31a7a16029ed1114bfbc35428471ff6c68028b4').replace('QUEUE_SHA','3287508d2a8f8d5d84f8d86e1086646837b0cb416888e4648e97b38cc26e82dc')
 t=t.replace('[796,1268,659]','[796,1268,665]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_433_sql_tests.py');t=p.read_text().replace('433','434').replace('1661-eds','1655-eds').replace("'55953','55551'","'55953','55552'").replace('2320-432','2320-433')
(p.parent/'build_434_sql_tests.py').write_text(t)
