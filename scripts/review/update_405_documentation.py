from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-405.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1242+counts['publication_year'],491+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 404 [adds 2 publication years and 5 edition labels](docs/404_metadata.md)' in s
s=s.replace('agregation-enriched-2320-404','agregation-enriched-2320-405').replace('dump (step 404)','dump (step 405)').replace('Step 404 [adds 2 publication years and 5 edition labels](docs/404_metadata.md)',f'Step 405 [adds {summary}](docs/405_metadata.md)').replace('agregation_enriched_404','agregation_enriched_405').replace('scripts/tests/404_metadata.sql','scripts/tests/405_metadata.sql').replace('rebuild step 404 from step 403','rebuild step 405 from step 404').replace('#rebuild-step-404-from-step-403','#rebuild-step-405-from-step-404').replace('To return to 403','To return to 404').replace('sql/data/404_metadata_undo.sql','sql/data/405_metadata_undo.sql').replace('[403 fingerprints](dump/agregation-enriched-2320-403.fingerprints.txt)','[404 fingerprints](dump/agregation-enriched-2320-404.fingerprints.txt)').replace('steps 339–404','steps 339–405').replace('date-edition-queue-404.csv','date-edition-queue-405.csv').replace('[404](docs/404_metadata.md) adds 2 publication years and 5 edition labels, for **796 recorded ISBNs, 1,242 publication years and 491 edition labels**',f'[404](docs/404_metadata.md) adds 2 publication years and 5 edition labels; [405](docs/405_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 404 CSV](data/review/editions-404.csv)','[Reviewed 405 CSV](data/review/editions-405.csv)').replace('[Publication test log](logs/metadata/404_execution.md)','[Publication test log](logs/metadata/405_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-404.dump) · [SHA-256](../dump/agregation-enriched-2320-404.dump.sha256) | 2,320 | [Step 404 metadata](404_metadata.md): 2 publication years and 5 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 404')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-405.dump) · [SHA-256](../dump/agregation-enriched-2320-405.dump.sha256) | 2,320 | [Step 405 metadata](405_metadata.md): {summary}; graph unchanged. |').replace('for step 404. Expect','for step 405. Expect')
a=s.index('## Rebuild step 404 from step 403');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('404','405').replace('403','404').replace('55522','55523')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
