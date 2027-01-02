from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-404.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1240+counts['publication_year'],486+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 403 [adds 7 edition labels](docs/403_metadata.md)' in s
s=s.replace('agregation-enriched-2320-403','agregation-enriched-2320-404').replace('dump (step 403)','dump (step 404)').replace('Step 403 [adds 7 edition labels](docs/403_metadata.md)',f'Step 404 [adds {summary}](docs/404_metadata.md)').replace('agregation_enriched_403','agregation_enriched_404').replace('scripts/tests/403_metadata.sql','scripts/tests/404_metadata.sql').replace('rebuild step 403 from step 402','rebuild step 404 from step 403').replace('#rebuild-step-403-from-step-402','#rebuild-step-404-from-step-403').replace('To return to 402','To return to 403').replace('sql/data/403_metadata_undo.sql','sql/data/404_metadata_undo.sql').replace('[402 fingerprints](dump/agregation-enriched-2320-402.fingerprints.txt)','[403 fingerprints](dump/agregation-enriched-2320-403.fingerprints.txt)').replace('steps 339–403','steps 339–404').replace('date-edition-queue-403.csv','date-edition-queue-404.csv').replace('[403](docs/403_metadata.md) adds 7 edition labels, for **796 recorded ISBNs, 1,240 publication years and 486 edition labels**',f'[403](docs/403_metadata.md) adds 7 edition labels; [404](docs/404_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 403 CSV](data/review/editions-403.csv)','[Reviewed 404 CSV](data/review/editions-404.csv)').replace('[Publication test log](logs/metadata/403_execution.md)','[Publication test log](logs/metadata/404_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-403.dump) · [SHA-256](../dump/agregation-enriched-2320-403.dump.sha256) | 2,320 | [Step 403 metadata](403_metadata.md): 7 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 403')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-404.dump) · [SHA-256](../dump/agregation-enriched-2320-404.dump.sha256) | 2,320 | [Step 404 metadata](404_metadata.md): {summary}; graph unchanged. |').replace('for step 403. Expect','for step 404. Expect')
a=s.index('## Rebuild step 403 from step 402');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('403','404').replace('402','403').replace('55521','55522')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
