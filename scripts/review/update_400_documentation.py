from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-400.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1235+counts['publication_year'],461+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 399 [adds 6 publication years and 6 edition labels](docs/399_metadata.md)' in s
s=s.replace('agregation-enriched-2320-399','agregation-enriched-2320-400').replace('dump (step 399)','dump (step 400)').replace('Step 399 [adds 6 publication years and 6 edition labels](docs/399_metadata.md)',f'Step 400 [adds {summary}](docs/400_metadata.md)').replace('agregation_enriched_399','agregation_enriched_400').replace('scripts/tests/399_metadata.sql','scripts/tests/400_metadata.sql').replace('rebuild step 399 from step 398','rebuild step 400 from step 399').replace('#rebuild-step-399-from-step-398','#rebuild-step-400-from-step-399').replace('To return to 398','To return to 399').replace('sql/data/399_metadata_undo.sql','sql/data/400_metadata_undo.sql').replace('[398 fingerprints](dump/agregation-enriched-2320-398.fingerprints.txt)','[399 fingerprints](dump/agregation-enriched-2320-399.fingerprints.txt)').replace('steps 339–399','steps 339–400').replace('date-edition-queue-399.csv','date-edition-queue-400.csv').replace('[399](docs/399_metadata.md) adds 6 publication years and 6 edition labels, for **796 recorded ISBNs, 1,235 publication years and 461 edition labels**',f'[399](docs/399_metadata.md) adds 6 publication years and 6 edition labels; [400](docs/400_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 399 CSV](data/review/editions-399.csv)','[Reviewed 400 CSV](data/review/editions-400.csv)').replace('[Publication test log](logs/metadata/399_execution.md)','[Publication test log](logs/metadata/400_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-399.dump) · [SHA-256](../dump/agregation-enriched-2320-399.dump.sha256) | 2,320 | [Step 399 metadata](399_metadata.md): 6 publication years and 6 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 399')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-400.dump) · [SHA-256](../dump/agregation-enriched-2320-400.dump.sha256) | 2,320 | [Step 400 metadata](400_metadata.md): {summary}; graph unchanged. |').replace('for step 399. Expect','for step 400. Expect')
a=s.index('## Rebuild step 399 from step 398');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('399','400').replace('398','399').replace('55517','55518')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
