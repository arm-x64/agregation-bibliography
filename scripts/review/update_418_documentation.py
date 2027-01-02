from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-418.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1261+counts['publication_year'],591+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 417 [adds 9 edition labels](docs/417_metadata.md)' in s
s=s.replace('agregation-enriched-2320-417','agregation-enriched-2320-418').replace('dump (step 417)','dump (step 418)').replace('Step 417 [adds 9 edition labels](docs/417_metadata.md)',f'Step 418 [adds {summary}](docs/418_metadata.md)').replace('agregation_enriched_417','agregation_enriched_418').replace('scripts/tests/417_metadata.sql','scripts/tests/418_metadata.sql').replace('rebuild step 417 from step 416','rebuild step 418 from step 417').replace('#rebuild-step-417-from-step-416','#rebuild-step-418-from-step-417').replace('To return to 416','To return to 417').replace('sql/data/417_metadata_undo.sql','sql/data/418_metadata_undo.sql').replace('[416 fingerprints](dump/agregation-enriched-2320-416.fingerprints.txt)','[417 fingerprints](dump/agregation-enriched-2320-417.fingerprints.txt)').replace('steps 339–417','steps 339–418').replace('date-edition-queue-417.csv','date-edition-queue-418.csv').replace('[417](docs/417_metadata.md) adds 9 edition labels, for **796 recorded ISBNs, 1,261 publication years and 591 edition labels**',f'[417](docs/417_metadata.md) adds 9 edition labels; [418](docs/418_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 417 CSV](data/review/editions-417.csv)','[Reviewed 418 CSV](data/review/editions-418.csv)').replace('[Publication test log](logs/metadata/417_execution.md)','[Publication test log](logs/metadata/418_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-417.dump) · [SHA-256](../dump/agregation-enriched-2320-417.dump.sha256) | 2,320 | [Step 417 metadata](417_metadata.md): 9 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 417')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-418.dump) · [SHA-256](../dump/agregation-enriched-2320-418.dump.sha256) | 2,320 | [Step 418 metadata](418_metadata.md): {summary}; graph unchanged. |').replace('for step 417. Expect','for step 418. Expect')
a=s.index('## Rebuild step 417 from step 416');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('417','418').replace('416','417').replace('55535','55536')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
