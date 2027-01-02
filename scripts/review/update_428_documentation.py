from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-428.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
parts=[p[:-1] if p.startswith('1 ') and p.endswith('s') else p for p in parts]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1265+counts['publication_year'],632+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 427 [adds 4 edition labels](docs/427_metadata.md)' in s
s=s.replace('agregation-enriched-2320-427','agregation-enriched-2320-428').replace('dump (step 427)','dump (step 428)').replace('Step 427 [adds 4 edition labels](docs/427_metadata.md)',f'Step 428 [adds {summary}](docs/428_metadata.md)').replace('agregation_enriched_427','agregation_enriched_428').replace('scripts/tests/427_metadata.sql','scripts/tests/428_metadata.sql').replace('rebuild step 427 from step 426','rebuild step 428 from step 427').replace('#rebuild-step-427-from-step-426','#rebuild-step-428-from-step-427').replace('To return to 426','To return to 427').replace('sql/data/427_metadata_undo.sql','sql/data/428_metadata_undo.sql').replace('[426 fingerprints](dump/agregation-enriched-2320-426.fingerprints.txt)','[427 fingerprints](dump/agregation-enriched-2320-427.fingerprints.txt)').replace('steps 339–427','steps 339–428').replace('date-edition-queue-427.csv','date-edition-queue-428.csv').replace('[427](docs/427_metadata.md) adds 4 edition labels, for **796 recorded ISBNs, 1,265 publication years and 632 edition labels**',f'[427](docs/427_metadata.md) adds 4 edition labels; [428](docs/428_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 427 CSV](data/review/editions-427.csv)','[Reviewed 428 CSV](data/review/editions-428.csv)').replace('[Publication test log](logs/metadata/427_execution.md)','[Publication test log](logs/metadata/428_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-427.dump) · [SHA-256](../dump/agregation-enriched-2320-427.dump.sha256) | 2,320 | [Step 427 metadata](427_metadata.md): 4 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 427')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-428.dump) · [SHA-256](../dump/agregation-enriched-2320-428.dump.sha256) | 2,320 | [Step 428 metadata](428_metadata.md): {summary}; graph unchanged. |').replace('for step 427. Expect','for step 428. Expect')
a=s.index('## Rebuild step 427 from step 426');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('427','428').replace('426','427').replace('55545','55546')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
