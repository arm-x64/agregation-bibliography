from pathlib import Path
p=Path('data/review/metadata/README.md')
s=p.read_text()
s=s.replace('| After batch 004 |','| After batch 004 | After batch 005 |').replace('|---|---:|---:|---:|---:|---:|','|---|---:|---:|---:|---:|---:|---:|')
values={'Records':2310,'Blank ISBN':2155,'Non-empty ISBN failing format/checksum':0,'Missing publication year':1730,'Unspecified edition label':2092,'Missing publisher':1007,'Blank displayed author':64,'Partial author list':33,'Unresolved author credits':7}
s='\n'.join(line+f' {values[line.split("|")[1].strip()]} |' if line.startswith('| ') and line.split('|')[1].strip() in values else line for line in s.splitlines())+'\n'
s=s.replace('Restore the baseline','5. [New verified author identities and format-specific ISBNs](005_new_authorities_and_isbn.md), migration `sql/data/218_metadata_new_authorities.sql`. Three author identities, seven attribution and publisher completions, five dates and editions, ten ISBNs.\n\nRestore the baseline').replace('then 216 and 217, in that order','then 216, 217 and 218, in that order')
p.write_text(s)
