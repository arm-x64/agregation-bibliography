from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-434.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
parts=[p[:-1] if p.startswith('1 ') and p.endswith('s') else p for p in parts]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1268+counts['publication_year'],665+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 433 [adds 6 edition labels](docs/433_metadata.md)' in s
s=s.replace('agregation-enriched-2320-433','agregation-enriched-2320-434').replace('dump (step 433)','dump (step 434)').replace('Step 433 [adds 6 edition labels](docs/433_metadata.md)',f'Step 434 [adds {summary}](docs/434_metadata.md)').replace('agregation_enriched_433','agregation_enriched_434').replace('scripts/tests/433_metadata.sql','scripts/tests/434_metadata.sql').replace('rebuild step 433 from step 432','rebuild step 434 from step 433').replace('#rebuild-step-433-from-step-432','#rebuild-step-434-from-step-433').replace('To return to 432','To return to 433').replace('sql/data/433_metadata_undo.sql','sql/data/434_metadata_undo.sql').replace('[432 fingerprints](dump/agregation-enriched-2320-432.fingerprints.txt)','[433 fingerprints](dump/agregation-enriched-2320-433.fingerprints.txt)').replace('steps 339–433','steps 339–434').replace('date-edition-queue-433.csv','date-edition-queue-434.csv').replace('[433](docs/433_metadata.md) adds 6 edition labels, for **796 recorded ISBNs, 1,268 publication years and 665 edition labels**',f'[433](docs/433_metadata.md) adds 6 edition labels; [434](docs/434_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 433 CSV](data/review/editions-433.csv)','[Reviewed 434 CSV](data/review/editions-434.csv)').replace('[Publication test log](logs/metadata/433_execution.md)','[Publication test log](logs/metadata/434_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-433.dump) · [SHA-256](../dump/agregation-enriched-2320-433.dump.sha256) | 2,320 | [Step 433 metadata](433_metadata.md): 6 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 433')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-434.dump) · [SHA-256](../dump/agregation-enriched-2320-434.dump.sha256) | 2,320 | [Step 434 metadata](434_metadata.md): {summary}; graph unchanged. |').replace('for step 433. Expect','for step 434. Expect')
a=s.index('## Rebuild step 433 from step 432');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('433','434').replace('432','433').replace('55551','55552')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
