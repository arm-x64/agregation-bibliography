from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-401.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1238+counts['publication_year'],464+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 400 [adds 3 publication years and 3 edition labels](docs/400_metadata.md)' in s
s=s.replace('agregation-enriched-2320-400','agregation-enriched-2320-401').replace('dump (step 400)','dump (step 401)').replace('Step 400 [adds 3 publication years and 3 edition labels](docs/400_metadata.md)',f'Step 401 [adds {summary}](docs/401_metadata.md)').replace('agregation_enriched_400','agregation_enriched_401').replace('scripts/tests/400_metadata.sql','scripts/tests/401_metadata.sql').replace('rebuild step 400 from step 399','rebuild step 401 from step 400').replace('#rebuild-step-400-from-step-399','#rebuild-step-401-from-step-400').replace('To return to 399','To return to 400').replace('sql/data/400_metadata_undo.sql','sql/data/401_metadata_undo.sql').replace('[399 fingerprints](dump/agregation-enriched-2320-399.fingerprints.txt)','[400 fingerprints](dump/agregation-enriched-2320-400.fingerprints.txt)').replace('steps 339–400','steps 339–401').replace('date-edition-queue-400.csv','date-edition-queue-401.csv').replace('[400](docs/400_metadata.md) adds 3 publication years and 3 edition labels, for **796 recorded ISBNs, 1,238 publication years and 464 edition labels**',f'[400](docs/400_metadata.md) adds 3 publication years and 3 edition labels; [401](docs/401_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 400 CSV](data/review/editions-400.csv)','[Reviewed 401 CSV](data/review/editions-401.csv)').replace('[Publication test log](logs/metadata/400_execution.md)','[Publication test log](logs/metadata/401_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-400.dump) · [SHA-256](../dump/agregation-enriched-2320-400.dump.sha256) | 2,320 | [Step 400 metadata](400_metadata.md): 3 publication years and 3 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 400')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-401.dump) · [SHA-256](../dump/agregation-enriched-2320-401.dump.sha256) | 2,320 | [Step 401 metadata](401_metadata.md): {summary}; graph unchanged. |').replace('for step 400. Expect','for step 401. Expect')
a=s.index('## Rebuild step 400 from step 399');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('400','401').replace('399','400').replace('55518','55519')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
