from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-395.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=795+counts['isbn'],1169+counts['publication_year'],444+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 394 [adds 12 publication years and 1 edition labels](docs/394_metadata.md)' in s
s=s.replace('agregation-enriched-2320-394','agregation-enriched-2320-395').replace('dump (step 394)','dump (step 395)').replace('Step 394 [adds 12 publication years and 1 edition labels](docs/394_metadata.md)',f'Step 395 [adds {summary}](docs/395_metadata.md)').replace('agregation_enriched_394','agregation_enriched_395').replace('scripts/tests/394_metadata.sql','scripts/tests/395_metadata.sql').replace('rebuild step 394 from step 393','rebuild step 395 from step 394').replace('#rebuild-step-394-from-step-393','#rebuild-step-395-from-step-394').replace('To return to 393','To return to 394').replace('sql/data/394_metadata_undo.sql','sql/data/395_metadata_undo.sql').replace('[393 fingerprints](dump/agregation-enriched-2320-393.fingerprints.txt)','[394 fingerprints](dump/agregation-enriched-2320-394.fingerprints.txt)').replace('steps 339–394','steps 339–395').replace('date-edition-queue-394.csv','date-edition-queue-395.csv').replace('[394](docs/394_metadata.md) adds 12 publication years and 1 edition labels, for **795 recorded ISBNs, 1,169 publication years and 444 edition labels**',f'[394](docs/394_metadata.md) adds 12 publication years and 1 edition labels; [395](docs/395_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 394 CSV](data/review/editions-394.csv)','[Reviewed 395 CSV](data/review/editions-395.csv)').replace('[Publication test log](logs/metadata/394_execution.md)','[Publication test log](logs/metadata/395_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-394.dump) · [SHA-256](../dump/agregation-enriched-2320-394.dump.sha256) | 2,320 | [Step 394 metadata](394_metadata.md): 12 publication years and 1 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 394')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-395.dump) · [SHA-256](../dump/agregation-enriched-2320-395.dump.sha256) | 2,320 | [Step 395 metadata](395_metadata.md): {summary}; graph unchanged. |').replace('for step 394. Expect','for step 395. Expect')
a=s.index('## Rebuild step 394 from step 393');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('394','395').replace('393','394').replace('55512','55513')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
