from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-435.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
parts=[p[:-1] if p.startswith('1 ') and p.endswith('s') else p for p in parts]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1268+counts['publication_year'],673+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 434 [adds 8 edition labels](docs/434_metadata.md)' in s
s=s.replace('agregation-enriched-2320-434','agregation-enriched-2320-435').replace('dump (step 434)','dump (step 435)').replace('Step 434 [adds 8 edition labels](docs/434_metadata.md)',f'Step 435 [adds {summary}](docs/435_metadata.md)').replace('agregation_enriched_434','agregation_enriched_435').replace('scripts/tests/434_metadata.sql','scripts/tests/435_metadata.sql').replace('rebuild step 434 from step 433','rebuild step 435 from step 434').replace('#rebuild-step-434-from-step-433','#rebuild-step-435-from-step-434').replace('To return to 433','To return to 434').replace('sql/data/434_metadata_undo.sql','sql/data/435_metadata_undo.sql').replace('[433 fingerprints](dump/agregation-enriched-2320-433.fingerprints.txt)','[434 fingerprints](dump/agregation-enriched-2320-434.fingerprints.txt)').replace('steps 339–434','steps 339–435').replace('date-edition-queue-434.csv','date-edition-queue-435.csv').replace('[434](docs/434_metadata.md) adds 8 edition labels, for **796 recorded ISBNs, 1,268 publication years and 673 edition labels**',f'[434](docs/434_metadata.md) adds 8 edition labels; [435](docs/435_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 434 CSV](data/review/editions-434.csv)','[Reviewed 435 CSV](data/review/editions-435.csv)').replace('[Publication test log](logs/metadata/434_execution.md)','[Publication test log](logs/metadata/435_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-434.dump) · [SHA-256](../dump/agregation-enriched-2320-434.dump.sha256) | 2,320 | [Step 434 metadata](434_metadata.md): 8 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 434')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-435.dump) · [SHA-256](../dump/agregation-enriched-2320-435.dump.sha256) | 2,320 | [Step 435 metadata](435_metadata.md): {summary}; graph unchanged. |').replace('for step 434. Expect','for step 435. Expect')
a=s.index('## Rebuild step 434 from step 433');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('434','435').replace('433','434').replace('55552','55553')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
