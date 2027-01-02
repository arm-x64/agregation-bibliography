from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-437.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
parts=[p[:-1] if p.startswith('1 ') and p.endswith('s') else p for p in parts]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1268+counts['publication_year'],694+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 436 [adds 9 edition labels](docs/436_metadata.md)' in s
s=s.replace('agregation-enriched-2320-436','agregation-enriched-2320-437').replace('dump (step 436)','dump (step 437)').replace('Step 436 [adds 9 edition labels](docs/436_metadata.md)',f'Step 437 [adds {summary}](docs/437_metadata.md)').replace('agregation_enriched_436','agregation_enriched_437').replace('scripts/tests/436_metadata.sql','scripts/tests/437_metadata.sql').replace('rebuild step 436 from step 435','rebuild step 437 from step 436').replace('#rebuild-step-436-from-step-435','#rebuild-step-437-from-step-436').replace('To return to 435','To return to 436').replace('sql/data/436_metadata_undo.sql','sql/data/437_metadata_undo.sql').replace('[435 fingerprints](dump/agregation-enriched-2320-435.fingerprints.txt)','[436 fingerprints](dump/agregation-enriched-2320-436.fingerprints.txt)').replace('steps 339–436','steps 339–437').replace('date-edition-queue-436.csv','date-edition-queue-437.csv').replace('[436](docs/436_metadata.md) adds 9 edition labels, for **796 recorded ISBNs, 1,268 publication years and 694 edition labels**',f'[436](docs/436_metadata.md) adds 9 edition labels; [437](docs/437_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 436 CSV](data/review/editions-436.csv)','[Reviewed 437 CSV](data/review/editions-437.csv)').replace('[Publication test log](logs/metadata/436_execution.md)','[Publication test log](logs/metadata/437_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-436.dump) · [SHA-256](../dump/agregation-enriched-2320-436.dump.sha256) | 2,320 | [Step 436 metadata](436_metadata.md): 9 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 436')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-437.dump) · [SHA-256](../dump/agregation-enriched-2320-437.dump.sha256) | 2,320 | [Step 437 metadata](437_metadata.md): {summary}; graph unchanged. |').replace('for step 436. Expect','for step 437. Expect')
a=s.index('## Rebuild step 436 from step 435');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('436','437').replace('435','436').replace('55554','55555')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
