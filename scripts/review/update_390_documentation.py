from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-390.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=795+counts['isbn'],1119+counts['publication_year'],411+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 389 [adds 1 publication years and 9 edition labels](docs/389_metadata.md)' in s
s=s.replace('agregation-enriched-2320-389','agregation-enriched-2320-390').replace('dump (step 389)','dump (step 390)').replace('Step 389 [adds 1 publication years and 9 edition labels](docs/389_metadata.md)',f'Step 390 [adds {summary}](docs/390_metadata.md)').replace('agregation_enriched_389','agregation_enriched_390').replace('scripts/tests/389_metadata.sql','scripts/tests/390_metadata.sql').replace('rebuild step 389 from step 388','rebuild step 390 from step 389').replace('#rebuild-step-389-from-step-388','#rebuild-step-390-from-step-389').replace('To return to 388','To return to 389').replace('sql/data/389_metadata_undo.sql','sql/data/390_metadata_undo.sql').replace('[388 fingerprints](dump/agregation-enriched-2320-388.fingerprints.txt)','[389 fingerprints](dump/agregation-enriched-2320-389.fingerprints.txt)').replace('steps 339–389','steps 339–390').replace('date-edition-queue-389.csv','date-edition-queue-390.csv').replace('[389](docs/389_metadata.md) adds 1 publication years and 9 edition labels, for **795 recorded ISBNs, 1,119 publication years and 411 edition labels**',f'[389](docs/389_metadata.md) adds 1 publication years and 9 edition labels; [390](docs/390_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 389 CSV](data/review/editions-389.csv)','[Reviewed 390 CSV](data/review/editions-390.csv)').replace('[Publication test log](logs/metadata/389_execution.md)','[Publication test log](logs/metadata/390_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-389.dump) · [SHA-256](../dump/agregation-enriched-2320-389.dump.sha256) | 2,320 | [Step 389 metadata](389_metadata.md): 1 publication years and 9 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 389')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-390.dump) · [SHA-256](../dump/agregation-enriched-2320-390.dump.sha256) | 2,320 | [Step 390 metadata](390_metadata.md): {summary}; graph unchanged. |').replace('for step 389. Expect','for step 390. Expect')
a=s.index('## Rebuild step 389 from step 388');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('389','390').replace('388','389').replace('55507','55508')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
