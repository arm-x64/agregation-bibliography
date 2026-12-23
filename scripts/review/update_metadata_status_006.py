from pathlib import Path
p=Path('data/review/metadata/README.md')
s=p.read_text()
s=s.replace('| After batch 005 |','| After batch 005 | After batch 006 |').replace('|---|---:|---:|---:|---:|---:|---:|','|---|---:|---:|---:|---:|---:|---:|---:|')
values={'Records':2310,'Blank ISBN':2149,'Non-empty ISBN failing format/checksum':0,'Missing publication year':1725,'Unspecified edition label':2089,'Missing publisher':989,'Blank displayed author':45,'Partial author list':33,'Unresolved author credits':7}
s='\n'.join(line+f' {values[line.split("|")[1].strip()]} |' if line.startswith('| ') and line.split('|')[1].strip() in values else line for line in s.splitlines())+'\n'
s=s.replace('Restore the baseline','6. [Source references and CY credits](006_source_credits.md), migration `sql/data/219_metadata_source_credits.sql`. Nineteen attributions, 18 publishers, five years, three edition labels, six ISBNs.\n\nRestore the baseline').replace('then 216, 217 and 218, in that order','then 216, 217, 218 and 219, in that order')
p.write_text(s)
