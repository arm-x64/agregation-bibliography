from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-422.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
parts=[p[:-1] if p.startswith('1 ') and p.endswith('s') else p for p in parts]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1262+counts['publication_year'],615+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 421 [adds 12 edition labels](docs/421_metadata.md)' in s
s=s.replace('agregation-enriched-2320-421','agregation-enriched-2320-422').replace('dump (step 421)','dump (step 422)').replace('Step 421 [adds 12 edition labels](docs/421_metadata.md)',f'Step 422 [adds {summary}](docs/422_metadata.md)').replace('agregation_enriched_421','agregation_enriched_422').replace('scripts/tests/421_metadata.sql','scripts/tests/422_metadata.sql').replace('rebuild step 421 from step 420','rebuild step 422 from step 421').replace('#rebuild-step-421-from-step-420','#rebuild-step-422-from-step-421').replace('To return to 420','To return to 421').replace('sql/data/421_metadata_undo.sql','sql/data/422_metadata_undo.sql').replace('[420 fingerprints](dump/agregation-enriched-2320-420.fingerprints.txt)','[421 fingerprints](dump/agregation-enriched-2320-421.fingerprints.txt)').replace('steps 339–421','steps 339–422').replace('date-edition-queue-421.csv','date-edition-queue-422.csv').replace('[421](docs/421_metadata.md) adds 12 edition labels, for **796 recorded ISBNs, 1,262 publication years and 615 edition labels**',f'[421](docs/421_metadata.md) adds 12 edition labels; [422](docs/422_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 421 CSV](data/review/editions-421.csv)','[Reviewed 422 CSV](data/review/editions-422.csv)').replace('[Publication test log](logs/metadata/421_execution.md)','[Publication test log](logs/metadata/422_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-421.dump) · [SHA-256](../dump/agregation-enriched-2320-421.dump.sha256) | 2,320 | [Step 421 metadata](421_metadata.md): 12 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 421')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-422.dump) · [SHA-256](../dump/agregation-enriched-2320-422.dump.sha256) | 2,320 | [Step 422 metadata](422_metadata.md): {summary}; graph unchanged. |').replace('for step 421. Expect','for step 422. Expect')
a=s.index('## Rebuild step 421 from step 420');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('421','422').replace('420','421').replace('55539','55540')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
