from pathlib import Path
for old,new in [('build_metadata_434.py','build_metadata_435.py'),('check_date_edition_434_queue.py','check_date_edition_435_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text()
 t=t.replace('5936dac058fd007feec04180a31a7a16029ed1114bfbc35428471ff6c68028b4','BASE_SHA').replace('3287508d2a8f8d5d84f8d86e1086646837b0cb416888e4648e97b38cc26e82dc','QUEUE_SHA')
 t=t.replace('434','435').replace('433','434')
 t=t.replace('BASE_SHA','cac490f4d0a9a4f5d553e45f7807175d4ce757bf10163513276e7682f52da1b6').replace('QUEUE_SHA','4c71c83879a160793ed4e7acd7da605e2415262e74faa2c1ec7f23b66518016b')
 t=t.replace('[796,1268,665]','[796,1268,673]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_434_sql_tests.py');t=p.read_text().replace('434','435').replace('1655-eds','1647-eds').replace("'55953','55552'","'55953','55553'").replace('2320-433','2320-434')
(p.parent/'build_435_sql_tests.py').write_text(t)
