from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-402.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1239+counts['publication_year'],470+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 401 [adds 1 publication years and 6 edition labels](docs/401_metadata.md)' in s
s=s.replace('agregation-enriched-2320-401','agregation-enriched-2320-402').replace('dump (step 401)','dump (step 402)').replace('Step 401 [adds 1 publication years and 6 edition labels](docs/401_metadata.md)',f'Step 402 [adds {summary}](docs/402_metadata.md)').replace('agregation_enriched_401','agregation_enriched_402').replace('scripts/tests/401_metadata.sql','scripts/tests/402_metadata.sql').replace('rebuild step 401 from step 400','rebuild step 402 from step 401').replace('#rebuild-step-401-from-step-400','#rebuild-step-402-from-step-401').replace('To return to 400','To return to 401').replace('sql/data/401_metadata_undo.sql','sql/data/402_metadata_undo.sql').replace('[400 fingerprints](dump/agregation-enriched-2320-400.fingerprints.txt)','[401 fingerprints](dump/agregation-enriched-2320-401.fingerprints.txt)').replace('steps 339–401','steps 339–402').replace('date-edition-queue-401.csv','date-edition-queue-402.csv').replace('[401](docs/401_metadata.md) adds 1 publication years and 6 edition labels, for **796 recorded ISBNs, 1,239 publication years and 470 edition labels**',f'[401](docs/401_metadata.md) adds 1 publication years and 6 edition labels; [402](docs/402_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 401 CSV](data/review/editions-401.csv)','[Reviewed 402 CSV](data/review/editions-402.csv)').replace('[Publication test log](logs/metadata/401_execution.md)','[Publication test log](logs/metadata/402_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-401.dump) · [SHA-256](../dump/agregation-enriched-2320-401.dump.sha256) | 2,320 | [Step 401 metadata](401_metadata.md): 1 publication years and 6 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 401')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-402.dump) · [SHA-256](../dump/agregation-enriched-2320-402.dump.sha256) | 2,320 | [Step 402 metadata](402_metadata.md): {summary}; graph unchanged. |').replace('for step 401. Expect','for step 402. Expect')
a=s.index('## Rebuild step 401 from step 400');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('401','402').replace('400','401').replace('55519','55520')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
