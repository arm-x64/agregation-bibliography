from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-416.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1261+counts['publication_year'],576+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 415 [adds 10 edition labels](docs/415_metadata.md)' in s
s=s.replace('agregation-enriched-2320-415','agregation-enriched-2320-416').replace('dump (step 415)','dump (step 416)').replace('Step 415 [adds 10 edition labels](docs/415_metadata.md)',f'Step 416 [adds {summary}](docs/416_metadata.md)').replace('agregation_enriched_415','agregation_enriched_416').replace('scripts/tests/415_metadata.sql','scripts/tests/416_metadata.sql').replace('rebuild step 415 from step 414','rebuild step 416 from step 415').replace('#rebuild-step-415-from-step-414','#rebuild-step-416-from-step-415').replace('To return to 414','To return to 415').replace('sql/data/415_metadata_undo.sql','sql/data/416_metadata_undo.sql').replace('[414 fingerprints](dump/agregation-enriched-2320-414.fingerprints.txt)','[415 fingerprints](dump/agregation-enriched-2320-415.fingerprints.txt)').replace('steps 339–415','steps 339–416').replace('date-edition-queue-415.csv','date-edition-queue-416.csv').replace('[415](docs/415_metadata.md) adds 10 edition labels, for **796 recorded ISBNs, 1,261 publication years and 576 edition labels**',f'[415](docs/415_metadata.md) adds 10 edition labels; [416](docs/416_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 415 CSV](data/review/editions-415.csv)','[Reviewed 416 CSV](data/review/editions-416.csv)').replace('[Publication test log](logs/metadata/415_execution.md)','[Publication test log](logs/metadata/416_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-415.dump) · [SHA-256](../dump/agregation-enriched-2320-415.dump.sha256) | 2,320 | [Step 415 metadata](415_metadata.md): 10 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 415')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-416.dump) · [SHA-256](../dump/agregation-enriched-2320-416.dump.sha256) | 2,320 | [Step 416 metadata](416_metadata.md): {summary}; graph unchanged. |').replace('for step 415. Expect','for step 416. Expect')
a=s.index('## Rebuild step 415 from step 414');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('415','416').replace('414','415').replace('55533','55534')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
