from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-408.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1250+counts['publication_year'],509+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 407 [adds 3 publication years and 6 edition labels](docs/407_metadata.md)' in s
s=s.replace('agregation-enriched-2320-407','agregation-enriched-2320-408').replace('dump (step 407)','dump (step 408)').replace('Step 407 [adds 3 publication years and 6 edition labels](docs/407_metadata.md)',f'Step 408 [adds {summary}](docs/408_metadata.md)').replace('agregation_enriched_407','agregation_enriched_408').replace('scripts/tests/407_metadata.sql','scripts/tests/408_metadata.sql').replace('rebuild step 407 from step 406','rebuild step 408 from step 407').replace('#rebuild-step-407-from-step-406','#rebuild-step-408-from-step-407').replace('To return to 406','To return to 407').replace('sql/data/407_metadata_undo.sql','sql/data/408_metadata_undo.sql').replace('[406 fingerprints](dump/agregation-enriched-2320-406.fingerprints.txt)','[407 fingerprints](dump/agregation-enriched-2320-407.fingerprints.txt)').replace('steps 339–407','steps 339–408').replace('date-edition-queue-407.csv','date-edition-queue-408.csv').replace('[407](docs/407_metadata.md) adds 3 publication years and 6 edition labels, for **796 recorded ISBNs, 1,250 publication years and 509 edition labels**',f'[407](docs/407_metadata.md) adds 3 publication years and 6 edition labels; [408](docs/408_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 407 CSV](data/review/editions-407.csv)','[Reviewed 408 CSV](data/review/editions-408.csv)').replace('[Publication test log](logs/metadata/407_execution.md)','[Publication test log](logs/metadata/408_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-407.dump) · [SHA-256](../dump/agregation-enriched-2320-407.dump.sha256) | 2,320 | [Step 407 metadata](407_metadata.md): 3 publication years and 6 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 407')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-408.dump) · [SHA-256](../dump/agregation-enriched-2320-408.dump.sha256) | 2,320 | [Step 408 metadata](408_metadata.md): {summary}; graph unchanged. |').replace('for step 407. Expect','for step 408. Expect')
a=s.index('## Rebuild step 407 from step 406');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('407','408').replace('406','407').replace('55525','55526')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
