from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-392.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=795+counts['isbn'],1127+counts['publication_year'],434+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 391 [adds 3 publication years and 10 edition labels](docs/391_metadata.md)' in s
s=s.replace('agregation-enriched-2320-391','agregation-enriched-2320-392').replace('dump (step 391)','dump (step 392)').replace('Step 391 [adds 3 publication years and 10 edition labels](docs/391_metadata.md)',f'Step 392 [adds {summary}](docs/392_metadata.md)').replace('agregation_enriched_391','agregation_enriched_392').replace('scripts/tests/391_metadata.sql','scripts/tests/392_metadata.sql').replace('rebuild step 391 from step 390','rebuild step 392 from step 391').replace('#rebuild-step-391-from-step-390','#rebuild-step-392-from-step-391').replace('To return to 390','To return to 391').replace('sql/data/391_metadata_undo.sql','sql/data/392_metadata_undo.sql').replace('[390 fingerprints](dump/agregation-enriched-2320-390.fingerprints.txt)','[391 fingerprints](dump/agregation-enriched-2320-391.fingerprints.txt)').replace('steps 339–391','steps 339–392').replace('date-edition-queue-391.csv','date-edition-queue-392.csv').replace('[391](docs/391_metadata.md) adds 3 publication years and 10 edition labels, for **795 recorded ISBNs, 1,127 publication years and 434 edition labels**',f'[391](docs/391_metadata.md) adds 3 publication years and 10 edition labels; [392](docs/392_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 391 CSV](data/review/editions-391.csv)','[Reviewed 392 CSV](data/review/editions-392.csv)').replace('[Publication test log](logs/metadata/391_execution.md)','[Publication test log](logs/metadata/392_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-391.dump) · [SHA-256](../dump/agregation-enriched-2320-391.dump.sha256) | 2,320 | [Step 391 metadata](391_metadata.md): 3 publication years and 10 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 391')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-392.dump) · [SHA-256](../dump/agregation-enriched-2320-392.dump.sha256) | 2,320 | [Step 392 metadata](392_metadata.md): {summary}; graph unchanged. |').replace('for step 391. Expect','for step 392. Expect')
a=s.index('## Rebuild step 391 from step 390');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('391','392').replace('390','391').replace('55509','55510')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
