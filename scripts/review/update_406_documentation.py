from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-406.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1244+counts['publication_year'],498+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 405 [adds 2 publication years and 7 edition labels](docs/405_metadata.md)' in s
s=s.replace('agregation-enriched-2320-405','agregation-enriched-2320-406').replace('dump (step 405)','dump (step 406)').replace('Step 405 [adds 2 publication years and 7 edition labels](docs/405_metadata.md)',f'Step 406 [adds {summary}](docs/406_metadata.md)').replace('agregation_enriched_405','agregation_enriched_406').replace('scripts/tests/405_metadata.sql','scripts/tests/406_metadata.sql').replace('rebuild step 405 from step 404','rebuild step 406 from step 405').replace('#rebuild-step-405-from-step-404','#rebuild-step-406-from-step-405').replace('To return to 404','To return to 405').replace('sql/data/405_metadata_undo.sql','sql/data/406_metadata_undo.sql').replace('[404 fingerprints](dump/agregation-enriched-2320-404.fingerprints.txt)','[405 fingerprints](dump/agregation-enriched-2320-405.fingerprints.txt)').replace('steps 339–405','steps 339–406').replace('date-edition-queue-405.csv','date-edition-queue-406.csv').replace('[405](docs/405_metadata.md) adds 2 publication years and 7 edition labels, for **796 recorded ISBNs, 1,244 publication years and 498 edition labels**',f'[405](docs/405_metadata.md) adds 2 publication years and 7 edition labels; [406](docs/406_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 405 CSV](data/review/editions-405.csv)','[Reviewed 406 CSV](data/review/editions-406.csv)').replace('[Publication test log](logs/metadata/405_execution.md)','[Publication test log](logs/metadata/406_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-405.dump) · [SHA-256](../dump/agregation-enriched-2320-405.dump.sha256) | 2,320 | [Step 405 metadata](405_metadata.md): 2 publication years and 7 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 405')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-406.dump) · [SHA-256](../dump/agregation-enriched-2320-406.dump.sha256) | 2,320 | [Step 406 metadata](406_metadata.md): {summary}; graph unchanged. |').replace('for step 405. Expect','for step 406. Expect')
a=s.index('## Rebuild step 405 from step 404');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('405','406').replace('404','405').replace('55523','55524')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
