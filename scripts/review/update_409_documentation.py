from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-409.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1255+counts['publication_year'],512+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 408 [adds 5 publication years and 3 edition labels](docs/408_metadata.md)' in s
s=s.replace('agregation-enriched-2320-408','agregation-enriched-2320-409').replace('dump (step 408)','dump (step 409)').replace('Step 408 [adds 5 publication years and 3 edition labels](docs/408_metadata.md)',f'Step 409 [adds {summary}](docs/409_metadata.md)').replace('agregation_enriched_408','agregation_enriched_409').replace('scripts/tests/408_metadata.sql','scripts/tests/409_metadata.sql').replace('rebuild step 408 from step 407','rebuild step 409 from step 408').replace('#rebuild-step-408-from-step-407','#rebuild-step-409-from-step-408').replace('To return to 407','To return to 408').replace('sql/data/408_metadata_undo.sql','sql/data/409_metadata_undo.sql').replace('[407 fingerprints](dump/agregation-enriched-2320-407.fingerprints.txt)','[408 fingerprints](dump/agregation-enriched-2320-408.fingerprints.txt)').replace('steps 339–408','steps 339–409').replace('date-edition-queue-408.csv','date-edition-queue-409.csv').replace('[408](docs/408_metadata.md) adds 5 publication years and 3 edition labels, for **796 recorded ISBNs, 1,255 publication years and 512 edition labels**',f'[408](docs/408_metadata.md) adds 5 publication years and 3 edition labels; [409](docs/409_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 408 CSV](data/review/editions-408.csv)','[Reviewed 409 CSV](data/review/editions-409.csv)').replace('[Publication test log](logs/metadata/408_execution.md)','[Publication test log](logs/metadata/409_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-408.dump) · [SHA-256](../dump/agregation-enriched-2320-408.dump.sha256) | 2,320 | [Step 408 metadata](408_metadata.md): 5 publication years and 3 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 408')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-409.dump) · [SHA-256](../dump/agregation-enriched-2320-409.dump.sha256) | 2,320 | [Step 409 metadata](409_metadata.md): {summary}; graph unchanged. |').replace('for step 408. Expect','for step 409. Expect')
a=s.index('## Rebuild step 408 from step 407');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('408','409').replace('407','408').replace('55526','55527')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
