from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-389.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=795+counts['isbn'],1118+counts['publication_year'],402+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 388 [adds 35 publication years and 3 edition labels](docs/388_metadata.md)' in s
s=s.replace('agregation-enriched-2320-388','agregation-enriched-2320-389').replace('dump (step 388)','dump (step 389)').replace('Step 388 [adds 35 publication years and 3 edition labels](docs/388_metadata.md)',f'Step 389 [adds {summary}](docs/389_metadata.md)').replace('agregation_enriched_388','agregation_enriched_389').replace('scripts/tests/388_metadata.sql','scripts/tests/389_metadata.sql').replace('rebuild step 388 from step 387','rebuild step 389 from step 388').replace('#rebuild-step-388-from-step-387','#rebuild-step-389-from-step-388').replace('To return to 387','To return to 388').replace('sql/data/388_metadata_undo.sql','sql/data/389_metadata_undo.sql').replace('[387 fingerprints](dump/agregation-enriched-2320-387.fingerprints.txt)','[388 fingerprints](dump/agregation-enriched-2320-388.fingerprints.txt)').replace('steps 339–388','steps 339–389').replace('date-edition-queue-388.csv','date-edition-queue-389.csv').replace('[388](docs/388_metadata.md) adds 35 publication years and 3 edition labels, for **795 recorded ISBNs, 1,118 publication years and 402 edition labels**',f'[388](docs/388_metadata.md) adds 35 publication years and 3 edition labels; [389](docs/389_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 388 CSV](data/review/editions-388.csv)','[Reviewed 389 CSV](data/review/editions-389.csv)').replace('[Publication test log](logs/metadata/388_execution.md)','[Publication test log](logs/metadata/389_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-388.dump) · [SHA-256](../dump/agregation-enriched-2320-388.dump.sha256) | 2,320 | [Step 388 metadata](388_metadata.md): 35 publication years and 3 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 388')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-389.dump) · [SHA-256](../dump/agregation-enriched-2320-389.dump.sha256) | 2,320 | [Step 389 metadata](389_metadata.md): {summary}; graph unchanged. |').replace('for step 388. Expect','for step 389. Expect')
a=s.index('## Rebuild step 388 from step 387');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('388','389').replace('387','388').replace('55506','55507')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
