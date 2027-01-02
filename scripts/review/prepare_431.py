from pathlib import Path
for old,new in [('build_metadata_430.py','build_metadata_431.py'),('check_date_edition_430_queue.py','check_date_edition_431_queue.py')]:
 p=Path('scripts/review')/old;t=p.read_text()
 t=t.replace('aed09e264f05218d94d9190b85631c33616091d2ead565a99a5b4e9c092bc739','BASE_SHA').replace('3cd5db7cbd2bcc5d754827c4318928562484e625977fe92e6eb27159d5fb32db','QUEUE_SHA')
 t=t.replace('430','431').replace('429','430')
 t=t.replace('BASE_SHA','5007c12a6ea1d6166b987f4e7d0d634c574c28fe12c219b81d62c8c2d51cb188').replace('QUEUE_SHA','f49a5ee2bf2fd2e737866315d433edec9e562bce16daf34db023813f6f35f67e')
 t=t.replace('[796,1268,642]','[796,1268,647]')
 (p.parent/new).write_text(t)
p=Path('scripts/review/build_430_sql_tests.py');t=p.read_text().replace('430','431').replace('1678-eds','1673-eds').replace("'55953','55548'","'55953','55549'").replace('2320-429','2320-430')
(p.parent/'build_431_sql_tests.py').write_text(t)
