from pathlib import Path
import re
for old,new in [('build_metadata_404.py','build_metadata_405.py'),('check_date_edition_404_queue.py','check_date_edition_405_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text().replace('404','405').replace('403','404')
 # sequential replace above is safe for file identifiers, reset hashes explicitly
 t=re.sub('6a6fe7b[0-9a-f]{57}','e508b2836312781964c81cce9aaf9af32f12c1f51393b74ff082340a4c95e401',t)
 t=re.sub('d15ca0[0-9a-f]{58}','d44c1ddc5235b37bac439b3b4b92d13db3ee2ddaa9f5b749184519b071b0a9a3',t)
 t=t.replace('[796,1240,486]','[796,1242,491]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_404_sql_tests.py');t=p.read_text().replace('404','405').replace('1080-years','1078-years').replace('1834-eds','1829-eds').replace("'55953','55522'","'55953','55523'").replace("'2320-383','2320-403'","'2320-383','2320-404'").replace("== 7 ]]","== '+str(n)+' ]]")
t=t.replace('9783540314219','9783540314219').replace('3540314210','3540314210')
t=t.replace("fixture=str(rows[0]['book_id'])","fixture=str(next(r for r in rows if r['isbn'])['book_id'])")
(p.parent/'build_405_sql_tests.py').write_text(t)
