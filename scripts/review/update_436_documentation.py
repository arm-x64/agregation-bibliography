from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-436.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
parts=[p[:-1] if p.startswith('1 ') and p.endswith('s') else p for p in parts]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1268+counts['publication_year'],685+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 435 [adds 12 edition labels](docs/435_metadata.md)' in s
s=s.replace('agregation-enriched-2320-435','agregation-enriched-2320-436').replace('dump (step 435)','dump (step 436)').replace('Step 435 [adds 12 edition labels](docs/435_metadata.md)',f'Step 436 [adds {summary}](docs/436_metadata.md)').replace('agregation_enriched_435','agregation_enriched_436').replace('scripts/tests/435_metadata.sql','scripts/tests/436_metadata.sql').replace('rebuild step 435 from step 434','rebuild step 436 from step 435').replace('#rebuild-step-435-from-step-434','#rebuild-step-436-from-step-435').replace('To return to 434','To return to 435').replace('sql/data/435_metadata_undo.sql','sql/data/436_metadata_undo.sql').replace('[434 fingerprints](dump/agregation-enriched-2320-434.fingerprints.txt)','[435 fingerprints](dump/agregation-enriched-2320-435.fingerprints.txt)').replace('steps 339–435','steps 339–436').replace('date-edition-queue-435.csv','date-edition-queue-436.csv').replace('[435](docs/435_metadata.md) adds 12 edition labels, for **796 recorded ISBNs, 1,268 publication years and 685 edition labels**',f'[435](docs/435_metadata.md) adds 12 edition labels; [436](docs/436_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 435 CSV](data/review/editions-435.csv)','[Reviewed 436 CSV](data/review/editions-436.csv)').replace('[Publication test log](logs/metadata/435_execution.md)','[Publication test log](logs/metadata/436_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-435.dump) · [SHA-256](../dump/agregation-enriched-2320-435.dump.sha256) | 2,320 | [Step 435 metadata](435_metadata.md): 12 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 435')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-436.dump) · [SHA-256](../dump/agregation-enriched-2320-436.dump.sha256) | 2,320 | [Step 436 metadata](436_metadata.md): {summary}; graph unchanged. |').replace('for step 435. Expect','for step 436. Expect')
a=s.index('## Rebuild step 435 from step 434');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('435','436').replace('434','435').replace('55553','55554')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
