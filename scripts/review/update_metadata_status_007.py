from pathlib import Path
p=Path('data/review/metadata/README.md')
s=p.read_text()
s=s.replace('| After batch 006 |','| After batch 006 | After batch 007 |').replace('|---|---:|---:|---:|---:|---:|---:|---:|','|---|---:|---:|---:|---:|---:|---:|---:|---:|')
values={'Records':2310,'Blank ISBN':2146,'Non-empty ISBN failing format/checksum':0,'Missing publication year':1717,'Unspecified edition label':2088,'Missing publisher':986,'Blank displayed author':42,'Partial author list':27,'Unresolved author credits':7}
s='\n'.join(line+f' {values[line.split("|")[1].strip()]} |' if line.startswith('| ') and line.split('|')[1].strip() in values else line for line in s.splitlines())+'\n'
s=s.replace('Restore the baseline','7. [Complete partial credit lists and correct a mistaken name](007_full_author_lists.md), migration `sql/data/220_metadata_full_author_lists.sql`. Three blank and six partial author lists, one wrong first name corrected, three publishers, eight years, one edition and three ISBNs.\n\nRestore the baseline').replace('then 216, 217, 218 and 219, in that order','then 216, 217, 218, 219 and 220, in that order')
p.write_text(s)
