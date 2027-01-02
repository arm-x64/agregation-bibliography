from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-429.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
parts=[p[:-1] if p.startswith('1 ') and p.endswith('s') else p for p in parts]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1265+counts['publication_year'],638+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 428 [adds 6 edition labels](docs/428_metadata.md)' in s
s=s.replace('agregation-enriched-2320-428','agregation-enriched-2320-429').replace('dump (step 428)','dump (step 429)').replace('Step 428 [adds 6 edition labels](docs/428_metadata.md)',f'Step 429 [adds {summary}](docs/429_metadata.md)').replace('agregation_enriched_428','agregation_enriched_429').replace('scripts/tests/428_metadata.sql','scripts/tests/429_metadata.sql').replace('rebuild step 428 from step 427','rebuild step 429 from step 428').replace('#rebuild-step-428-from-step-427','#rebuild-step-429-from-step-428').replace('To return to 427','To return to 428').replace('sql/data/428_metadata_undo.sql','sql/data/429_metadata_undo.sql').replace('[427 fingerprints](dump/agregation-enriched-2320-427.fingerprints.txt)','[428 fingerprints](dump/agregation-enriched-2320-428.fingerprints.txt)').replace('steps 339–428','steps 339–429').replace('date-edition-queue-428.csv','date-edition-queue-429.csv').replace('[428](docs/428_metadata.md) adds 6 edition labels, for **796 recorded ISBNs, 1,265 publication years and 638 edition labels**',f'[428](docs/428_metadata.md) adds 6 edition labels; [429](docs/429_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 428 CSV](data/review/editions-428.csv)','[Reviewed 429 CSV](data/review/editions-429.csv)').replace('[Publication test log](logs/metadata/428_execution.md)','[Publication test log](logs/metadata/429_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-428.dump) · [SHA-256](../dump/agregation-enriched-2320-428.dump.sha256) | 2,320 | [Step 428 metadata](428_metadata.md): 6 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 428')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-429.dump) · [SHA-256](../dump/agregation-enriched-2320-429.dump.sha256) | 2,320 | [Step 429 metadata](429_metadata.md): {summary}; graph unchanged. |').replace('for step 428. Expect','for step 429. Expect')
a=s.index('## Rebuild step 428 from step 427');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('428','429').replace('427','428').replace('55546','55547')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
