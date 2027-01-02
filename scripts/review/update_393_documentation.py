from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-393.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=795+counts['isbn'],1132+counts['publication_year'],441+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 392 [adds 5 publication years and 7 edition labels](docs/392_metadata.md)' in s
s=s.replace('agregation-enriched-2320-392','agregation-enriched-2320-393').replace('dump (step 392)','dump (step 393)').replace('Step 392 [adds 5 publication years and 7 edition labels](docs/392_metadata.md)',f'Step 393 [adds {summary}](docs/393_metadata.md)').replace('agregation_enriched_392','agregation_enriched_393').replace('scripts/tests/392_metadata.sql','scripts/tests/393_metadata.sql').replace('rebuild step 392 from step 391','rebuild step 393 from step 392').replace('#rebuild-step-392-from-step-391','#rebuild-step-393-from-step-392').replace('To return to 391','To return to 392').replace('sql/data/392_metadata_undo.sql','sql/data/393_metadata_undo.sql').replace('[391 fingerprints](dump/agregation-enriched-2320-391.fingerprints.txt)','[392 fingerprints](dump/agregation-enriched-2320-392.fingerprints.txt)').replace('steps 339–392','steps 339–393').replace('date-edition-queue-392.csv','date-edition-queue-393.csv').replace('[392](docs/392_metadata.md) adds 5 publication years and 7 edition labels, for **795 recorded ISBNs, 1,132 publication years and 441 edition labels**',f'[392](docs/392_metadata.md) adds 5 publication years and 7 edition labels; [393](docs/393_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 392 CSV](data/review/editions-392.csv)','[Reviewed 393 CSV](data/review/editions-393.csv)').replace('[Publication test log](logs/metadata/392_execution.md)','[Publication test log](logs/metadata/393_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-392.dump) · [SHA-256](../dump/agregation-enriched-2320-392.dump.sha256) | 2,320 | [Step 392 metadata](392_metadata.md): 5 publication years and 7 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 392')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-393.dump) · [SHA-256](../dump/agregation-enriched-2320-393.dump.sha256) | 2,320 | [Step 393 metadata](393_metadata.md): {summary}; graph unchanged. |').replace('for step 392. Expect','for step 393. Expect')
a=s.index('## Rebuild step 392 from step 391');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('392','393').replace('391','392').replace('55510','55511')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
