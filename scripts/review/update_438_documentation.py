from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-438.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
parts=[p[:-1] if p.startswith('1 ') and p.endswith('s') else p for p in parts]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1268+counts['publication_year'],708+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 437 [adds 14 edition labels](docs/437_metadata.md)' in s
s=s.replace('agregation-enriched-2320-437','agregation-enriched-2320-438').replace('dump (step 437)','dump (step 438)').replace('Step 437 [adds 14 edition labels](docs/437_metadata.md)',f'Step 438 [adds {summary}](docs/438_metadata.md)').replace('agregation_enriched_437','agregation_enriched_438').replace('scripts/tests/437_metadata.sql','scripts/tests/438_metadata.sql').replace('rebuild step 437 from step 436','rebuild step 438 from step 437').replace('#rebuild-step-437-from-step-436','#rebuild-step-438-from-step-437').replace('To return to 436','To return to 437').replace('sql/data/437_metadata_undo.sql','sql/data/438_metadata_undo.sql').replace('[436 fingerprints](dump/agregation-enriched-2320-436.fingerprints.txt)','[437 fingerprints](dump/agregation-enriched-2320-437.fingerprints.txt)').replace('steps 339–437','steps 339–438').replace('date-edition-queue-437.csv','date-edition-queue-438.csv').replace('[437](docs/437_metadata.md) adds 14 edition labels, for **796 recorded ISBNs, 1,268 publication years and 708 edition labels**',f'[437](docs/437_metadata.md) adds 14 edition labels; [438](docs/438_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 437 CSV](data/review/editions-437.csv)','[Reviewed 438 CSV](data/review/editions-438.csv)').replace('[Publication test log](logs/metadata/437_execution.md)','[Publication test log](logs/metadata/438_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-437.dump) · [SHA-256](../dump/agregation-enriched-2320-437.dump.sha256) | 2,320 | [Step 437 metadata](437_metadata.md): 14 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 437')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-438.dump) · [SHA-256](../dump/agregation-enriched-2320-438.dump.sha256) | 2,320 | [Step 438 metadata](438_metadata.md): {summary}; graph unchanged. |').replace('for step 437. Expect','for step 438. Expect')
a=s.index('## Rebuild step 437 from step 436');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('437','438').replace('436','437').replace('55555','55556')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
