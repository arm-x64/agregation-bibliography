from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-431.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
parts=[p[:-1] if p.startswith('1 ') and p.endswith('s') else p for p in parts]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1268+counts['publication_year'],647+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 430 [adds 5 edition labels](docs/430_metadata.md)' in s
s=s.replace('agregation-enriched-2320-430','agregation-enriched-2320-431').replace('dump (step 430)','dump (step 431)').replace('Step 430 [adds 5 edition labels](docs/430_metadata.md)',f'Step 431 [adds {summary}](docs/431_metadata.md)').replace('agregation_enriched_430','agregation_enriched_431').replace('scripts/tests/430_metadata.sql','scripts/tests/431_metadata.sql').replace('rebuild step 430 from step 429','rebuild step 431 from step 430').replace('#rebuild-step-430-from-step-429','#rebuild-step-431-from-step-430').replace('To return to 429','To return to 430').replace('sql/data/430_metadata_undo.sql','sql/data/431_metadata_undo.sql').replace('[429 fingerprints](dump/agregation-enriched-2320-429.fingerprints.txt)','[430 fingerprints](dump/agregation-enriched-2320-430.fingerprints.txt)').replace('steps 339–430','steps 339–431').replace('date-edition-queue-430.csv','date-edition-queue-431.csv').replace('[430](docs/430_metadata.md) adds 5 edition labels, for **796 recorded ISBNs, 1,268 publication years and 647 edition labels**',f'[430](docs/430_metadata.md) adds 5 edition labels; [431](docs/431_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 430 CSV](data/review/editions-430.csv)','[Reviewed 431 CSV](data/review/editions-431.csv)').replace('[Publication test log](logs/metadata/430_execution.md)','[Publication test log](logs/metadata/431_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-430.dump) · [SHA-256](../dump/agregation-enriched-2320-430.dump.sha256) | 2,320 | [Step 430 metadata](430_metadata.md): 5 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 430')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-431.dump) · [SHA-256](../dump/agregation-enriched-2320-431.dump.sha256) | 2,320 | [Step 431 metadata](431_metadata.md): {summary}; graph unchanged. |').replace('for step 430. Expect','for step 431. Expect')
a=s.index('## Rebuild step 430 from step 429');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('430','431').replace('429','430').replace('55548','55549')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
