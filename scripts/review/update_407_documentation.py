from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-407.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1247+counts['publication_year'],503+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 406 [adds 3 publication years and 5 edition labels](docs/406_metadata.md)' in s
s=s.replace('agregation-enriched-2320-406','agregation-enriched-2320-407').replace('dump (step 406)','dump (step 407)').replace('Step 406 [adds 3 publication years and 5 edition labels](docs/406_metadata.md)',f'Step 407 [adds {summary}](docs/407_metadata.md)').replace('agregation_enriched_406','agregation_enriched_407').replace('scripts/tests/406_metadata.sql','scripts/tests/407_metadata.sql').replace('rebuild step 406 from step 405','rebuild step 407 from step 406').replace('#rebuild-step-406-from-step-405','#rebuild-step-407-from-step-406').replace('To return to 405','To return to 406').replace('sql/data/406_metadata_undo.sql','sql/data/407_metadata_undo.sql').replace('[405 fingerprints](dump/agregation-enriched-2320-405.fingerprints.txt)','[406 fingerprints](dump/agregation-enriched-2320-406.fingerprints.txt)').replace('steps 339–406','steps 339–407').replace('date-edition-queue-406.csv','date-edition-queue-407.csv').replace('[406](docs/406_metadata.md) adds 3 publication years and 5 edition labels, for **796 recorded ISBNs, 1,247 publication years and 503 edition labels**',f'[406](docs/406_metadata.md) adds 3 publication years and 5 edition labels; [407](docs/407_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 406 CSV](data/review/editions-406.csv)','[Reviewed 407 CSV](data/review/editions-407.csv)').replace('[Publication test log](logs/metadata/406_execution.md)','[Publication test log](logs/metadata/407_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-406.dump) · [SHA-256](../dump/agregation-enriched-2320-406.dump.sha256) | 2,320 | [Step 406 metadata](406_metadata.md): 3 publication years and 5 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 406')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-407.dump) · [SHA-256](../dump/agregation-enriched-2320-407.dump.sha256) | 2,320 | [Step 407 metadata](407_metadata.md): {summary}; graph unchanged. |').replace('for step 406. Expect','for step 407. Expect')
a=s.index('## Rebuild step 406 from step 405');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('406','407').replace('405','406').replace('55524','55525')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
