from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-417.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1261+counts['publication_year'],582+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 416 [adds 6 edition labels](docs/416_metadata.md)' in s
s=s.replace('agregation-enriched-2320-416','agregation-enriched-2320-417').replace('dump (step 416)','dump (step 417)').replace('Step 416 [adds 6 edition labels](docs/416_metadata.md)',f'Step 417 [adds {summary}](docs/417_metadata.md)').replace('agregation_enriched_416','agregation_enriched_417').replace('scripts/tests/416_metadata.sql','scripts/tests/417_metadata.sql').replace('rebuild step 416 from step 415','rebuild step 417 from step 416').replace('#rebuild-step-416-from-step-415','#rebuild-step-417-from-step-416').replace('To return to 415','To return to 416').replace('sql/data/416_metadata_undo.sql','sql/data/417_metadata_undo.sql').replace('[415 fingerprints](dump/agregation-enriched-2320-415.fingerprints.txt)','[416 fingerprints](dump/agregation-enriched-2320-416.fingerprints.txt)').replace('steps 339–416','steps 339–417').replace('date-edition-queue-416.csv','date-edition-queue-417.csv').replace('[416](docs/416_metadata.md) adds 6 edition labels, for **796 recorded ISBNs, 1,261 publication years and 582 edition labels**',f'[416](docs/416_metadata.md) adds 6 edition labels; [417](docs/417_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 416 CSV](data/review/editions-416.csv)','[Reviewed 417 CSV](data/review/editions-417.csv)').replace('[Publication test log](logs/metadata/416_execution.md)','[Publication test log](logs/metadata/417_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-416.dump) · [SHA-256](../dump/agregation-enriched-2320-416.dump.sha256) | 2,320 | [Step 416 metadata](416_metadata.md): 6 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 416')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-417.dump) · [SHA-256](../dump/agregation-enriched-2320-417.dump.sha256) | 2,320 | [Step 417 metadata](417_metadata.md): {summary}; graph unchanged. |').replace('for step 416. Expect','for step 417. Expect')
a=s.index('## Rebuild step 416 from step 415');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('416','417').replace('415','416').replace('55534','55535')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
