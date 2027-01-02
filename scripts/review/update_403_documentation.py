from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-403.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1240+counts['publication_year'],479+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 402 [adds 1 publication years and 9 edition labels](docs/402_metadata.md)' in s
s=s.replace('agregation-enriched-2320-402','agregation-enriched-2320-403').replace('dump (step 402)','dump (step 403)').replace('Step 402 [adds 1 publication years and 9 edition labels](docs/402_metadata.md)',f'Step 403 [adds {summary}](docs/403_metadata.md)').replace('agregation_enriched_402','agregation_enriched_403').replace('scripts/tests/402_metadata.sql','scripts/tests/403_metadata.sql').replace('rebuild step 402 from step 401','rebuild step 403 from step 402').replace('#rebuild-step-402-from-step-401','#rebuild-step-403-from-step-402').replace('To return to 401','To return to 402').replace('sql/data/402_metadata_undo.sql','sql/data/403_metadata_undo.sql').replace('[401 fingerprints](dump/agregation-enriched-2320-401.fingerprints.txt)','[402 fingerprints](dump/agregation-enriched-2320-402.fingerprints.txt)').replace('steps 339–402','steps 339–403').replace('date-edition-queue-402.csv','date-edition-queue-403.csv').replace('[402](docs/402_metadata.md) adds 1 publication years and 9 edition labels, for **796 recorded ISBNs, 1,240 publication years and 479 edition labels**',f'[402](docs/402_metadata.md) adds 1 publication years and 9 edition labels; [403](docs/403_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 402 CSV](data/review/editions-402.csv)','[Reviewed 403 CSV](data/review/editions-403.csv)').replace('[Publication test log](logs/metadata/402_execution.md)','[Publication test log](logs/metadata/403_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-402.dump) · [SHA-256](../dump/agregation-enriched-2320-402.dump.sha256) | 2,320 | [Step 402 metadata](402_metadata.md): 1 publication years and 9 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 402')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-403.dump) · [SHA-256](../dump/agregation-enriched-2320-403.dump.sha256) | 2,320 | [Step 403 metadata](403_metadata.md): {summary}; graph unchanged. |').replace('for step 402. Expect','for step 403. Expect')
a=s.index('## Rebuild step 402 from step 401');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('402','403').replace('401','402').replace('55520','55521')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
