from pathlib import Path
p=Path('data/review/metadata/README.md')
s=p.read_text()
s=s.replace('| After batch 008 |','| After batch 008 | After batch 009 |').replace('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|','|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
values={'Records':2310,'Blank ISBN':2146,'Non-empty ISBN failing format/checksum':0,'Missing publication year':1717,'Unspecified edition label':2088,'Missing publisher':986,'Blank displayed author':42,'Partial author list':22,'Unresolved author credits':7}
s='\n'.join(line+f' {values[line.split("|")[1].strip()]} |' if line.startswith('| ') and line.split('|')[1].strip() in values else line for line in s.splitlines())+'\n'
s=s.replace('Restore the baseline','9. [Remaining H&K Annales author rosters](009_hk_rosters.md), migration `sql/data/222_metadata_hk_rosters.sql`. Two partial lists completed, five new identities, 27 links; no other field changed.\n\nRestore the baseline').replace('then 216, 217, 218, 219, 220 and 221, in that order','then 216, 217, 218, 219, 220, 221 and 222, in that order')
p.write_text(s)
