from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-396.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=795+counts['isbn'],1186+counts['publication_year'],444+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 395 [adds 17 publication years](docs/395_metadata.md)' in s
s=s.replace('agregation-enriched-2320-395','agregation-enriched-2320-396').replace('dump (step 395)','dump (step 396)').replace('Step 395 [adds 17 publication years](docs/395_metadata.md)',f'Step 396 [adds {summary}](docs/396_metadata.md)').replace('agregation_enriched_395','agregation_enriched_396').replace('scripts/tests/395_metadata.sql','scripts/tests/396_metadata.sql').replace('rebuild step 395 from step 394','rebuild step 396 from step 395').replace('#rebuild-step-395-from-step-394','#rebuild-step-396-from-step-395').replace('To return to 394','To return to 395').replace('sql/data/395_metadata_undo.sql','sql/data/396_metadata_undo.sql').replace('[394 fingerprints](dump/agregation-enriched-2320-394.fingerprints.txt)','[395 fingerprints](dump/agregation-enriched-2320-395.fingerprints.txt)').replace('steps 339–395','steps 339–396').replace('date-edition-queue-395.csv','date-edition-queue-396.csv').replace('[395](docs/395_metadata.md) adds 17 publication years, for **795 recorded ISBNs, 1,186 publication years and 444 edition labels**',f'[395](docs/395_metadata.md) adds 17 publication years; [396](docs/396_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 395 CSV](data/review/editions-395.csv)','[Reviewed 396 CSV](data/review/editions-396.csv)').replace('[Publication test log](logs/metadata/395_execution.md)','[Publication test log](logs/metadata/396_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-395.dump) · [SHA-256](../dump/agregation-enriched-2320-395.dump.sha256) | 2,320 | [Step 395 metadata](395_metadata.md): 17 publication years; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 395')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-396.dump) · [SHA-256](../dump/agregation-enriched-2320-396.dump.sha256) | 2,320 | [Step 396 metadata](396_metadata.md): {summary}; graph unchanged. |').replace('for step 395. Expect','for step 396. Expect')
a=s.index('## Rebuild step 395 from step 394');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('395','396').replace('394','395').replace('55513','55514')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
