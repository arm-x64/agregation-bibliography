from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-394.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=795+counts['isbn'],1157+counts['publication_year'],443+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 393 [adds 25 publication years and 2 edition labels](docs/393_metadata.md)' in s
s=s.replace('agregation-enriched-2320-393','agregation-enriched-2320-394').replace('dump (step 393)','dump (step 394)').replace('Step 393 [adds 25 publication years and 2 edition labels](docs/393_metadata.md)',f'Step 394 [adds {summary}](docs/394_metadata.md)').replace('agregation_enriched_393','agregation_enriched_394').replace('scripts/tests/393_metadata.sql','scripts/tests/394_metadata.sql').replace('rebuild step 393 from step 392','rebuild step 394 from step 393').replace('#rebuild-step-393-from-step-392','#rebuild-step-394-from-step-393').replace('To return to 392','To return to 393').replace('sql/data/393_metadata_undo.sql','sql/data/394_metadata_undo.sql').replace('[392 fingerprints](dump/agregation-enriched-2320-392.fingerprints.txt)','[393 fingerprints](dump/agregation-enriched-2320-393.fingerprints.txt)').replace('steps 339–393','steps 339–394').replace('date-edition-queue-393.csv','date-edition-queue-394.csv').replace('[393](docs/393_metadata.md) adds 25 publication years and 2 edition labels, for **795 recorded ISBNs, 1,157 publication years and 443 edition labels**',f'[393](docs/393_metadata.md) adds 25 publication years and 2 edition labels; [394](docs/394_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 393 CSV](data/review/editions-393.csv)','[Reviewed 394 CSV](data/review/editions-394.csv)').replace('[Publication test log](logs/metadata/393_execution.md)','[Publication test log](logs/metadata/394_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-393.dump) · [SHA-256](../dump/agregation-enriched-2320-393.dump.sha256) | 2,320 | [Step 393 metadata](393_metadata.md): 25 publication years and 2 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 393')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-394.dump) · [SHA-256](../dump/agregation-enriched-2320-394.dump.sha256) | 2,320 | [Step 394 metadata](394_metadata.md): {summary}; graph unchanged. |').replace('for step 393. Expect','for step 394. Expect')
a=s.index('## Rebuild step 393 from step 392');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('393','394').replace('392','393').replace('55511','55512')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
