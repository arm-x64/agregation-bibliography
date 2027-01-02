from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-427.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
parts=[p[:-1] if p.startswith('1 ') and p.endswith('s') else p for p in parts]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1265+counts['publication_year'],628+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 426 [adds 6 edition labels](docs/426_metadata.md)' in s
s=s.replace('agregation-enriched-2320-426','agregation-enriched-2320-427').replace('dump (step 426)','dump (step 427)').replace('Step 426 [adds 6 edition labels](docs/426_metadata.md)',f'Step 427 [adds {summary}](docs/427_metadata.md)').replace('agregation_enriched_426','agregation_enriched_427').replace('scripts/tests/426_metadata.sql','scripts/tests/427_metadata.sql').replace('rebuild step 426 from step 425','rebuild step 427 from step 426').replace('#rebuild-step-426-from-step-425','#rebuild-step-427-from-step-426').replace('To return to 425','To return to 426').replace('sql/data/426_metadata_undo.sql','sql/data/427_metadata_undo.sql').replace('[425 fingerprints](dump/agregation-enriched-2320-425.fingerprints.txt)','[426 fingerprints](dump/agregation-enriched-2320-426.fingerprints.txt)').replace('steps 339–426','steps 339–427').replace('date-edition-queue-426.csv','date-edition-queue-427.csv').replace('[426](docs/426_metadata.md) adds 6 edition labels, for **796 recorded ISBNs, 1,265 publication years and 628 edition labels**',f'[426](docs/426_metadata.md) adds 6 edition labels; [427](docs/427_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 426 CSV](data/review/editions-426.csv)','[Reviewed 427 CSV](data/review/editions-427.csv)').replace('[Publication test log](logs/metadata/426_execution.md)','[Publication test log](logs/metadata/427_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-426.dump) · [SHA-256](../dump/agregation-enriched-2320-426.dump.sha256) | 2,320 | [Step 426 metadata](426_metadata.md): 6 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 426')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-427.dump) · [SHA-256](../dump/agregation-enriched-2320-427.dump.sha256) | 2,320 | [Step 427 metadata](427_metadata.md): {summary}; graph unchanged. |').replace('for step 426. Expect','for step 427. Expect')
a=s.index('## Rebuild step 426 from step 425');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('426','427').replace('425','426').replace('55544','55545')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
