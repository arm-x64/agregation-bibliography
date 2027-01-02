from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-432.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
parts=[p[:-1] if p.startswith('1 ') and p.endswith('s') else p for p in parts]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1268+counts['publication_year'],651+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 431 [adds 4 edition labels](docs/431_metadata.md)' in s
s=s.replace('agregation-enriched-2320-431','agregation-enriched-2320-432').replace('dump (step 431)','dump (step 432)').replace('Step 431 [adds 4 edition labels](docs/431_metadata.md)',f'Step 432 [adds {summary}](docs/432_metadata.md)').replace('agregation_enriched_431','agregation_enriched_432').replace('scripts/tests/431_metadata.sql','scripts/tests/432_metadata.sql').replace('rebuild step 431 from step 430','rebuild step 432 from step 431').replace('#rebuild-step-431-from-step-430','#rebuild-step-432-from-step-431').replace('To return to 430','To return to 431').replace('sql/data/431_metadata_undo.sql','sql/data/432_metadata_undo.sql').replace('[430 fingerprints](dump/agregation-enriched-2320-430.fingerprints.txt)','[431 fingerprints](dump/agregation-enriched-2320-431.fingerprints.txt)').replace('steps 339–431','steps 339–432').replace('date-edition-queue-431.csv','date-edition-queue-432.csv').replace('[431](docs/431_metadata.md) adds 4 edition labels, for **796 recorded ISBNs, 1,268 publication years and 651 edition labels**',f'[431](docs/431_metadata.md) adds 4 edition labels; [432](docs/432_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 431 CSV](data/review/editions-431.csv)','[Reviewed 432 CSV](data/review/editions-432.csv)').replace('[Publication test log](logs/metadata/431_execution.md)','[Publication test log](logs/metadata/432_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-431.dump) · [SHA-256](../dump/agregation-enriched-2320-431.dump.sha256) | 2,320 | [Step 431 metadata](431_metadata.md): 4 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 431')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-432.dump) · [SHA-256](../dump/agregation-enriched-2320-432.dump.sha256) | 2,320 | [Step 432 metadata](432_metadata.md): {summary}; graph unchanged. |').replace('for step 431. Expect','for step 432. Expect')
a=s.index('## Rebuild step 431 from step 430');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('431','432').replace('430','431').replace('55549','55550')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
