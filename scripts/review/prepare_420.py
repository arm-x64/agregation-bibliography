from pathlib import Path
import re
for old,new in [('build_metadata_419.py','build_metadata_420.py'),('check_date_edition_419_queue.py','check_date_edition_420_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text().replace('419','420').replace('418','419')
 t=re.sub('49feb7[0-9a-f]{58}','d14e3bdfcb47c7b1a8053cbdeae9f3bafc90aba7f10cc67552ff63d585b42aa7',t)
 t=re.sub('af3945[0-9a-f]{58}','d9c38ce7380bce0e3f6216093f1d4de6d37a9b9570fcc9a91d8bfe92d33c6284',t)
 t=t.replace('[796,1261,598]','[796,1261,603]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_419_sql_tests.py');t=p.read_text().replace('419','420').replace('1722-eds','1717-eds').replace("'55953','55537'","'55953','55538'").replace("'2320-383','2320-418'","'2320-383','2320-419'")
(p.parent/'build_420_sql_tests.py').write_text(t)
