from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-426.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
parts=[p[:-1] if p.startswith('1 ') and p.endswith('s') else p for p in parts]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1265+counts['publication_year'],622+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 425 [adds 1 publication year](docs/425_metadata.md)' in s
s=s.replace('agregation-enriched-2320-425','agregation-enriched-2320-426').replace('dump (step 425)','dump (step 426)').replace('Step 425 [adds 1 publication year](docs/425_metadata.md)',f'Step 426 [adds {summary}](docs/426_metadata.md)').replace('agregation_enriched_425','agregation_enriched_426').replace('scripts/tests/425_metadata.sql','scripts/tests/426_metadata.sql').replace('rebuild step 425 from step 424','rebuild step 426 from step 425').replace('#rebuild-step-425-from-step-424','#rebuild-step-426-from-step-425').replace('To return to 424','To return to 425').replace('sql/data/425_metadata_undo.sql','sql/data/426_metadata_undo.sql').replace('[424 fingerprints](dump/agregation-enriched-2320-424.fingerprints.txt)','[425 fingerprints](dump/agregation-enriched-2320-425.fingerprints.txt)').replace('steps 339–425','steps 339–426').replace('date-edition-queue-425.csv','date-edition-queue-426.csv').replace('[425](docs/425_metadata.md) adds 1 publication year, for **796 recorded ISBNs, 1,265 publication years and 622 edition labels**',f'[425](docs/425_metadata.md) adds 1 publication year; [426](docs/426_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 425 CSV](data/review/editions-425.csv)','[Reviewed 426 CSV](data/review/editions-426.csv)').replace('[Publication test log](logs/metadata/425_execution.md)','[Publication test log](logs/metadata/426_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-425.dump) · [SHA-256](../dump/agregation-enriched-2320-425.dump.sha256) | 2,320 | [Step 425 metadata](425_metadata.md): 1 publication year; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 425')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-426.dump) · [SHA-256](../dump/agregation-enriched-2320-426.dump.sha256) | 2,320 | [Step 426 metadata](426_metadata.md): {summary}; graph unchanged. |').replace('for step 425. Expect','for step 426. Expect')
a=s.index('## Rebuild step 425 from step 424');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('425','426').replace('424','425').replace('55543','55544')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
