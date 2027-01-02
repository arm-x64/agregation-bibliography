from pathlib import Path
import re
for old,new in [('build_metadata_417.py','build_metadata_418.py'),('check_date_edition_417_queue.py','check_date_edition_418_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text().replace('417','418').replace('416','417')
 t=re.sub('0955f6[0-9a-f]{58}','b38069063b871dc9f0190dbaebff4cc4a195ed8353f1014a070022c0da365748',t)
 t=re.sub('1e7809[0-9a-f]{58}','8b00ccb30367f051a78e5ba0486bc9cdc27dfa4a91bfffc83ce74c5a724392e0',t)
 t=t.replace('[796,1261,582]','[796,1261,591]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_417_sql_tests.py');t=p.read_text().replace('417','418').replace('1738-eds','1729-eds').replace("'55953','55535'","'55953','55536'").replace("'2320-383','2320-416'","'2320-383','2320-417'")
(p.parent/'build_418_sql_tests.py').write_text(t)
