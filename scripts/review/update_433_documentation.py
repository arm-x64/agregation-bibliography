from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-433.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
parts=[p[:-1] if p.startswith('1 ') and p.endswith('s') else p for p in parts]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1268+counts['publication_year'],659+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 432 [adds 8 edition labels](docs/432_metadata.md)' in s
s=s.replace('agregation-enriched-2320-432','agregation-enriched-2320-433').replace('dump (step 432)','dump (step 433)').replace('Step 432 [adds 8 edition labels](docs/432_metadata.md)',f'Step 433 [adds {summary}](docs/433_metadata.md)').replace('agregation_enriched_432','agregation_enriched_433').replace('scripts/tests/432_metadata.sql','scripts/tests/433_metadata.sql').replace('rebuild step 432 from step 431','rebuild step 433 from step 432').replace('#rebuild-step-432-from-step-431','#rebuild-step-433-from-step-432').replace('To return to 431','To return to 432').replace('sql/data/432_metadata_undo.sql','sql/data/433_metadata_undo.sql').replace('[431 fingerprints](dump/agregation-enriched-2320-431.fingerprints.txt)','[432 fingerprints](dump/agregation-enriched-2320-432.fingerprints.txt)').replace('steps 339–432','steps 339–433').replace('date-edition-queue-432.csv','date-edition-queue-433.csv').replace('[432](docs/432_metadata.md) adds 8 edition labels, for **796 recorded ISBNs, 1,268 publication years and 659 edition labels**',f'[432](docs/432_metadata.md) adds 8 edition labels; [433](docs/433_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 432 CSV](data/review/editions-432.csv)','[Reviewed 433 CSV](data/review/editions-433.csv)').replace('[Publication test log](logs/metadata/432_execution.md)','[Publication test log](logs/metadata/433_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-432.dump) · [SHA-256](../dump/agregation-enriched-2320-432.dump.sha256) | 2,320 | [Step 432 metadata](432_metadata.md): 8 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 432')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-433.dump) · [SHA-256](../dump/agregation-enriched-2320-433.dump.sha256) | 2,320 | [Step 433 metadata](433_metadata.md): {summary}; graph unchanged. |').replace('for step 432. Expect','for step 433. Expect')
a=s.index('## Rebuild step 432 from step 431');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('432','433').replace('431','432').replace('55550','55551')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
