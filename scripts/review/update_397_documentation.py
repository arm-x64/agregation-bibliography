from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-397.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=795+counts['isbn'],1208+counts['publication_year'],444+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 396 [adds 22 publication years](docs/396_metadata.md)' in s
s=s.replace('agregation-enriched-2320-396','agregation-enriched-2320-397').replace('dump (step 396)','dump (step 397)').replace('Step 396 [adds 22 publication years](docs/396_metadata.md)',f'Step 397 [adds {summary}](docs/397_metadata.md)').replace('agregation_enriched_396','agregation_enriched_397').replace('scripts/tests/396_metadata.sql','scripts/tests/397_metadata.sql').replace('rebuild step 396 from step 395','rebuild step 397 from step 396').replace('#rebuild-step-396-from-step-395','#rebuild-step-397-from-step-396').replace('To return to 395','To return to 396').replace('sql/data/396_metadata_undo.sql','sql/data/397_metadata_undo.sql').replace('[395 fingerprints](dump/agregation-enriched-2320-395.fingerprints.txt)','[396 fingerprints](dump/agregation-enriched-2320-396.fingerprints.txt)').replace('steps 339–396','steps 339–397').replace('date-edition-queue-396.csv','date-edition-queue-397.csv').replace('[396](docs/396_metadata.md) adds 22 publication years, for **795 recorded ISBNs, 1,208 publication years and 444 edition labels**',f'[396](docs/396_metadata.md) adds 22 publication years; [397](docs/397_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 396 CSV](data/review/editions-396.csv)','[Reviewed 397 CSV](data/review/editions-397.csv)').replace('[Publication test log](logs/metadata/396_execution.md)','[Publication test log](logs/metadata/397_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-396.dump) · [SHA-256](../dump/agregation-enriched-2320-396.dump.sha256) | 2,320 | [Step 396 metadata](396_metadata.md): 22 publication years; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 396')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-397.dump) · [SHA-256](../dump/agregation-enriched-2320-397.dump.sha256) | 2,320 | [Step 397 metadata](397_metadata.md): {summary}; graph unchanged. |').replace('for step 396. Expect','for step 397. Expect')
a=s.index('## Rebuild step 396 from step 395');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('396','397').replace('395','396').replace('55514','55515')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
