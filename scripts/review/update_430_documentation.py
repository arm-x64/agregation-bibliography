from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-430.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
parts=[p[:-1] if p.startswith('1 ') and p.endswith('s') else p for p in parts]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1268+counts['publication_year'],642+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 429 [adds 3 publication years and 4 edition labels](docs/429_metadata.md)' in s
s=s.replace('agregation-enriched-2320-429','agregation-enriched-2320-430').replace('dump (step 429)','dump (step 430)').replace('Step 429 [adds 3 publication years and 4 edition labels](docs/429_metadata.md)',f'Step 430 [adds {summary}](docs/430_metadata.md)').replace('agregation_enriched_429','agregation_enriched_430').replace('scripts/tests/429_metadata.sql','scripts/tests/430_metadata.sql').replace('rebuild step 429 from step 428','rebuild step 430 from step 429').replace('#rebuild-step-429-from-step-428','#rebuild-step-430-from-step-429').replace('To return to 428','To return to 429').replace('sql/data/429_metadata_undo.sql','sql/data/430_metadata_undo.sql').replace('[428 fingerprints](dump/agregation-enriched-2320-428.fingerprints.txt)','[429 fingerprints](dump/agregation-enriched-2320-429.fingerprints.txt)').replace('steps 339–429','steps 339–430').replace('date-edition-queue-429.csv','date-edition-queue-430.csv').replace('[429](docs/429_metadata.md) adds 3 publication years and 4 edition labels, for **796 recorded ISBNs, 1,268 publication years and 642 edition labels**',f'[429](docs/429_metadata.md) adds 3 publication years and 4 edition labels; [430](docs/430_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 429 CSV](data/review/editions-429.csv)','[Reviewed 430 CSV](data/review/editions-430.csv)').replace('[Publication test log](logs/metadata/429_execution.md)','[Publication test log](logs/metadata/430_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-429.dump) · [SHA-256](../dump/agregation-enriched-2320-429.dump.sha256) | 2,320 | [Step 429 metadata](429_metadata.md): 3 publication years and 4 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 429')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-430.dump) · [SHA-256](../dump/agregation-enriched-2320-430.dump.sha256) | 2,320 | [Step 430 metadata](430_metadata.md): {summary}; graph unchanged. |').replace('for step 429. Expect','for step 430. Expect')
a=s.index('## Rebuild step 429 from step 428');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('429','430').replace('428','429').replace('55547','55548')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
